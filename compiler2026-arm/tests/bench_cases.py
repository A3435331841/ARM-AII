#!/usr/bin/env python3
import argparse
import csv
import json
import shutil
import subprocess
import sys
import tempfile
import time
from pathlib import Path


PROJECT = Path(__file__).resolve().parents[1]
ROOT = Path(__file__).resolve().parents[2]
COMPILER = PROJECT / "build" / "compiler"
RUNTIME = Path(__file__).resolve().parent / "sysy_runtime_stub.c"
CROSS_GCC = "aarch64-linux-gnu-gcc"
CROSS_GXX = "aarch64-linux-gnu-g++"
QEMU = "qemu-aarch64"
MODE_CHOICES = ("ours", "o2", "o3")


def normalize_compiler_args(argv):
    normalized = []
    i = 0
    while i < len(argv):
        if argv[i] == "--compiler-arg" and i + 1 < len(argv):
            normalized.append(f"--compiler-arg={argv[i + 1]}")
            i += 2
        else:
            normalized.append(argv[i])
            i += 1
    return normalized


def timed_run(cmd, *, stdin_path=None, timeout=60):
    stdin = None
    if stdin_path and stdin_path.exists():
        stdin = stdin_path.open("rb")
    started = time.perf_counter()
    try:
        try:
            proc = subprocess.run(
                cmd,
                stdin=stdin,
                stdout=subprocess.PIPE,
                stderr=subprocess.PIPE,
                timeout=timeout,
            )
        except subprocess.TimeoutExpired as exc:
            stdout = exc.stdout if isinstance(exc.stdout, bytes) else b""
            stderr = exc.stderr if isinstance(exc.stderr, bytes) else b""
            proc = subprocess.CompletedProcess(cmd, 124, stdout, stderr)
        elapsed_ms = (time.perf_counter() - started) * 1000.0
        return proc, elapsed_ms
    finally:
        if stdin:
            stdin.close()


def mean_ms(values):
    if not values:
        return 0.0
    return sum(values) / len(values)


def expected_output(case: Path) -> bytes:
    out = case.with_suffix(".out")
    return out.read_bytes() if out.exists() else b""


def actual_observable(proc: subprocess.CompletedProcess) -> bytes:
    if proc.stdout:
        sep = b"" if proc.stdout.endswith(b"\n") else b"\n"
        return proc.stdout + sep + f"{proc.returncode}\n".encode()
    return f"{proc.returncode}\n".encode()


def reference_group_for_case(case: Path) -> str:
    parts = case.resolve().parts
    if "performance" in parts:
        return "performance"
    if "h_functional" in parts:
        return "h_functional"
    if "functional" in parts:
        return "functional"
    raise ValueError(f"cannot infer reference group for case: {case}")


def reference_cpp_for_case(case: Path) -> Path:
    group = reference_group_for_case(case)
    cpp = ROOT / "reference" / group / f"{case.stem}.cpp"
    if not cpp.exists():
        raise FileNotFoundError(f"missing reference source for {case}: {cpp}")
    return cpp


def ours_mode_label(compiler_args) -> str:
    if "-O3" in compiler_args:
        return "O3"
    if "-O2" in compiler_args:
        return "O2"
    if "-O1" in compiler_args:
        return "O1"
    return "O0"


def mode_label(mode: str, compiler_args) -> str:
    if mode == "ours":
        return ours_mode_label(compiler_args)
    return mode.upper()


def compute_score(*, ours_mean_ms: float, baseline_mean_ms: float):
    if ours_mean_ms <= 0.0 or baseline_mean_ms <= 0.0:
        return None
    return 100.0 * baseline_mean_ms / ours_mean_ms


def normalize_scoreboard_row(row):
    normalized = dict(row)
    ours_ok = normalized.get("ours_ok", True)
    o2_ok = normalized.get("o2_ok", True)
    o3_ok = normalized.get("o3_ok", True)
    ours_mean_ms = normalized.get("ours_mean_ms")
    o2_mean_ms = normalized.get("o2_mean_ms")
    o3_mean_ms = normalized.get("o3_mean_ms")

    if normalized.get("score_vs_o2") is None and ours_ok and o2_ok and ours_mean_ms and o2_mean_ms:
        normalized["score_vs_o2"] = compute_score(ours_mean_ms=ours_mean_ms, baseline_mean_ms=o2_mean_ms)
    if normalized.get("score_vs_o3") is None and ours_ok and o3_ok and ours_mean_ms and o3_mean_ms:
        normalized["score_vs_o3"] = compute_score(ours_mean_ms=ours_mean_ms, baseline_mean_ms=o3_mean_ms)

    if normalized.get("gap_vs_o2_ms") is None and ours_ok and o2_ok and ours_mean_ms is not None and o2_mean_ms is not None:
        normalized["gap_vs_o2_ms"] = ours_mean_ms - o2_mean_ms
    if normalized.get("gap_vs_o3_ms") is None and ours_ok and o3_ok and ours_mean_ms is not None and o3_mean_ms is not None:
        normalized["gap_vs_o3_ms"] = ours_mean_ms - o3_mean_ms

    gaps = [gap for gap in (normalized.get("gap_vs_o2_ms"), normalized.get("gap_vs_o3_ms")) if gap is not None]
    normalized["worst_gap_ms"] = max([gap for gap in gaps if gap > 0.0], default=0.0)
    return normalized


def load_cached_baseline_rows(baseline_dir: Path):
    summary_path = baseline_dir / "summary.json"
    with summary_path.open(encoding="utf-8") as f:
        payload = json.load(f)

    rows = {}
    for row in payload.get("scoreboard_rows", []):
        case = row.get("case")
        if case:
            rows[case] = row
    return rows


def merge_cached_baselines(scoreboard_rows, baseline_rows, baseline_dir: Path):
    merged_rows = []
    baseline_source = str(baseline_dir.resolve())
    for row in scoreboard_rows:
        merged = dict(row)
        cached = baseline_rows.get(row["case"], {})
        filled = False
        for mode in ("o2", "o3"):
            mean_key = f"{mode}_mean_ms"
            ok_key = f"{mode}_ok"
            asm_key = f"{mode}_asm"
            if merged.get(mean_key) is None and cached.get(mean_key) is not None:
                merged[mean_key] = cached.get(mean_key)
                merged[ok_key] = cached.get(ok_key, False)
                merged[asm_key] = cached.get(asm_key, "")
                filled = True
        if filled:
            merged["baseline_source"] = baseline_source
        merged_rows.append(normalize_scoreboard_row(merged))
    return merged_rows


def summarize_scoreboard(rows):
    normalized_rows = [normalize_scoreboard_row(row) for row in rows]
    o2_scores = [row["score_vs_o2"] for row in normalized_rows if row.get("score_vs_o2") is not None]
    o3_scores = [row["score_vs_o3"] for row in normalized_rows if row.get("score_vs_o3") is not None]
    hotspots = [
        {
            "case": row["case"],
            "ours_mean_ms": row.get("ours_mean_ms"),
            "o2_mean_ms": row.get("o2_mean_ms"),
            "o3_mean_ms": row.get("o3_mean_ms"),
            "score_vs_o2": row.get("score_vs_o2"),
            "score_vs_o3": row.get("score_vs_o3"),
            "gap_vs_o2_ms": row.get("gap_vs_o2_ms"),
            "gap_vs_o3_ms": row.get("gap_vs_o3_ms"),
            "worst_gap_ms": row["worst_gap_ms"],
        }
        for row in normalized_rows
        if row["worst_gap_ms"] > 0.0
    ]
    hotspots.sort(
        key=lambda row: (
            -row["worst_gap_ms"],
            row.get("score_vs_o3") if row.get("score_vs_o3") is not None else float("inf"),
            row["case"],
        )
    )
    return {
        "case_count": len(normalized_rows),
        "scored_vs_o2": len(o2_scores),
        "scored_vs_o3": len(o3_scores),
        "average_score_vs_o2": mean_ms(o2_scores) if o2_scores else None,
        "average_score_vs_o3": mean_ms(o3_scores) if o3_scores else None,
        "hotspots": hotspots,
    }


def compile_runtime(tmp: Path, timeout: int) -> Path:
    obj = tmp / "sysy_runtime_stub.o"
    proc, _ = timed_run([CROSS_GCC, "-c", "-O2", "-o", str(obj), str(RUNTIME)], timeout=timeout)
    if proc.returncode != 0:
        sys.stderr.write(proc.stderr.decode(errors="replace"))
        raise RuntimeError("failed to compile runtime stub")
    return obj


def compile_mode(case: Path, tmp: Path, runtime_obj: Path, mode: str, compiler_args, timeout: int):
    asm = tmp / f"{case.stem}_{mode}.s"
    exe = tmp / f"{case.stem}_{mode}"
    if mode == "ours":
        compile_cmd = [str(COMPILER), "-S", "-o", str(asm), str(case), *compiler_args]
        link_cmd = [CROSS_GCC, "-static", "-o", str(exe), str(asm), str(runtime_obj)]
    else:
        cpp = reference_cpp_for_case(case)
        opt_flag = "-O2" if mode == "o2" else "-O3"
        compile_cmd = [
            CROSS_GXX,
            "-S",
            opt_flag,
            "-std=c++17",
            "-fno-asynchronous-unwind-tables",
            "-o",
            str(asm),
            str(cpp),
        ]
        link_cmd = [CROSS_GXX, "-static", "-o", str(exe), str(asm), str(runtime_obj)]

    proc, compile_ms = timed_run(compile_cmd, timeout=timeout)
    if proc.returncode != 0:
        return {
            "status": "compile-fail",
            "compile_ms": compile_ms,
            "link_ms": 0.0,
            "returncode": proc.returncode,
            "ok": False,
            "asm_path": None,
            "exe_path": None,
            "stderr": proc.stderr.decode(errors="replace"),
        }

    proc, link_ms = timed_run(link_cmd, timeout=timeout)
    if proc.returncode != 0:
        return {
            "status": "link-fail",
            "compile_ms": compile_ms,
            "link_ms": link_ms,
            "returncode": proc.returncode,
            "ok": False,
            "asm_path": asm,
            "exe_path": None,
            "stderr": proc.stderr.decode(errors="replace"),
        }

    return {
        "status": "built",
        "compile_ms": compile_ms,
        "link_ms": link_ms,
        "returncode": 0,
        "ok": True,
        "asm_path": asm,
        "exe_path": exe,
        "stderr": "",
    }


def run_mode_repeated(case: Path, exe: Path, mode: str, repeat: int, timeout: int):
    runs = []
    want = expected_output(case)
    for run_index in range(1, repeat + 1):
        proc, run_ms = timed_run([QEMU, str(exe)], stdin_path=case.with_suffix(".in"), timeout=timeout)
        ok = actual_observable(proc) == want
        status = "ok" if ok else ("timeout" if proc.returncode == 124 else "mismatch")
        runs.append(
            {
                "case": str(case),
                "case_name": case.stem,
                "mode_key": mode,
                "run_index": run_index,
                "run_ms": run_ms,
                "returncode": proc.returncode,
                "ok": ok,
                "status": status,
            }
        )
    return runs


def emit_asm_artifact(asm_path: Path, output_dir: Path, case_name: str, mode: str):
    asm_dir = output_dir / "asm" / mode
    asm_dir.mkdir(parents=True, exist_ok=True)
    dst = asm_dir / f"{case_name}.s"
    shutil.copyfile(asm_path, dst)
    return dst


def summarize_case_mode(case: Path, mode: str, compiler_args, compile_result, run_rows, asm_artifact_path):
    mode_name = mode_label(mode, compiler_args)
    run_mean_ms = mean_ms([row["run_ms"] for row in run_rows]) if run_rows else 0.0
    returncode = run_rows[-1]["returncode"] if run_rows else compile_result["returncode"]
    ok = compile_result["ok"] and all(row["ok"] for row in run_rows)
    status = compile_result["status"]
    if compile_result["ok"] and run_rows:
        statuses = {row["status"] for row in run_rows}
        if statuses == {"ok"}:
            status = "ok"
        elif "timeout" in statuses:
            status = "timeout"
        else:
            status = "mismatch"

    return {
        "case": str(case),
        "case_name": case.stem,
        "mode": mode_name,
        "mode_key": mode,
        "compile_ms": compile_result["compile_ms"],
        "link_ms": compile_result["link_ms"],
        "run_ms": run_mean_ms,
        "repeat": len(run_rows),
        "returncode": returncode,
        "ok": ok,
        "status": status,
        "asm_path": str(compile_result["asm_path"]) if compile_result["asm_path"] else "",
        "asm_artifact_path": str(asm_artifact_path) if asm_artifact_path else "",
        "raw_run_ms": json.dumps([round(row["run_ms"], 3) for row in run_rows]),
        "stderr": compile_result["stderr"],
    }


def build_scoreboard_rows(summary_rows):
    by_case = {}
    for row in summary_rows:
        by_case.setdefault(row["case_name"], {})[row["mode_key"]] = row

    scoreboard = []
    for case_name in sorted(by_case):
        rows = by_case[case_name]
        ours = rows.get("ours")
        o2 = rows.get("o2")
        o3 = rows.get("o3")
        entry = {
            "case": case_name,
            "ours_mode": ours["mode"] if ours else "",
            "ours_mean_ms": ours["run_ms"] if ours else None,
            "o2_mean_ms": o2["run_ms"] if o2 else None,
            "o3_mean_ms": o3["run_ms"] if o3 else None,
            "ours_ok": ours["ok"] if ours else False,
            "o2_ok": o2["ok"] if o2 else False,
            "o3_ok": o3["ok"] if o3 else False,
            "ours_asm": ours["asm_artifact_path"] if ours else "",
            "o2_asm": o2["asm_artifact_path"] if o2 else "",
            "o3_asm": o3["asm_artifact_path"] if o3 else "",
            "baseline_source": "",
        }
        scoreboard.append(normalize_scoreboard_row(entry))
    return scoreboard


def write_csv(path: Path, fieldnames, rows):
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames)
        writer.writeheader()
        for row in rows:
            writer.writerow(row)


def write_scoreboard_markdown(path: Path, rows, summary):
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", encoding="utf-8") as f:
        f.write("# Latest Benchmark Scoreboard\n\n")
        f.write("| Case | Ours | O2 | O3 | Score vs O2 | Score vs O3 | Gap vs O2 (ms) | Gap vs O3 (ms) |\n")
        f.write("| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |\n")
        for row in rows:
            f.write(
                "| {case} | {ours} | {o2} | {o3} | {s2} | {s3} | {g2} | {g3} |\n".format(
                    case=row["case"],
                    ours=format_optional_float(row.get("ours_mean_ms")),
                    o2=format_optional_float(row.get("o2_mean_ms")),
                    o3=format_optional_float(row.get("o3_mean_ms")),
                    s2=format_optional_float(row.get("score_vs_o2")),
                    s3=format_optional_float(row.get("score_vs_o3")),
                    g2=format_optional_float(row.get("gap_vs_o2_ms")),
                    g3=format_optional_float(row.get("gap_vs_o3_ms")),
                )
            )
        f.write("\n")
        f.write(f"- Average score vs O2: {format_optional_float(summary.get('average_score_vs_o2'))}\n")
        f.write(f"- Average score vs O3: {format_optional_float(summary.get('average_score_vs_o3'))}\n")
        f.write(f"- Scored cases vs O2: {summary.get('scored_vs_o2', 0)}\n")
        f.write(f"- Scored cases vs O3: {summary.get('scored_vs_o3', 0)}\n")
        if summary["hotspots"]:
            f.write("\n## Hotspots\n\n")
            for hotspot in summary["hotspots"][:10]:
                f.write(
                    "- {case}: worst gap {gap} ms, score vs O2 {s2}, score vs O3 {s3}\n".format(
                        case=hotspot["case"],
                        gap=format_optional_float(hotspot["worst_gap_ms"]),
                        s2=format_optional_float(hotspot.get("score_vs_o2")),
                        s3=format_optional_float(hotspot.get("score_vs_o3")),
                    )
                )


def format_optional_float(value):
    if value is None:
        return ""
    return f"{value:.3f}"


def write_json(path: Path, payload):
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", encoding="utf-8") as f:
        json.dump(payload, f, indent=2, ensure_ascii=False)


def write_stdout_summary(summary_rows):
    fieldnames = [
        "case",
        "case_name",
        "mode",
        "compile_ms",
        "link_ms",
        "run_ms",
        "repeat",
        "returncode",
        "ok",
        "status",
        "asm_path",
        "asm_artifact_path",
        "raw_run_ms",
    ]
    writer = csv.DictWriter(sys.stdout, fieldnames=fieldnames)
    writer.writeheader()
    for row in summary_rows:
        writer.writerow({key: row.get(key, "") for key in fieldnames})


def persist_artifacts(output_dir: Path, raw_runs, summary_rows, scoreboard_rows, scoreboard_summary, args):
    output_dir.mkdir(parents=True, exist_ok=True)
    raw_fieldnames = ["case", "case_name", "mode_key", "run_index", "run_ms", "returncode", "ok", "status"]
    write_csv(output_dir / "raw_runs.csv", raw_fieldnames, raw_runs)

    summary_fieldnames = [
        "case",
        "case_name",
        "mode",
        "mode_key",
        "compile_ms",
        "link_ms",
        "run_ms",
        "repeat",
        "returncode",
        "ok",
        "status",
        "asm_path",
        "asm_artifact_path",
        "raw_run_ms",
        "stderr",
    ]
    write_csv(output_dir / "case_summary.csv", summary_fieldnames, summary_rows)

    scoreboard_fieldnames = [
        "case",
        "ours_mode",
        "ours_mean_ms",
        "o2_mean_ms",
        "o3_mean_ms",
        "score_vs_o2",
        "score_vs_o3",
        "gap_vs_o2_ms",
        "gap_vs_o3_ms",
        "worst_gap_ms",
        "ours_ok",
        "o2_ok",
        "o3_ok",
        "ours_asm",
        "o2_asm",
        "o3_asm",
        "baseline_source",
    ]
    write_csv(output_dir / "scoreboard.csv", scoreboard_fieldnames, scoreboard_rows)
    write_scoreboard_markdown(output_dir / "scoreboard.md", scoreboard_rows, scoreboard_summary)
    write_json(
        output_dir / "summary.json",
        {
            "config": {
                "repeat": args.repeat,
                "modes": args.modes,
                "compiler_args": args.compiler_arg,
                "timeout": args.timeout,
                "cases": [str(Path(case).resolve()) for case in args.cases],
                "baseline_dir": str(args.baseline_dir.resolve()) if args.baseline_dir else "",
            },
            "scoreboard_summary": scoreboard_summary,
            "scoreboard_rows": scoreboard_rows,
        },
    )


def bench_case(case: Path, tmp: Path, runtime_obj: Path, mode: str, compiler_args, repeat: int, timeout: int, output_dir, emit_asm_artifacts: bool):
    compile_result = compile_mode(case, tmp, runtime_obj, mode, compiler_args, timeout)
    asm_artifact_path = None
    run_rows = []
    if compile_result["ok"]:
        if emit_asm_artifacts and output_dir and compile_result["asm_path"]:
            asm_artifact_path = emit_asm_artifact(compile_result["asm_path"], output_dir, case.stem, mode)
        run_rows = run_mode_repeated(case, compile_result["exe_path"], mode, repeat, timeout)
    summary_row = summarize_case_mode(case, mode, compiler_args, compile_result, run_rows, asm_artifact_path)
    return summary_row, run_rows


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("cases", nargs="+", type=Path)
    parser.add_argument("--compiler-arg", action="append", default=[])
    parser.add_argument("--timeout", type=int, default=60)
    parser.add_argument("--allow-failures", action="store_true")
    parser.add_argument("--repeat", type=int, default=1)
    parser.add_argument("--modes", nargs="+", choices=MODE_CHOICES, default=["ours"])
    parser.add_argument("--output-dir", type=Path)
    parser.add_argument("--emit-asm-artifacts", action="store_true")
    parser.add_argument("--baseline-dir", type=Path)
    args = parser.parse_args(normalize_compiler_args(sys.argv[1:]))

    failures = 0
    raw_runs = []
    summary_rows = []
    total = len(args.cases) * len(args.modes)
    case_i = 0
    started_all = time.time()
    print(f"[bench] {len(args.cases)} cases × {len(args.modes)} modes × {args.repeat} repeats = "
          f"{len(args.cases) * len(args.modes) * args.repeat} executions", flush=True)
    print(f"[bench] modes: {', '.join(args.modes)}, timeout: {args.timeout}s", flush=True)
    print(f"[bench] output dir: {args.output_dir or '(stdout only)'}", flush=True)
    print(flush=True)
    with tempfile.TemporaryDirectory() as td:
        tmp = Path(td)
        runtime_obj = compile_runtime(tmp, args.timeout)
        print(f"[bench] runtime compiled, starting cases...", flush=True)
        for case in args.cases:
            case_start = time.time()
            ours_run_ms = None
            for mode in args.modes:
                case_i += 1
                mode_name = mode_label(mode, args.compiler_arg)
                print(f"  [{case_i}/{total}] {case.name} ({mode_name}) ... ", end="", flush=True)
                summary_row, run_rows = bench_case(
                    case.resolve(),
                    tmp,
                    runtime_obj,
                    mode,
                    args.compiler_arg,
                    args.repeat,
                    args.timeout,
                    args.output_dir,
                    args.emit_asm_artifacts,
                )
                summary_rows.append(summary_row)
                raw_runs.extend(run_rows)
                status = summary_row["status"]
                run_ms = summary_row["run_ms"]
                if summary_row["ok"]:
                    if mode == "ours":
                        ours_run_ms = run_ms
                    if mode in ("o2", "o3") and ours_run_ms is not None and ours_run_ms > 0:
                        score = 100.0 * run_ms / ours_run_ms
                        print(f"OK  {run_ms:.1f}ms  score={score:.1f}", flush=True)
                    else:
                        print(f"OK  {run_ms:.1f}ms", flush=True)
                else:
                    print(f"FAIL ({status})", flush=True)
                    failures += 1
            case_elapsed = time.time() - case_start
            done = case_i // len(args.modes)
            remaining = total // len(args.modes) - done
            if remaining > 0:
                eta = (case_elapsed / done) * remaining if done > 0 else 0
                print(f"  └─ {case.name} done in {case_elapsed:.0f}s  |  "
                      f"{remaining} cases left, ETA ~{eta:.0f}s", flush=True)
        elapsed = time.time() - started_all
        print(f"\n[bench] all done in {elapsed:.0f}s ({elapsed/60:.1f}min)", flush=True)

    scoreboard_rows = build_scoreboard_rows(summary_rows)
    if args.baseline_dir:
        scoreboard_rows = merge_cached_baselines(
            scoreboard_rows,
            load_cached_baseline_rows(args.baseline_dir),
            args.baseline_dir,
        )
    scoreboard_summary = summarize_scoreboard(scoreboard_rows)
    if args.output_dir:
        persist_artifacts(args.output_dir, raw_runs, summary_rows, scoreboard_rows, scoreboard_summary, args)
    else:
        write_stdout_summary(summary_rows)

    return 0 if args.allow_failures or failures == 0 else 1


if __name__ == "__main__":
    raise SystemExit(main())
