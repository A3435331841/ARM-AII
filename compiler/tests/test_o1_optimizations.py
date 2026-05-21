#!/usr/bin/env python3
import importlib.util
import subprocess
import tempfile
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[2]
COMPILER = ROOT / "compiler" / "build" / "compiler"
RUNTIME = ROOT / "compiler" / "tests" / "sysy_runtime_stub.c"
BENCH_CASES_PATH = ROOT / "compiler" / "tests" / "bench_cases.py"

_bench_spec = importlib.util.spec_from_file_location("bench_cases_module", BENCH_CASES_PATH)
bench_cases = importlib.util.module_from_spec(_bench_spec)
assert _bench_spec.loader is not None
_bench_spec.loader.exec_module(bench_cases)


def compile_to_asm(source: str) -> str:
    with tempfile.TemporaryDirectory() as td:
        tmp = Path(td)
        sy = tmp / "case.sy"
        asm = tmp / "case.s"
        sy.write_text(source, encoding="utf-8")
        proc = subprocess.run(
            [str(COMPILER), "-S", "-o", str(asm), str(sy), "-O1"],
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            timeout=30,
        )
        if proc.returncode != 0:
            raise AssertionError(proc.stdout + proc.stderr)
        return asm.read_text(encoding="utf-8")


def compile_and_run(source: str, stdin_data: str) -> str:
    with tempfile.TemporaryDirectory() as td:
        tmp = Path(td)
        sy = tmp / "case.sy"
        asm = tmp / "case.s"
        exe = tmp / "case"
        runtime_obj = tmp / "sysy_runtime_stub.o"
        sy.write_text(source, encoding="utf-8")
        subprocess.run(
            ["aarch64-linux-gnu-gcc", "-c", "-O2", "-o", str(runtime_obj), str(RUNTIME)],
            check=True,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            timeout=30,
        )
        subprocess.run(
            [str(COMPILER), "-S", "-o", str(asm), str(sy), "-O1"],
            check=True,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            timeout=30,
        )
        subprocess.run(
            ["aarch64-linux-gnu-gcc", "-static", "-o", str(exe), str(asm), str(runtime_obj)],
            check=True,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            timeout=30,
        )
        proc = subprocess.run(
            ["qemu-aarch64", str(exe)],
            input=stdin_data,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            timeout=30,
        )
        if proc.returncode != 0:
            raise AssertionError(proc.stdout + proc.stderr)
        return proc.stdout


def run_analysis_harness(source: str) -> str:
    with tempfile.TemporaryDirectory() as td:
        tmp = Path(td)
        cpp = tmp / "analysis_test.cpp"
        exe = tmp / "analysis_test"
        cpp.write_text(source, encoding="utf-8")
        proc = subprocess.run(
            [
                "g++",
                "-std=c++17",
                "-I",
                str(ROOT / "compiler" / "src"),
                str(cpp),
                str(ROOT / "compiler" / "src" / "opt" / "pass_manager.cpp"),
                str(ROOT / "compiler" / "src" / "lir" / "codegen.cpp"),
                "-o",
                str(exe),
            ],
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            timeout=30,
        )
        if proc.returncode != 0:
            raise AssertionError(proc.stdout + proc.stderr)
        proc = subprocess.run(
            [str(exe)],
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            timeout=30,
        )
        if proc.returncode != 0:
            raise AssertionError(proc.stdout + proc.stderr)
        return proc.stdout


def run_full_pipeline_analysis_harness(source: str) -> str:
    with tempfile.TemporaryDirectory() as td:
        tmp = Path(td)
        cpp = tmp / "analysis_test.cpp"
        exe = tmp / "analysis_test"
        cpp.write_text(source, encoding="utf-8")
        proc = subprocess.run(
            [
                "g++",
                "-std=c++17",
                "-I",
                str(ROOT / "compiler" / "src"),
                str(cpp),
                str(ROOT / "compiler" / "src" / "frontend" / "lexer.cpp"),
                str(ROOT / "compiler" / "src" / "frontend" / "parser.cpp"),
                str(ROOT / "compiler" / "src" / "frontend" / "sema.cpp"),
                str(ROOT / "compiler" / "src" / "hir" / "hir_builder.cpp"),
                str(ROOT / "compiler" / "src" / "opt" / "pass_manager.cpp"),
                str(ROOT / "compiler" / "src" / "lir" / "codegen.cpp"),
                "-o",
                str(exe),
            ],
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            timeout=30,
        )
        if proc.returncode != 0:
            raise AssertionError(proc.stdout + proc.stderr)
        proc = subprocess.run(
            [str(exe)],
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            timeout=30,
        )
        if proc.returncode != 0:
            raise AssertionError(proc.stdout + proc.stderr)
        return proc.stdout


class O1OptimizationAsmTest(unittest.TestCase):
    def test_benchmark_reference_cpp_resolution(self):
        case = ROOT / "测试样例" / "performance" / "conv2d-1.sy"
        expected = ROOT / "reference" / "performance" / "conv2d-1.cpp"

        resolved = bench_cases.reference_cpp_for_case(case)

        self.assertEqual(resolved, expected)

    def test_benchmark_score_can_exceed_hundred(self):
        score = bench_cases.compute_score(ours_mean_ms=80.0, baseline_mean_ms=100.0)

        self.assertEqual(score, 125.0)

    def test_benchmark_summary_ranks_hotspots(self):
        rows = [
            {
                "case": "conv2d-1",
                "ours_mean_ms": 200.0,
                "o2_mean_ms": 100.0,
                "o3_mean_ms": 80.0,
                "ours_ok": True,
                "o2_ok": True,
                "o3_ok": True,
            },
            {
                "case": "crc1",
                "ours_mean_ms": 90.0,
                "o2_mean_ms": 120.0,
                "o3_mean_ms": 110.0,
                "ours_ok": True,
                "o2_ok": True,
                "o3_ok": True,
            },
        ]

        summary = bench_cases.summarize_scoreboard(rows)

        self.assertEqual(summary["hotspots"][0]["case"], "conv2d-1")
        self.assertAlmostEqual(summary["average_score_vs_o2"], 91.66666666666667)
        self.assertAlmostEqual(summary["average_score_vs_o3"], 81.11111111111111)

    def test_cached_baseline_rows_merge_into_ours_scoreboard(self):
        with tempfile.TemporaryDirectory() as td:
            baseline_dir = Path(td)
            (baseline_dir / "summary.json").write_text(
                """
                {
                  "scoreboard_rows": [
                    {
                      "case": "fft0",
                      "o2_mean_ms": 50.0,
                      "o3_mean_ms": 40.0,
                      "o2_ok": true,
                      "o3_ok": true,
                      "o2_asm": "asm/o2/fft0.s",
                      "o3_asm": "asm/o3/fft0.s"
                    }
                  ]
                }
                """,
                encoding="utf-8",
            )
            current = [
                {
                    "case": "fft0",
                    "ours_mode": "O1",
                    "ours_mean_ms": 100.0,
                    "ours_ok": True,
                    "o2_ok": False,
                    "o3_ok": False,
                }
            ]

            baseline = bench_cases.load_cached_baseline_rows(baseline_dir)
            merged = bench_cases.merge_cached_baselines(current, baseline, baseline_dir)

            self.assertEqual(merged[0]["o2_mean_ms"], 50.0)
            self.assertEqual(merged[0]["o3_mean_ms"], 40.0)
            self.assertAlmostEqual(merged[0]["score_vs_o2"], 50.0)
            self.assertAlmostEqual(merged[0]["score_vs_o3"], 40.0)
            self.assertEqual(merged[0]["baseline_source"], str(baseline_dir))

    def test_cached_baseline_does_not_override_fresh_baseline_modes(self):
        with tempfile.TemporaryDirectory() as td:
            baseline_dir = Path(td)
            (baseline_dir / "summary.json").write_text(
                """
                {
                  "scoreboard_rows": [
                    {
                      "case": "crc1",
                      "o2_mean_ms": 30.0,
                      "o3_mean_ms": 25.0,
                      "o2_ok": true,
                      "o3_ok": true
                    }
                  ]
                }
                """,
                encoding="utf-8",
            )
            current = [
                {
                    "case": "crc1",
                    "ours_mode": "O1",
                    "ours_mean_ms": 60.0,
                    "o2_mean_ms": 20.0,
                    "o2_ok": True,
                    "o3_ok": False,
                    "ours_ok": True,
                }
            ]

            baseline = bench_cases.load_cached_baseline_rows(baseline_dir)
            merged = bench_cases.merge_cached_baselines(current, baseline, baseline_dir)

            self.assertEqual(merged[0]["o2_mean_ms"], 20.0)
            self.assertEqual(merged[0]["o3_mean_ms"], 25.0)
            self.assertAlmostEqual(merged[0]["score_vs_o2"], 33.333333333333336)
            self.assertAlmostEqual(merged[0]["score_vs_o3"], 41.66666666666667)

    def test_constant_expression_is_folded(self):
        asm = compile_to_asm(
            """
            int main() {
              int x = 2 * 3 + 4;
              putint(x);
              return 0;
            }
            """
        )

        self.assertNotIn("\tmul w8,w8,w9\n", asm)
        self.assertNotIn("\tadd w8,w8,w9\n", asm)

    def test_power_of_two_divrem_avoids_sdiv(self):
        asm = compile_to_asm(
            """
            int main() {
              int x = getint();
              putint(x / 16);
              putch(10);
              putint(x % 16);
              return 0;
            }
            """
        )

        self.assertNotIn("\tsdiv ", asm)
        self.assertIn("\tasr ", asm)

    def test_power_of_two_divrem_preserves_signed_semantics(self):
        source = """
        int main() {
          int x = getint();
          putint(x / 16);
          putch(32);
          putint(x % 16);
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, "-33\n"), "-2 -1\n")
        self.assertEqual(compile_and_run(source, "33\n"), "2 1\n")

    def test_immediate_increment_does_not_materialize_one(self):
        asm = compile_to_asm(
            """
            int main() {
              int i = 0;
              while (i < 10) {
                i = i + 1;
              }
              return i;
            }
            """
        )

        if ".Lmain_while.body1:\n" in asm:
            body = asm.split(".Lmain_while.body1:\n", 1)[1].split(".Lmain_while.end2:\n", 1)[0]
            self.assertNotIn("\tmovz w8, #1\n", body)
        self.assertIn("\tadd w8,w8,#1\n", asm)

    def test_small_constant_add_sub_use_immediates(self):
        asm = compile_to_asm(
            """
            int main() {
              int x = getint();
              int a = x + 7;
              int b = x - 9;
              putint(a);
              putch(10);
              putint(b);
              return 0;
            }
            """
        )

        self.assertIn("\tadd w8,w8,#7\n", asm)
        self.assertIn("\tsub w8,w8,#9\n", asm)

    def test_small_constant_compare_uses_cmp_immediate(self):
        asm = compile_to_asm(
            """
            int main() {
              int i = 0;
              while (i < 10) {
                i = i + 1;
              }
              return i;
            }
            """
        )

        self.assertIn("\tcmp w8,#10\n", asm)
        self.assertNotIn("\tmovz w8, #10\n", asm)

    def test_compare_result_branch_is_fused(self):
        asm = compile_to_asm(
            """
            int main() {
              int i = 0;
              while (i < 10) {
                i = i + 1;
              }
              return i;
            }
            """
        )

        self.assertIn("\tb.ge .Lmain_while.end2\n", asm)
        self.assertNotIn("\tcset w8,lt\n", asm)

    def test_mod_two_compare_branch_uses_bit_test(self):
        asm = compile_to_asm(
            """
            int main() {
              int x = getint();
              if (x % 2 == 0) {
                putint(1);
              } else {
                putint(0);
              }
              return 0;
            }
            """
        )

        self.assertIn("\ttbnz w8,#0,", asm)
        self.assertNotIn("\tsdiv ", asm)
        self.assertNotIn("\tsub w8,w11,w10\n", asm)
        self.assertNotIn("\tcset w8,eq\n", asm)

    def test_mod_two_compare_one_preserves_signed_remainder_semantics(self):
        source = """
        int main() {
          int x = getint();
          if (x % 2 == 1) {
            putint(1);
          } else {
            putint(0);
          }
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, "-7\n"), "0\n")
        self.assertEqual(compile_and_run(source, "7\n"), "1\n")

    def test_mod_two_bit_test_preserves_loaded_value_runtime(self):
        source = """
        int main() {
          int x = getint();
          int y = getint();
          int ans = 0;
          if (x % 2) {
            if (y % 2 == 0) {
              ans = 1;
            }
          } else if (y % 2) {
            ans = 2;
          }
          putint(ans);
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, "1\n2\n"), "1\n")
        self.assertEqual(compile_and_run(source, "1\n3\n"), "0\n")
        self.assertEqual(compile_and_run(source, "2\n3\n"), "2\n")
        self.assertEqual(compile_and_run(source, "2\n4\n"), "0\n")

    def test_single_use_add_followed_by_store_skips_temp_spill(self):
        asm = compile_to_asm(
            """
            int main() {
              int i = 0;
              i = i + 1;
              return i;
            }
            """
        )

        self.assertNotIn("\tldr w8, [x17]\n", asm)
        self.assertNotIn("\tstr w8, [x17]\n", asm)
        self.assertNotIn("\tldr w8, [x9]\n", asm)
        self.assertNotIn("\tstr w8, [x9]\n", asm)

    def test_single_use_add_followed_by_ret_skips_temp_spill(self):
        asm = compile_to_asm(
            """
            int main() {
              int i = 0;
              return i + 1;
            }
            """
        )

        self.assertNotIn("\tldr w8, [x17]\n", asm)
        self.assertNotIn("\tstr w8, [x17]\n", asm)
        self.assertNotIn("\tldr w8, [x9]\n", asm)
        self.assertNotIn("\tstr w8, [x9]\n", asm)
        self.assertIn("\tmov w0,w8\n", asm)

    def test_redundant_local_reload_is_forwarded(self):
        asm = compile_to_asm(
            """
            int main() {
              int i = 3;
              int a = i + 1;
              int b = i + 2;
              return a + b;
            }
            """
        )

        self.assertLessEqual(asm.count("\tldr w8, [x9]\n"), 3)

    def test_recent_vreg_spill_reloads_are_forwarded(self):
        asm = compile_to_asm(
            """
            int main() {
              int i = 3;
              int a = i + 1;
              int b = i + 2;
              return a + b;
            }
            """
        )

        self.assertNotIn("\tldr w9, [x17]\n", asm)
        self.assertLessEqual(asm.count("\tldr w8, [x17]\n"), 1)

    def test_mul_add_is_emitted_as_madd(self):
        asm = compile_to_asm(
            """
            int main() {
              int a = getint();
              int b = getint();
              int c = getint();
              int x = a * b + c;
              putint(x);
              return 0;
            }
            """
        )

        self.assertIn("\tmadd w8,w8,w9,w10\n", asm)

    def test_mul_sub_is_emitted_as_msub(self):
        asm = compile_to_asm(
            """
            int main() {
              int a = getint();
              int b = getint();
              int c = getint();
              int x = c - a * b;
              putint(x);
              return 0;
            }
            """
        )

        self.assertIn("\tmsub w8,w8,w9,w10\n", asm)

    def test_mul_accumulate_fusion_preserves_runtime(self):
        source = """
        int main() {
          int a = getint();
          int b = getint();
          int c = getint();
          putint(a * b + c);
          putch(10);
          putint(c - a * b);
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, "7\n5\n11\n"), "46\n-24\n")

    def test_loaded_mul_add_is_emitted_as_madd_without_reload(self):
        source = """
        int A[4];
        int B[4];

        int main() {
          int i = getint();
          int c = getint();
          int x = A[i] * B[i] + c;
          putint(x);
          return 0;
        }
        """

        asm = compile_to_asm(source)

        self.assertIn("\tmadd w8,w8,w9,w10\n", asm)

    def test_loaded_mul_sub_is_emitted_as_msub_without_reload(self):
        source = """
        int A[4];
        int B[4];

        int main() {
          int i = getint();
          int c = getint();
          int x = c - A[i] * B[i];
          putint(x);
          return 0;
        }
        """

        asm = compile_to_asm(source)

        self.assertIn("\tmsub w8,w8,w9,w10\n", asm)

    def test_constant_multiply_power_of_two_uses_shift(self):
        asm = compile_to_asm(
            """
            int main() {
              int a = getint();
              int x = a * 64;
              putint(x);
              return 0;
            }
            """
        )

        self.assertNotIn("\tmul w8,w8,w9\n", asm)
        self.assertIn("\tlsl w8,w8,#6\n", asm)

    def test_constant_multiply_two_bits_uses_shift_add(self):
        asm = compile_to_asm(
            """
            int main() {
              int a = getint();
              int x = a * 12;
              putint(x);
              return 0;
            }
            """
        )

        self.assertNotIn("\tmul w8,w8,w9\n", asm)
        self.assertIn("\tadd w8,w8,w9\n", asm)
        self.assertIn("\tlsl w8,w8,#2\n", asm)
        self.assertIn("\tlsl w9,w8,#3\n", asm)

    def test_constant_multiply_near_power_uses_shift_sub(self):
        asm = compile_to_asm(
            """
            int main() {
              int a = getint();
              int x = a * 60;
              putint(x);
              return 0;
            }
            """
        )

        self.assertNotIn("\tmul w8,w8,w9\n", asm)
        self.assertIn("\tsub w8,w8,w9\n", asm)
        self.assertIn("\tlsl w8,w8,#6\n", asm)
        self.assertIn("\tlsl w9,w8,#2\n", asm)

    def test_constant_multiply_strength_reduction_preserves_runtime(self):
        source = """
        int main() {
          int a = getint();
          putint(a * 64);
          putch(10);
          putint(a * 12);
          putch(10);
          putint(a * 60);
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, "-7\n"), "-448\n-84\n-420\n")

    def test_idx_style_tiny_helper_call_is_inlined(self):
        asm = compile_to_asm(
            """
            int idx(int r, int c, int n) {
              return r * n + c;
            }

            int main() {
              int r = getint();
              int c = getint();
              int n = getint();
              int x = idx(r, c, n);
              putint(x);
              return 0;
            }
            """
        )

        self.assertNotIn("\tbl idx\n", asm)
        self.assertIn("\tmadd w8,w8,w9,w10\n", asm)

    def test_tiny_helper_inlining_preserves_runtime(self):
        source = """
        int idx(int r, int c, int n) {
          return r * n + c;
        }

        int main() {
          int r = getint();
          int c = getint();
          int n = getint();
          putint(idx(r, c, n));
          putch(10);
          putint(idx(c, r, n));
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, "7\n5\n11\n"), "82\n62\n")

    def test_single_block_global_state_helper_call_is_inlined(self):
        asm = compile_to_asm(
            """
            int state;

            int next_state() {
              state = state + state * 8;
              state = state + state / 16;
              return state;
            }

            int main() {
              state = getint();
              int i = 0;
              int acc = 0;
              while (i < 4) {
                acc = acc + next_state();
                i = i + 1;
              }
              putint(acc);
              return 0;
            }
            """
        )

        self.assertNotIn("\tbl next_state\n", asm)

    def test_single_block_global_state_helper_inlining_preserves_runtime(self):
        source = """
        int state;

        int next_state() {
          state = state + state * 8;
          state = state + state / 16;
          return state;
        }

        int main() {
          state = getint();
          putint(next_state());
          putch(10);
          putint(next_state());
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, "3\n"), "28\n267\n")

    def test_branching_helper_is_not_inlined(self):
        asm = compile_to_asm(
            """
            int select_pos(int x) {
              if (x > 0) {
                return x;
              }
              return 0 - x;
            }

            int main() {
              int x = getint();
              putint(select_pos(x));
              return 0;
            }
            """
        )

        self.assertIn("\tbl select_pos\n", asm)

    def test_self_tail_recursion_is_rewritten_to_loop(self):
        asm = compile_to_asm(
            """
            int sum_down(int n, int acc) {
              if (n <= 0) {
                return acc;
              }
              return sum_down(n - 1, acc + n);
            }

            int main() {
              int n = getint();
              putint(sum_down(n, 0));
              return 0;
            }
            """
        )

        body = asm.split("sum_down:\n", 1)[1].split("\n\t.global main", 1)[0]
        self.assertNotIn("\tbl sum_down\n", body)
        self.assertNotIn("\tbl sum_down\n", asm)

    def test_self_tail_recursion_preserves_parallel_parameter_updates(self):
        source = """
        int gcd_like(int a, int b) {
          if (b == 0) {
            return a;
          }
          return gcd_like(b, a % b);
        }

        int main() {
          putint(gcd_like(84, 30));
          putch(10);
          putint(gcd_like(1071, 462));
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, ""), "6\n21\n")

    def test_self_tail_recursion_with_multiple_returns_preserves_runtime(self):
        source = """
        int lim;

        int step_count(int n, int dep) {
          if (n == 1) {
            return dep;
          }
          if (n % 2 == 0) {
            return step_count(n / 2, dep + 1);
          }
          if (n * 3 + 1 <= lim) {
            return step_count(n * 3 + 1, dep + 1);
          }
          if (n * 4 + 1 <= lim) {
            return step_count(n * 4 + 1, dep + 1);
          }
          return 7;
        }

        int main() {
          lim = getint();
          int ans = 0;
          int i = 1;
          while (i <= lim) {
            ans = ans + step_count(i, 0);
            i = i + 1;
          }
          putint(ans);
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, "10\n"), "48\n")

    def test_non_tail_recursive_call_is_not_rewritten(self):
        asm = compile_to_asm(
            """
            int count_down(int n) {
              if (n <= 0) {
                return 0;
              }
              return count_down(n - 1) + 1;
            }

            int main() {
              putint(count_down(getint()));
              return 0;
            }
            """
        )

        body = asm.split("count_down:\n", 1)[1].split("\n\t.global main", 1)[0]
        self.assertIn("\tbl count_down\n", body)

    def test_block_local_cse_reuses_duplicate_pure_scalar_expression(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();
                func.paramTypes = {common::intTy(), common::intTy()};
                func.paramRegs = {1, 2};

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr mul1;
                mul1.op = hir::Op::Mul;
                mul1.dest = 3;
                mul1.args = {1, 2};
                mul1.type = common::intTy();
                hir::Instr mul2;
                mul2.op = hir::Op::Mul;
                mul2.dest = 4;
                mul2.args = {1, 2};
                mul2.type = common::intTy();
                hir::Instr add;
                add.op = hir::Op::Add;
                add.dest = 5;
                add.args = {3, 4};
                add.type = common::intTy();
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {5};
                entry.instrs = {mul1, mul2, add, ret};
                func.blocks = {entry};

                hir::Module mod;
                mod.funcs.push_back(func);

                opt::PassManager pm;
                pm.runO1(mod);

                int mul_count = 0;
                for (const auto& instr : mod.funcs[0].blocks[0].instrs) {
                    if (instr.op == hir::Op::Mul) ++mul_count;
                    if (instr.op == hir::Op::Add && instr.args.size() == 2) {
                        if (instr.args[0] != instr.args[1]) return 1;
                    }
                }
                if (mul_count != 1) return 2;
                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_block_local_algebraic_identities_remove_neutral_ops(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();
                func.paramTypes = {common::intTy()};
                func.paramRegs = {1};

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr c0;
                c0.op = hir::Op::Add;
                c0.dest = 2;
                c0.imm = 0;
                c0.type = common::intTy();
                hir::Instr c1;
                c1.op = hir::Op::Add;
                c1.dest = 3;
                c1.imm = 1;
                c1.type = common::intTy();
                hir::Instr add_zero;
                add_zero.op = hir::Op::Add;
                add_zero.dest = 4;
                add_zero.args = {1, 2};
                add_zero.type = common::intTy();
                hir::Instr mul_one;
                mul_one.op = hir::Op::Mul;
                mul_one.dest = 5;
                mul_one.args = {4, 3};
                mul_one.type = common::intTy();
                hir::Instr sub_zero;
                sub_zero.op = hir::Op::Sub;
                sub_zero.dest = 6;
                sub_zero.args = {5, 2};
                sub_zero.type = common::intTy();
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {6};
                entry.instrs = {c0, c1, add_zero, mul_one, sub_zero, ret};
                func.blocks = {entry};

                hir::Module mod;
                mod.funcs.push_back(func);

                opt::PassManager pm;
                pm.runO1(mod);

                const auto& block = mod.funcs[0].blocks[0];
                if (block.instrs.empty() || block.instrs.back().op != hir::Op::Ret) return 1;
                if (block.instrs.back().args.size() != 1 || block.instrs.back().args[0] != 1) return 2;
                for (const auto& instr : block.instrs) {
                    if ((instr.op == hir::Op::Add || instr.op == hir::Op::Mul || instr.op == hir::Op::Sub) &&
                        instr.args.size() == 2) {
                        return 3;
                    }
                }
                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_block_local_bitwise_identities_preserve_zero_and_self_semantics(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            static hir::Function make_bitwise_func(const char* name, hir::Op op) {
                hir::Function func;
                func.name = name;
                func.retType = common::intTy();
                func.paramTypes = {common::intTy()};
                func.paramRegs = {1};

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr c0;
                c0.op = hir::Op::Add;
                c0.dest = 2;
                c0.imm = 0;
                c0.type = common::intTy();
                hir::Instr bit_op;
                bit_op.op = op;
                bit_op.dest = 3;
                bit_op.args = {1, 2};
                bit_op.type = common::intTy();
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {3};
                entry.instrs = {c0, bit_op, ret};
                func.blocks = {entry};
                return func;
            }

            int main() {
                hir::Module mod;
                mod.funcs.push_back(make_bitwise_func("f_and", hir::Op::And));
                mod.funcs.push_back(make_bitwise_func("f_or", hir::Op::Or));
                mod.funcs.push_back(make_bitwise_func("f_xor", hir::Op::Xor));

                opt::PassManager pm;
                pm.runO1(mod);

                const auto& and_block = mod.funcs[0].blocks[0];
                const auto& or_block = mod.funcs[1].blocks[0];
                const auto& xor_block = mod.funcs[2].blocks[0];
                if (and_block.instrs.size() < 2 || and_block.instrs.back().op != hir::Op::Ret) return 1;
                int and_ret = and_block.instrs.back().args[0];
                bool and_is_zero_const = false;
                for (const auto& instr : and_block.instrs) {
                    if (instr.dest == and_ret && instr.op == hir::Op::Add && instr.args.empty() && instr.imm == 0) {
                        and_is_zero_const = true;
                    }
                }
                if (!and_is_zero_const) return 2;
                if (or_block.instrs.back().op != hir::Op::Ret || or_block.instrs.back().args[0] != 1) return 3;
                if (xor_block.instrs.back().op != hir::Op::Ret || xor_block.instrs.back().args[0] != 1) return 4;
                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_bit_loop_helpers_emit_native_bitwise_ops(self):
        asm = compile_to_asm(
            """
            int _and(int a, int b) {
              int bit_a, bit_b;
              int len = 32, result = 0, power = 1;
              while (len) {
                bit_a = a % 2;
                bit_b = b % 2;
                a = a / 2;
                b = b / 2;
                if (bit_a == 1 && bit_b == 1) {
                  result = result + power;
                }
                power = power * 2;
                len = len - 1;
              }
              return result;
            }

            int _xor(int a, int b) {
              int bit_a, bit_b;
              int len = 32, result = 0, power = 1;
              while (len) {
                bit_a = a % 2;
                bit_b = b % 2;
                a = a / 2;
                b = b / 2;
                if (bit_a != bit_b) {
                  result = result + power;
                }
                power = power * 2;
                len = len - 1;
              }
              return result;
            }

            int _or(int a, int b) {
              int bit_a, bit_b;
              int len = 32, result = 0, power = 1;
              while (len) {
                bit_a = a % 2;
                bit_b = b % 2;
                a = a / 2;
                b = b / 2;
                if (bit_a == 1 || bit_b == 1) {
                  result = result + power;
                }
                power = power * 2;
                len = len - 1;
              }
              return result;
            }

            int main() {
              int a = getint();
              int b = getint();
              putint(_and(a, b));
              putch(10);
              putint(_xor(a, b));
              putch(10);
              putint(_or(a, b));
              return 0;
            }
            """
        )

        self.assertIn("\tand ", asm)
        self.assertIn("\teor ", asm)
        self.assertIn("\torr ", asm)
        self.assertIn(".L_and_entry.bitfast:\n", asm)
        self.assertIn(".L_xor_entry.bitfast:\n", asm)
        self.assertIn(".L_or_entry.bitfast:\n", asm)

    def test_bit_loop_helper_rewrite_preserves_positive_runtime(self):
        source = """
        int _and(int a, int b) {
          int bit_a, bit_b;
          int len = 32, result = 0, power = 1;
          while (len) {
            bit_a = a % 2;
            bit_b = b % 2;
            a = a / 2;
            b = b / 2;
            if (bit_a == 1 && bit_b == 1) {
              result = result + power;
            }
            power = power * 2;
            len = len - 1;
          }
          return result;
        }

        int _xor(int a, int b) {
          int bit_a, bit_b;
          int len = 32, result = 0, power = 1;
          while (len) {
            bit_a = a % 2;
            bit_b = b % 2;
            a = a / 2;
            b = b / 2;
            if (bit_a != bit_b) {
              result = result + power;
            }
            power = power * 2;
            len = len - 1;
          }
          return result;
        }

        int _or(int a, int b) {
          int bit_a, bit_b;
          int len = 32, result = 0, power = 1;
          while (len) {
            bit_a = a % 2;
            bit_b = b % 2;
            a = a / 2;
            b = b / 2;
            if (bit_a == 1 || bit_b == 1) {
              result = result + power;
            }
            power = power * 2;
            len = len - 1;
          }
          return result;
        }

        int main() {
          int a = getint();
          int b = getint();
          putint(_and(a, b));
          putch(32);
          putint(_xor(a, b));
          putch(32);
          putint(_or(a, b));
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, "6\n3\n"), "2 5 7\n")

    def test_bit_loop_helper_rewrite_preserves_negative_runtime(self):
        source = """
        int _and(int a, int b) {
          int bit_a, bit_b;
          int len = 32, result = 0, power = 1;
          while (len) {
            bit_a = a % 2;
            bit_b = b % 2;
            a = a / 2;
            b = b / 2;
            if (bit_a == 1 && bit_b == 1) {
              result = result + power;
            }
            power = power * 2;
            len = len - 1;
          }
          return result;
        }

        int _xor(int a, int b) {
          int bit_a, bit_b;
          int len = 32, result = 0, power = 1;
          while (len) {
            bit_a = a % 2;
            bit_b = b % 2;
            a = a / 2;
            b = b / 2;
            if (bit_a != bit_b) {
              result = result + power;
            }
            power = power * 2;
            len = len - 1;
          }
          return result;
        }

        int main() {
          int a = getint();
          int b = getint();
          putint(_and(a, b));
          putch(32);
          putint(_xor(a, b));
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, "-3\n1\n"), "0 3\n")

    def test_bit_loop_helper_fast_path_is_inlined_at_positive_callsite(self):
        asm = compile_to_asm(
            """
            int bit_and(int a, int b) {
              int bit_a, bit_b;
              int len = 32, result = 0, power = 1;
              while (len) {
                bit_a = a % 2;
                bit_b = b % 2;
                a = a / 2;
                b = b / 2;
                if (bit_a == 1 && bit_b == 1) {
                  result = result + power;
                }
                power = power * 2;
                len = len - 1;
              }
              return result;
            }

            int bit_xor(int a, int b) {
              int bit_a, bit_b;
              int len = 32, result = 0, power = 1;
              while (len) {
                bit_a = a % 2;
                bit_b = b % 2;
                a = a / 2;
                b = b / 2;
                if (bit_a != bit_b) {
                  result = result + power;
                }
                power = power * 2;
                len = len - 1;
              }
              return result;
            }

            int main() {
              int a = getint();
              int b = getint();
              int c = bit_xor(bit_and(a, 255), b);
              putint(c);
              return 0;
            }
            """
        )

        main_body = asm.split("main:\n", 1)[1]
        self.assertNotIn("\tbl bit_and\n", main_body)
        self.assertNotIn("\tbl bit_xor\n", main_body)
        self.assertIn("\tand ", main_body)
        self.assertIn("\teor ", main_body)

    def test_bit_loop_helper_inline_preserves_negative_fallback_runtime(self):
        source = """
        int bit_and(int a, int b) {
          int bit_a, bit_b;
          int len = 32, result = 0, power = 1;
          while (len) {
            bit_a = a % 2;
            bit_b = b % 2;
            a = a / 2;
            b = b / 2;
            if (bit_a == 1 && bit_b == 1) {
              result = result + power;
            }
            power = power * 2;
            len = len - 1;
          }
          return result;
        }

        int bit_xor(int a, int b) {
          int bit_a, bit_b;
          int len = 32, result = 0, power = 1;
          while (len) {
            bit_a = a % 2;
            bit_b = b % 2;
            a = a / 2;
            b = b / 2;
            if (bit_a != bit_b) {
              result = result + power;
            }
            power = power * 2;
            len = len - 1;
          }
          return result;
        }

        int main() {
          int a = getint();
          int b = getint();
          putint(bit_and(a, b));
          putch(32);
          putint(bit_xor(a, b));
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, "-3\n1\n"), "0 3\n")

    def test_bit_loop_helper_inline_preserves_phi_predecessors(self):
        output = run_full_pipeline_analysis_harness(
            r'''
            #include <iostream>
            #include <string>
            #include <unordered_set>
            #include "frontend/lexer.h"
            #include "frontend/parser.h"
            #include "frontend/sema.h"
            #include "hir/hir_builder.h"
            #include "opt/pass_manager.h"

            int main() {
                std::string src = R"SY(
                int bit_and(int a, int b) {
                  int bit_a, bit_b;
                  int len = 32, result = 0, power = 1;
                  while (len) {
                    bit_a = a % 2;
                    bit_b = b % 2;
                    a = a / 2;
                    b = b / 2;
                    if (bit_a == 1 && bit_b == 1) {
                      result = result + power;
                    }
                    power = power * 2;
                    len = len - 1;
                  }
                  return result;
                }

                int bit_xor(int a, int b) {
                  int bit_a, bit_b;
                  int len = 32, result = 0, power = 1;
                  while (len) {
                    bit_a = a % 2;
                    bit_b = b % 2;
                    a = a / 2;
                    b = b / 2;
                    if (bit_a != bit_b) {
                      result = result + power;
                    }
                    power = power * 2;
                    len = len - 1;
                  }
                  return result;
                }

                int main() {
                  int a = getint();
                  int b = getint();
                  putint(bit_xor(bit_and(a, 255), b));
                  return 0;
                }
                )SY";

                lexer::Lexer lex(src);
                parser::Parser par(lex);
                auto ast = par.parse();
                sema::SemAnalyzer sema;
                sema.analyze(ast);
                hir::Builder builder;
                auto mod = builder.build(ast);

                opt::PassManager pm;
                pm.runO1(mod);

                for (const auto& func : mod.funcs) {
                    std::unordered_set<std::string> labels;
                    for (const auto& block : func.blocks) labels.insert(block.label);

                    for (const auto& block : func.blocks) {
                        for (const auto& instr : block.instrs) {
                            if (func.name == "main" && instr.op == hir::Op::Call &&
                                (instr.funcName == "bit_and" || instr.funcName == "bit_xor")) {
                                return 1;
                            }
                            if (instr.op != hir::Op::Phi) continue;
                            if (instr.args.size() != instr.phi_labels.size()) return 2;
                            for (const auto& label : instr.phi_labels) {
                                if (!labels.count(label)) return 3;
                            }
                        }
                    }
                }

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_non_bit_loop_helper_is_not_rewritten_as_bitwise(self):
        source = """
        int _and(int a, int b) {
          return a + b;
        }

        int main() {
          int a = getint();
          int b = getint();
          putint(_and(a, b));
          putch(10);
          return 0;
        }
        """

        asm = compile_to_asm(source)

        self.assertNotIn("\tand ", asm)
        self.assertEqual(compile_and_run(source, "4\n7\n"), "11\n")

    def test_shift_rem_rotate_helper_gets_fast_path(self):
        asm = compile_to_asm(
            """
            int rotish(int x) {
              return x * 32 + x % 32;
            }

            int main() {
              int x = getint();
              putint(rotish(x));
              return 0;
            }
            """
        )

        self.assertNotIn("\tmul ", asm)
        self.assertIn("\tadd w8,w10,w8,lsl #5\n", asm)

    def test_shift_rem_rotate_helper_preserves_negative_runtime(self):
        source = """
        int rotish(int x) {
          return x * 32 + x % 32;
        }

        int main() {
          putint(rotish(7));
          putch(10);
          putint(rotish(0 - 7));
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, ""), "231\n-231\n")

    def test_state_step_mod_loop_gets_closed_form_fast_path(self):
        asm = compile_to_asm(
            """
            int state;

            int stepper() {
              int n = state % 2048;
              int i = 0;
              while (i < n) {
                state = state + 128;
                state = state % 65535;
                i = i + 1;
              }
              state = state % 65535;
              return state;
            }

            int main() {
              state = getint();
              putint(stepper());
              return 0;
            }
            """
        )

        self.assertIn(".Lstepper_entry.statestepfast:", asm)

    def test_state_step_mod_loop_preserves_negative_runtime(self):
        source = """
        int state;

        int stepper() {
          int n = state % 2048;
          int i = 0;
          while (i < n) {
            state = state + 128;
            state = state % 65535;
            i = i + 1;
          }
          state = state % 65535;
          return state;
        }

        int main() {
          state = 10;
          putint(stepper());
          putch(10);
          state = 0 - 7;
          putint(stepper());
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, ""), "1290\n-7\n")

    def test_state_step_mod_loop_with_extra_side_effect_is_not_rewritten(self):
        asm = compile_to_asm(
            """
            int state;
            int touched;

            int stepper() {
              int n = state % 2048;
              int i = 0;
              while (i < n) {
                state = state + 128;
                state = state % 65535;
                touched = touched + 1;
                i = i + 1;
              }
              state = state % 65535;
              return state + touched;
            }

            int main() {
              state = getint();
              putint(stepper());
              return 0;
            }
            """
        )

        self.assertNotIn(".statestepfast:", asm)

    def test_hot_non_power_of_two_divrem_avoid_sdiv(self):
        asm = compile_to_asm(
            """
            int main() {
              int x = getint();
              putint(x / 97);
              putch(10);
              putint(x % 97);
              putch(10);
              putint(x / 65535);
              putch(10);
              putint(x % 65535);
              putch(10);
              putint(x / 998244353);
              putch(10);
              putint(x % 998244353);
              putch(10);
              putint(x / 19260817);
              putch(10);
              putint(x % 19260817);
              return 0;
            }
            """
        )

        self.assertNotIn("\tsdiv ", asm)
        self.assertIn("\tsmull ", asm)

    def test_general_non_power_of_two_divrem_avoid_sdiv(self):
        asm = compile_to_asm(
            """
            int main() {
              int x = getint();
              putint(x / 3);
              putch(10);
              putint(x % 3);
              putch(10);
              putint(x / 1000);
              putch(10);
              putint(x % 1000);
              return 0;
            }
            """
        )

        self.assertNotIn("\tsdiv ", asm)
        self.assertIn("\tsmull ", asm)

    def test_global_const_divrem_uses_hot_constant_lowering(self):
        asm = compile_to_asm(
            """
            const int MOD = 998244353;
            int main() {
              int x = getint();
              putint(x % MOD);
              return 0;
            }
            """
        )

        self.assertNotIn("\tsdiv ", asm)
        self.assertIn("\tsmull ", asm)

    def test_global_const_propagation_respects_parameter_shadowing(self):
        source = """
        const int MOD = 7;

        int rem(int MOD) {
          return 100 % MOD;
        }

        int main() {
          putint(rem(9));
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, ""), "1\n")

    def test_global_const_array_bound_preserves_scalar_call_arg_after_zero_fill(self):
        source = """
        const int V = 4;

        void sink(int data[], int m) {
          putint(m);
          putch(10);
        }

        int main() {
          int graph[V][V] = {
            {0, 1, 1, 1},
            {1, 0, 1, 0},
            {1, 1, 0, 1},
            {1, 0, 1, 0}
          }, m = 3;
          int color[V], i = 0;
          while (i < V) {
            color[i] = 0;
            i = i + 1;
          }
          sink(color, m);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, ""), "3\n")

    def test_recursive_modmul_helper_call_is_lowered_to_wide_rem(self):
        asm = compile_to_asm(
            """
            const int MOD = 998244353;
            int mulmod(int a, int b) {
              if (b == 0) return 0;
              if (b == 1) return a % MOD;
              int cur = mulmod(a, b / 2);
              cur = (cur + cur) % MOD;
              if (b % 2 == 1) return (cur + a) % MOD;
              return cur;
            }

            int main() {
              int a = getint();
              int b = getint();
              putint(mulmod(a, b));
              return 0;
            }
            """
        )

        self.assertIn(".Lmulmod_entry.modmulfast:", asm)
        self.assertIn("\tsmull ", asm)

    def test_recursive_modmul_helper_preserves_large_product_runtime(self):
        source = """
        const int MOD = 998244353;
        int mulmod(int a, int b) {
          if (b == 0) return 0;
          if (b == 1) return a % MOD;
          int cur = mulmod(a, b / 2);
          cur = (cur + cur) % MOD;
          if (b % 2 == 1) return (cur + a) % MOD;
          return cur;
        }

        int main() {
          putint(mulmod(900000000, 900000000));
          putch(10);
          putint(mulmod(5, 7));
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, ""), "120825025\n35\n")

    def test_recursive_modmul_helper_falls_back_for_negative_multiplier(self):
        source = """
        const int MOD = 998244353;
        int mulmod(int a, int b) {
          if (b == 0) return 0;
          if (b == 1) return a % MOD;
          int cur = mulmod(a, b / 2);
          cur = (cur + cur) % MOD;
          if (b % 2 == 1) return (cur + a) % MOD;
          return cur;
        }

        int main() {
          putint(mulmod(5, -7));
          putch(10);
          putint(mulmod(0 - 5, 7));
          putch(10);
          putint(mulmod(5, 7));
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, ""), "0\n-35\n35\n")

    def test_hot_non_power_of_two_divrem_preserve_signed_semantics(self):
        source = """
        int main() {
          int x = getint();
          putint(x / 97);
          putch(32);
          putint(x % 97);
          putch(10);
          putint(x / 65535);
          putch(32);
          putint(x % 65535);
          putch(10);
          putint(x / 998244353);
          putch(32);
          putint(x % 998244353);
          putch(10);
          putint(x / 19260817);
          putch(32);
          putint(x % 19260817);
          putch(10);
          return 0;
        }
        """

        self.assertEqual(
            compile_and_run(source, "-123456789\n"),
            "-1272750 -39\n-1883 -54384\n0 -123456789\n-6 -7891887\n",
        )
        self.assertEqual(
            compile_and_run(source, "123456789\n"),
            "1272750 39\n1883 54384\n0 123456789\n6 7891887\n",
        )

    def test_general_non_power_of_two_divrem_preserve_signed_semantics(self):
        source = """
        int main() {
          int x = getint();
          putint(x / 3);
          putch(32);
          putint(x % 3);
          putch(10);
          putint(x / 1000);
          putch(32);
          putint(x % 1000);
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, "-12345\n"), "-4115 0\n-12 -345\n")
        self.assertEqual(compile_and_run(source, "12345\n"), "4115 0\n12 345\n")

    def test_constant_condbr_is_simplified_to_unconditional_branch(self):
        asm = compile_to_asm(
            """
            int main() {
              if (1) {
                return 7;
              }
              return 9;
            }
            """
        )

        self.assertNotIn("\tb.eq ", asm)
        self.assertNotIn("\tcmp w8,#0\n", asm)

    def test_dead_constant_for_folded_branch_is_not_materialized(self):
        asm = compile_to_asm(
            """
            int main() {
              if (1) {
                return 7;
              }
              return 9;
            }
            """
        )

        self.assertNotIn("\tmovz w8, #1\n", asm)

    def test_folded_branch_immediate_only_constant_preserves_runtime(self):
        source = """
        int main() {
          int b = 4;
          int c = 1;
          if (c - 1) {
            putint(99);
          } else {
            putint(0 + b);
          }
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, ""), "4\n")

    def test_unreachable_block_after_folded_branch_is_removed(self):
        asm = compile_to_asm(
            """
            int main() {
              if (1) {
                return 7;
              }
              return 9;
            }
            """
        )

        self.assertNotIn(".Lmain_if.end1:\n", asm)
        self.assertNotIn("\tmovz w8, #9\n", asm)

    def test_cfg_analysis_reports_preds_doms_and_mem2reg_candidates(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include <vector>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_i;
                alloca_i.op = hir::Op::Alloca;
                alloca_i.dest = 1;
                alloca_i.imm = 4;
                hir::Instr one;
                one.op = hir::Op::Add;
                one.dest = 2;
                one.imm = 1;
                hir::Instr br;
                br.op = hir::Op::CondBr;
                br.args = {2};
                br.label = "then";
                br.strVal = "end";
                entry.instrs = {alloca_i, one, br};

                hir::BasicBlock then_block;
                then_block.label = "then";
                hir::Instr load_i;
                load_i.op = hir::Op::Load;
                load_i.dest = 3;
                load_i.args = {1};
                load_i.type = common::intTy();
                hir::Instr jump_end;
                jump_end.op = hir::Op::Br;
                jump_end.label = "end";
                then_block.instrs = {load_i, jump_end};

                hir::BasicBlock end_block;
                end_block.label = "end";
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                end_block.instrs = {ret};

                func.blocks = {entry, then_block, end_block};

                auto analysis = opt::analyzeFunctionCFG(func);
                if (analysis.successors.size() != 3) return 1;
                if (analysis.successors[0].size() != 2) return 2;
                if (analysis.predecessors[2].size() != 2) return 3;
                if (!analysis.dominators[1].count(0) || !analysis.dominators[1].count(1)) return 4;
                if (analysis.immediate_dominator[1] != 0) return 5;
                if (analysis.dominance_frontier[1].size() != 1 || analysis.dominance_frontier[1][0] != 2) return 6;
                if (analysis.mem2reg_candidates.size() != 1 || analysis.mem2reg_candidates[0] != 1) return 7;
                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_cfg_analysis_ignores_unreachable_residual_loop_edges(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr br_exit;
                br_exit.op = hir::Op::Br;
                br_exit.label = "exit";
                entry.instrs = {br_exit};

                hir::BasicBlock dead_header;
                dead_header.label = "dead.header";
                hir::Instr one;
                one.op = hir::Op::Add;
                one.dest = 1;
                one.imm = 1;
                hir::Instr cond;
                cond.op = hir::Op::CondBr;
                cond.args = {1};
                cond.label = "dead.body";
                cond.strVal = "exit";
                dead_header.instrs = {one, cond};

                hir::BasicBlock dead_body;
                dead_body.label = "dead.body";
                hir::Instr back;
                back.op = hir::Op::Br;
                back.label = "dead.header";
                dead_body.instrs = {back};

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                exit.instrs = {ret};

                func.blocks = {entry, dead_header, dead_body, exit};

                auto analysis = opt::analyzeFunctionCFG(func);
                if (analysis.successors.size() != 4) return 1;
                if (analysis.successors[1].size() != 0) return 2;
                if (analysis.predecessors[1].size() != 0) return 3;
                if (analysis.predecessors[2].size() != 0) return 4;
                if (analysis.predecessors[3].size() != 1 || analysis.predecessors[3][0] != 0) return 5;
                if (analysis.immediate_dominator[3] != 0) return 6;
                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_loop_scev_preview_reports_canonical_affine_loop(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();
                func.paramTypes = {common::intTy()};
                func.paramRegs = {2};

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr c0;
                c0.op = hir::Op::Add;
                c0.dest = 1;
                c0.imm = 0;
                c0.type = common::intTy();
                hir::Instr c3;
                c3.op = hir::Op::Add;
                c3.dest = 3;
                c3.imm = 3;
                c3.type = common::intTy();
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {c0, c3, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr phi;
                phi.op = hir::Op::Phi;
                phi.dest = 4;
                phi.args = {1, 8};
                phi.phi_labels = {"entry", "body"};
                phi.type = common::intTy();
                hir::Instr c4;
                c4.op = hir::Op::Add;
                c4.dest = 5;
                c4.imm = 4;
                c4.type = common::intTy();
                hir::Instr lt;
                lt.op = hir::Op::ILt;
                lt.dest = 6;
                lt.args = {4, 5};
                lt.type = common::intTy();
                hir::Instr br_header;
                br_header.op = hir::Op::CondBr;
                br_header.args = {6};
                br_header.label = "body";
                br_header.strVal = "exit";
                header.instrs = {phi, c4, lt, br_header};

                hir::BasicBlock body;
                body.label = "body";
                hir::Instr idx;
                idx.op = hir::Op::Add;
                idx.dest = 7;
                idx.args = {2, 4};
                idx.type = common::intTy();
                hir::Instr one;
                one.op = hir::Op::Add;
                one.dest = 9;
                one.imm = 1;
                one.type = common::intTy();
                hir::Instr next;
                next.op = hir::Op::Add;
                next.dest = 8;
                next.args = {4, 9};
                next.type = common::intTy();
                hir::Instr idx_plus_three;
                idx_plus_three.op = hir::Op::Add;
                idx_plus_three.dest = 10;
                idx_plus_three.args = {7, 3};
                idx_plus_three.type = common::intTy();
                hir::Instr br_body;
                br_body.op = hir::Op::Br;
                br_body.label = "header";
                body.instrs = {idx, one, next, idx_plus_three, br_body};

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                exit.instrs = {ret};

                func.blocks = {entry, header, body, exit};

                auto loops = opt::previewLoopSCEVForTesting(func);
                if (loops.size() != 1) return 1;
                const auto& loop = loops[0];
                if (loop.header_idx != 1 || loop.preheader_idx != 0 ||
                    loop.latch_idx != 2 || loop.body_entry_idx != 2 ||
                    loop.exit_idx != 3) return 2;
                if (loop.index_phi_reg != 4 || loop.step_imm != 1) return 3;
                if (loop.has_call || loop.has_unknown_store) return 4;
                if (loop.region_blocks.size() != 1 || loop.region_blocks[0] != 2) return 5;

                bool saw_idx = false;
                bool saw_idx_plus_three = false;
                for (const auto& affine : loop.affine_values) {
                    if (affine.reg == 7 && affine.iv_coeff == 1 &&
                        affine.invariant_terms == 1 && affine.const_offset == 0) {
                        saw_idx = true;
                    }
                    if (affine.reg == 10 && affine.iv_coeff == 1 &&
                        affine.invariant_terms == 1 && affine.const_offset == 3) {
                        saw_idx_plus_three = true;
                    }
                }
                if (!saw_idx || !saw_idx_plus_three) return 6;
                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_loop_scev_preview_ignores_unreachable_and_flags_side_effects(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr c0;
                c0.op = hir::Op::Add;
                c0.dest = 1;
                c0.imm = 0;
                c0.type = common::intTy();
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {c0, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr phi;
                phi.op = hir::Op::Phi;
                phi.dest = 2;
                phi.args = {1, 5};
                phi.phi_labels = {"entry", "body"};
                phi.type = common::intTy();
                hir::Instr c2;
                c2.op = hir::Op::Add;
                c2.dest = 3;
                c2.imm = 2;
                c2.type = common::intTy();
                hir::Instr lt;
                lt.op = hir::Op::ILt;
                lt.dest = 4;
                lt.args = {2, 3};
                lt.type = common::intTy();
                hir::Instr br_header;
                br_header.op = hir::Op::CondBr;
                br_header.args = {4};
                br_header.label = "body";
                br_header.strVal = "exit";
                header.instrs = {phi, c2, lt, br_header};

                hir::BasicBlock body;
                body.label = "body";
                hir::Instr one;
                one.op = hir::Op::Add;
                one.dest = 6;
                one.imm = 1;
                one.type = common::intTy();
                hir::Instr next;
                next.op = hir::Op::Add;
                next.dest = 5;
                next.args = {2, 6};
                next.type = common::intTy();
                hir::Instr call;
                call.op = hir::Op::SysYCall;
                call.funcName = "putint";
                call.args = {2};
                call.argTypes = {common::intTy()};
                hir::Instr store_unknown;
                store_unknown.op = hir::Op::Store;
                store_unknown.args = {99, 6};
                store_unknown.type = common::intTy();
                hir::Instr br_body;
                br_body.op = hir::Op::Br;
                br_body.label = "header";
                body.instrs = {one, next, call, store_unknown, br_body};

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                exit.instrs = {ret};

                hir::BasicBlock dead_header;
                dead_header.label = "dead.header";
                hir::Instr dead_phi;
                dead_phi.op = hir::Op::Phi;
                dead_phi.dest = 20;
                dead_phi.args = {1, 21};
                dead_phi.phi_labels = {"entry", "dead.body"};
                hir::Instr dead_cond;
                dead_cond.op = hir::Op::CondBr;
                dead_cond.args = {1};
                dead_cond.label = "dead.body";
                dead_cond.strVal = "exit";
                dead_header.instrs = {dead_phi, dead_cond};

                hir::BasicBlock dead_body;
                dead_body.label = "dead.body";
                hir::Instr dead_next;
                dead_next.op = hir::Op::Add;
                dead_next.dest = 21;
                dead_next.args = {20, 6};
                hir::Instr dead_back;
                dead_back.op = hir::Op::Br;
                dead_back.label = "dead.header";
                dead_body.instrs = {dead_next, dead_back};

                func.blocks = {entry, header, body, exit, dead_header, dead_body};

                auto loops = opt::previewLoopSCEVForTesting(func);
                if (loops.size() != 1) return 1;
                const auto& loop = loops[0];
                if (loop.header_idx != 1 || loop.latch_idx != 2) return 2;
                if (!loop.has_call) return 3;
                if (!loop.has_unknown_store) return 4;
                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_merge_mem2reg_preview_exposes_phi_node(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_x;
                alloca_x.op = hir::Op::Alloca;
                alloca_x.dest = 1;
                alloca_x.imm = 4;
                hir::Instr cond;
                cond.op = hir::Op::CondBr;
                cond.args = {2};
                cond.label = "then";
                cond.strVal = "else";
                entry.instrs = {alloca_x, cond};

                hir::BasicBlock then_block;
                then_block.label = "then";
                hir::Instr c7;
                c7.op = hir::Op::Add;
                c7.dest = 3;
                c7.imm = 7;
                hir::Instr st7;
                st7.op = hir::Op::Store;
                st7.args = {1, 3};
                st7.type = common::intTy();
                hir::Instr br_then;
                br_then.op = hir::Op::Br;
                br_then.label = "merge";
                then_block.instrs = {c7, st7, br_then};

                hir::BasicBlock else_block;
                else_block.label = "else";
                hir::Instr c9;
                c9.op = hir::Op::Add;
                c9.dest = 4;
                c9.imm = 9;
                hir::Instr st9;
                st9.op = hir::Op::Store;
                st9.args = {1, 4};
                st9.type = common::intTy();
                hir::Instr br_else;
                br_else.op = hir::Op::Br;
                br_else.label = "merge";
                else_block.instrs = {c9, st9, br_else};

                hir::BasicBlock merge_block;
                merge_block.label = "merge";
                hir::Instr load_x;
                load_x.op = hir::Op::Load;
                load_x.dest = 5;
                load_x.args = {1};
                load_x.type = common::intTy();
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {5};
                merge_block.instrs = {load_x, ret};

                func.blocks = {entry, then_block, else_block, merge_block};

                auto promoted = opt::previewMem2RegForTesting(func);
                const auto& merge = promoted.blocks[3];
                if (merge.instrs.empty()) return 1;
                const auto& phi = merge.instrs[0];
                if (phi.op != hir::Op::Phi) return 2;
                if (phi.args.size() != 2) return 3;
                if (phi.phi_labels.size() != 2) return 4;
                if (phi.phi_labels[0] != "then" || phi.phi_labels[1] != "else") return 5;
                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_trivial_merge_phi_is_simplified_in_preview(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_x;
                alloca_x.op = hir::Op::Alloca;
                alloca_x.dest = 1;
                alloca_x.imm = 4;
                hir::Instr cond;
                cond.op = hir::Op::CondBr;
                cond.args = {99};
                cond.label = "then";
                cond.strVal = "else";
                entry.instrs = {alloca_x, cond};

                hir::BasicBlock then_block;
                then_block.label = "then";
                hir::Instr c7a;
                c7a.op = hir::Op::Add;
                c7a.dest = 3;
                c7a.imm = 7;
                hir::Instr st7a;
                st7a.op = hir::Op::Store;
                st7a.args = {1, 3};
                st7a.type = common::intTy();
                hir::Instr br_then;
                br_then.op = hir::Op::Br;
                br_then.label = "merge";
                then_block.instrs = {c7a, st7a, br_then};

                hir::BasicBlock else_block;
                else_block.label = "else";
                hir::Instr c7b;
                c7b.op = hir::Op::Add;
                c7b.dest = 4;
                c7b.imm = 7;
                hir::Instr st7b;
                st7b.op = hir::Op::Store;
                st7b.args = {1, 4};
                st7b.type = common::intTy();
                hir::Instr br_else;
                br_else.op = hir::Op::Br;
                br_else.label = "merge";
                else_block.instrs = {c7b, st7b, br_else};

                hir::BasicBlock merge_block;
                merge_block.label = "merge";
                hir::Instr load_x;
                load_x.op = hir::Op::Load;
                load_x.dest = 5;
                load_x.args = {1};
                load_x.type = common::intTy();
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {5};
                merge_block.instrs = {load_x, ret};

                func.blocks = {entry, then_block, else_block, merge_block};
                auto promoted = opt::previewMem2RegForTesting(func);
                const auto& merge = promoted.blocks[3];
                if (!merge.instrs.empty() && merge.instrs[0].op == hir::Op::Phi) return 1;
                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_trivial_float_merge_phi_is_simplified_in_preview(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_x;
                alloca_x.op = hir::Op::Alloca;
                alloca_x.dest = 1;
                alloca_x.imm = 4;
                hir::Instr cond;
                cond.op = hir::Op::CondBr;
                cond.args = {99};
                cond.label = "then";
                cond.strVal = "else";
                entry.instrs = {alloca_x, cond};

                hir::BasicBlock then_block;
                then_block.label = "then";
                hir::Instr c1;
                c1.op = hir::Op::FAdd;
                c1.dest = 3;
                c1.fImm = 1.5f;
                c1.type = common::floatTy();
                hir::Instr st1;
                st1.op = hir::Op::Store;
                st1.args = {1, 3};
                st1.type = common::floatTy();
                hir::Instr br_then;
                br_then.op = hir::Op::Br;
                br_then.label = "merge";
                then_block.instrs = {c1, st1, br_then};

                hir::BasicBlock else_block;
                else_block.label = "else";
                hir::Instr c2;
                c2.op = hir::Op::FAdd;
                c2.dest = 4;
                c2.fImm = 1.5f;
                c2.type = common::floatTy();
                hir::Instr st2;
                st2.op = hir::Op::Store;
                st2.args = {1, 4};
                st2.type = common::floatTy();
                hir::Instr br_else;
                br_else.op = hir::Op::Br;
                br_else.label = "merge";
                else_block.instrs = {c2, st2, br_else};

                hir::BasicBlock merge_block;
                merge_block.label = "merge";
                hir::Instr load_x;
                load_x.op = hir::Op::Load;
                load_x.dest = 5;
                load_x.args = {1};
                load_x.type = common::floatTy();
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {5};
                merge_block.instrs = {load_x, ret};

                func.blocks = {entry, then_block, else_block, merge_block};
                auto promoted = opt::previewMem2RegForTesting(func);
                const auto& merge = promoted.blocks[3];
                if (!merge.instrs.empty() && merge.instrs[0].op == hir::Op::Phi) return 1;
                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_same_value_merge_phi_is_simplified_in_preview(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_x;
                alloca_x.op = hir::Op::Alloca;
                alloca_x.dest = 1;
                alloca_x.imm = 4;
                hir::Instr c7;
                c7.op = hir::Op::Add;
                c7.dest = 2;
                c7.imm = 7;
                hir::Instr cond;
                cond.op = hir::Op::CondBr;
                cond.args = {99};
                cond.label = "then";
                cond.strVal = "else";
                entry.instrs = {alloca_x, c7, cond};

                hir::BasicBlock then_block;
                then_block.label = "then";
                hir::Instr st7a;
                st7a.op = hir::Op::Store;
                st7a.args = {1, 2};
                st7a.type = common::intTy();
                hir::Instr br_then;
                br_then.op = hir::Op::Br;
                br_then.label = "merge";
                then_block.instrs = {st7a, br_then};

                hir::BasicBlock else_block;
                else_block.label = "else";
                hir::Instr st7b;
                st7b.op = hir::Op::Store;
                st7b.args = {1, 2};
                st7b.type = common::intTy();
                hir::Instr br_else;
                br_else.op = hir::Op::Br;
                br_else.label = "merge";
                else_block.instrs = {st7b, br_else};

                hir::BasicBlock merge_block;
                merge_block.label = "merge";
                hir::Instr load_x;
                load_x.op = hir::Op::Load;
                load_x.dest = 5;
                load_x.args = {1};
                load_x.type = common::intTy();
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {5};
                merge_block.instrs = {load_x, ret};

                func.blocks = {entry, then_block, else_block, merge_block};
                auto promoted = opt::previewMem2RegForTesting(func);
                const auto& merge = promoted.blocks[3];
                if (!merge.instrs.empty() && merge.instrs[0].op == hir::Op::Phi) return 1;
                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_same_nonconstant_value_merge_phi_is_simplified_in_preview(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_x;
                alloca_x.op = hir::Op::Alloca;
                alloca_x.dest = 1;
                alloca_x.imm = 4;
                hir::Instr source;
                source.op = hir::Op::Copy;
                source.dest = 2;
                source.args = {99};
                source.type = common::intTy();
                hir::Instr cond;
                cond.op = hir::Op::CondBr;
                cond.args = {98};
                cond.label = "then";
                cond.strVal = "else";
                entry.instrs = {alloca_x, source, cond};

                hir::BasicBlock then_block;
                then_block.label = "then";
                hir::Instr st_a;
                st_a.op = hir::Op::Store;
                st_a.args = {1, 2};
                st_a.type = common::intTy();
                hir::Instr br_then;
                br_then.op = hir::Op::Br;
                br_then.label = "merge";
                then_block.instrs = {st_a, br_then};

                hir::BasicBlock else_block;
                else_block.label = "else";
                hir::Instr st_b;
                st_b.op = hir::Op::Store;
                st_b.args = {1, 2};
                st_b.type = common::intTy();
                hir::Instr br_else;
                br_else.op = hir::Op::Br;
                br_else.label = "merge";
                else_block.instrs = {st_b, br_else};

                hir::BasicBlock merge_block;
                merge_block.label = "merge";
                hir::Instr load_x;
                load_x.op = hir::Op::Load;
                load_x.dest = 5;
                load_x.args = {1};
                load_x.type = common::intTy();
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {5};
                merge_block.instrs = {load_x, ret};

                func.blocks = {entry, then_block, else_block, merge_block};
                auto promoted = opt::previewMem2RegForTesting(func);
                const auto& merge = promoted.blocks[3];
                if (!merge.instrs.empty() && merge.instrs[0].op == hir::Op::Phi) return 1;
                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_dead_phi_is_removed_from_preview(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_x;
                alloca_x.op = hir::Op::Alloca;
                alloca_x.dest = 1;
                alloca_x.imm = 4;
                hir::Instr cond;
                cond.op = hir::Op::CondBr;
                cond.args = {99};
                cond.label = "then";
                cond.strVal = "else";
                entry.instrs = {alloca_x, cond};

                hir::BasicBlock then_block;
                then_block.label = "then";
                hir::Instr c7;
                c7.op = hir::Op::Add;
                c7.dest = 3;
                c7.imm = 7;
                hir::Instr st7;
                st7.op = hir::Op::Store;
                st7.args = {1, 3};
                st7.type = common::intTy();
                hir::Instr br_then;
                br_then.op = hir::Op::Br;
                br_then.label = "merge";
                then_block.instrs = {c7, st7, br_then};

                hir::BasicBlock else_block;
                else_block.label = "else";
                hir::Instr c9;
                c9.op = hir::Op::Add;
                c9.dest = 4;
                c9.imm = 9;
                hir::Instr st9;
                st9.op = hir::Op::Store;
                st9.args = {1, 4};
                st9.type = common::intTy();
                hir::Instr br_else;
                br_else.op = hir::Op::Br;
                br_else.label = "merge";
                else_block.instrs = {c9, st9, br_else};

                hir::BasicBlock merge_block;
                merge_block.label = "merge";
                hir::Instr dead_load;
                dead_load.op = hir::Op::Load;
                dead_load.dest = 5;
                dead_load.args = {1};
                dead_load.type = common::intTy();
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                merge_block.instrs = {dead_load, ret};

                func.blocks = {entry, then_block, else_block, merge_block};
                auto promoted = opt::previewMem2RegForTesting(func);
                const auto& merge = promoted.blocks[3];
                for (const auto& instr : merge.instrs) {
                    if (instr.op == hir::Op::Phi) return 1;
                }
                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_codegen_phi_lowering_avoids_copy_chain(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"
            #include "lir/codegen.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_x;
                alloca_x.op = hir::Op::Alloca;
                alloca_x.dest = 1;
                alloca_x.imm = 4;
                hir::Instr cond;
                cond.op = hir::Op::CondBr;
                cond.args = {99};
                cond.label = "then";
                cond.strVal = "else";
                entry.instrs = {alloca_x, cond};

                hir::BasicBlock then_block;
                then_block.label = "then";
                hir::Instr c7;
                c7.op = hir::Op::Add;
                c7.dest = 3;
                c7.imm = 7;
                hir::Instr st7;
                st7.op = hir::Op::Store;
                st7.args = {1, 3};
                st7.type = common::intTy();
                hir::Instr br_then;
                br_then.op = hir::Op::Br;
                br_then.label = "merge";
                then_block.instrs = {c7, st7, br_then};

                hir::BasicBlock else_block;
                else_block.label = "else";
                hir::Instr c9;
                c9.op = hir::Op::Add;
                c9.dest = 4;
                c9.imm = 9;
                hir::Instr st9;
                st9.op = hir::Op::Store;
                st9.args = {1, 4};
                st9.type = common::intTy();
                hir::Instr br_else;
                br_else.op = hir::Op::Br;
                br_else.label = "merge";
                else_block.instrs = {c9, st9, br_else};

                hir::BasicBlock merge_block;
                merge_block.label = "merge";
                hir::Instr load_x;
                load_x.op = hir::Op::Load;
                load_x.dest = 5;
                load_x.args = {1};
                load_x.type = common::intTy();
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {5};
                merge_block.instrs = {load_x, ret};

                hir::Module mod;
                mod.funcs = {func};
                mod.funcs[0].blocks = {entry, then_block, else_block, merge_block};

                opt::PassManager pm;
                pm.runO1(mod);
                codegen::CodeGen cg(true);
                std::string asm_text = cg.generate(mod);
                if (asm_text.find("mov w8,w14\nmov w14,w8\n") != std::string::npos) return 1;
                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_run_o1_keeps_phi_until_codegen(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_x;
                alloca_x.op = hir::Op::Alloca;
                alloca_x.dest = 1;
                alloca_x.imm = 4;
                hir::Instr cond;
                cond.op = hir::Op::CondBr;
                cond.args = {99};
                cond.label = "then";
                cond.strVal = "else";
                entry.instrs = {alloca_x, cond};

                hir::BasicBlock then_block;
                then_block.label = "then";
                hir::Instr c7;
                c7.op = hir::Op::Add;
                c7.dest = 3;
                c7.imm = 7;
                hir::Instr st7;
                st7.op = hir::Op::Store;
                st7.args = {1, 3};
                st7.type = common::intTy();
                hir::Instr br_then;
                br_then.op = hir::Op::Br;
                br_then.label = "merge";
                then_block.instrs = {c7, st7, br_then};

                hir::BasicBlock else_block;
                else_block.label = "else";
                hir::Instr c9;
                c9.op = hir::Op::Add;
                c9.dest = 4;
                c9.imm = 9;
                hir::Instr st9;
                st9.op = hir::Op::Store;
                st9.args = {1, 4};
                st9.type = common::intTy();
                hir::Instr br_else;
                br_else.op = hir::Op::Br;
                br_else.label = "merge";
                else_block.instrs = {c9, st9, br_else};

                hir::BasicBlock merge_block;
                merge_block.label = "merge";
                hir::Instr load_x;
                load_x.op = hir::Op::Load;
                load_x.dest = 5;
                load_x.args = {1};
                load_x.type = common::intTy();
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {5};
                merge_block.instrs = {load_x, ret};

                func.blocks = {entry, then_block, else_block, merge_block};
                hir::Module mod;
                mod.funcs.push_back(func);

                opt::PassManager pm;
                pm.runO1(mod);

                const auto& merge = mod.funcs[0].blocks[3];
                if (merge.instrs.empty()) return 1;
                if (merge.instrs[0].op != hir::Op::Phi) return 2;
                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_preview_phi_lowering_emits_copy_in_predecessors(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_x;
                alloca_x.op = hir::Op::Alloca;
                alloca_x.dest = 1;
                alloca_x.imm = 4;
                hir::Instr cond;
                cond.op = hir::Op::CondBr;
                cond.args = {99};
                cond.label = "then";
                cond.strVal = "else";
                entry.instrs = {alloca_x, cond};

                hir::BasicBlock then_block;
                then_block.label = "then";
                hir::Instr c7;
                c7.op = hir::Op::Add;
                c7.dest = 3;
                c7.imm = 7;
                hir::Instr st7;
                st7.op = hir::Op::Store;
                st7.args = {1, 3};
                st7.type = common::intTy();
                hir::Instr br_then;
                br_then.op = hir::Op::Br;
                br_then.label = "merge";
                then_block.instrs = {c7, st7, br_then};

                hir::BasicBlock else_block;
                else_block.label = "else";
                hir::Instr c9;
                c9.op = hir::Op::Add;
                c9.dest = 4;
                c9.imm = 9;
                hir::Instr st9;
                st9.op = hir::Op::Store;
                st9.args = {1, 4};
                st9.type = common::intTy();
                hir::Instr br_else;
                br_else.op = hir::Op::Br;
                br_else.label = "merge";
                else_block.instrs = {c9, st9, br_else};

                hir::BasicBlock merge_block;
                merge_block.label = "merge";
                hir::Instr load_x;
                load_x.op = hir::Op::Load;
                load_x.dest = 5;
                load_x.args = {1};
                load_x.type = common::intTy();
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {5};
                merge_block.instrs = {load_x, ret};

                func.blocks = {entry, then_block, else_block, merge_block};
                auto lowered = opt::previewPhiLoweringForTesting(func);
                if (lowered.blocks[1].instrs.size() < 2) return 1;
                if (lowered.blocks[1].instrs[1].op != hir::Op::Copy) return 2;
                if (lowered.blocks[2].instrs[1].op != hir::Op::Copy) return 3;
                if (!lowered.blocks[3].instrs.empty() && lowered.blocks[3].instrs[0].op == hir::Op::Phi) return 4;
                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_preview_phi_lowering_coalesces_copy_chain(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_x;
                alloca_x.op = hir::Op::Alloca;
                alloca_x.dest = 1;
                alloca_x.imm = 4;
                hir::Instr c7;
                c7.op = hir::Op::Add;
                c7.dest = 2;
                c7.imm = 7;
                hir::Instr cond;
                cond.op = hir::Op::CondBr;
                cond.args = {99};
                cond.label = "then";
                cond.strVal = "else";
                entry.instrs = {alloca_x, c7, cond};

                hir::BasicBlock then_block;
                then_block.label = "then";
                hir::Instr copy_then;
                copy_then.op = hir::Op::Copy;
                copy_then.dest = 3;
                copy_then.args = {2};
                copy_then.type = common::intTy();
                hir::Instr st_then;
                st_then.op = hir::Op::Store;
                st_then.args = {1, 3};
                st_then.type = common::intTy();
                hir::Instr br_then;
                br_then.op = hir::Op::Br;
                br_then.label = "merge";
                then_block.instrs = {copy_then, st_then, br_then};

                hir::BasicBlock else_block;
                else_block.label = "else";
                hir::Instr copy_else;
                copy_else.op = hir::Op::Copy;
                copy_else.dest = 4;
                copy_else.args = {2};
                copy_else.type = common::intTy();
                hir::Instr st_else;
                st_else.op = hir::Op::Store;
                st_else.args = {1, 4};
                st_else.type = common::intTy();
                hir::Instr br_else;
                br_else.op = hir::Op::Br;
                br_else.label = "merge";
                else_block.instrs = {copy_else, st_else, br_else};

                hir::BasicBlock merge_block;
                merge_block.label = "merge";
                hir::Instr load_x;
                load_x.op = hir::Op::Load;
                load_x.dest = 5;
                load_x.args = {1};
                load_x.type = common::intTy();
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {5};
                merge_block.instrs = {load_x, ret};

                func.blocks = {entry, then_block, else_block, merge_block};
                auto lowered = opt::previewPhiLoweringForTesting(func);
                if (lowered.blocks[1].instrs.size() != 2) return 1;
                if (lowered.blocks[1].instrs[0].op != hir::Op::Copy) return 2;
                if (lowered.blocks[1].instrs[0].args.size() != 1 || lowered.blocks[1].instrs[0].args[0] != 2) return 3;
                if (lowered.blocks[1].instrs[1].op != hir::Op::Br) return 4;
                if (lowered.blocks[2].instrs.size() != 2) return 5;
                if (lowered.blocks[2].instrs[0].op != hir::Op::Copy) return 6;
                if (lowered.blocks[2].instrs[0].args.size() != 1 || lowered.blocks[2].instrs[0].args[0] != 2) return 7;
                if (lowered.blocks[2].instrs[1].op != hir::Op::Br) return 8;
                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_single_block_scalar_mem2reg_eliminates_local_load_store(self):
        asm = compile_to_asm(
            """
            int main() {
              int x;
              x = 3;
              int y = x + 1;
              return y;
            }
            """
        )

        self.assertNotIn("\tldr w8, [x9]\n", asm)
        self.assertNotIn("\tstr w8, [x9]\n", asm)

    def test_single_store_dominating_loads_promotes_across_blocks(self):
        asm = compile_to_asm(
            """
            int main() {
              int x;
              x = 3;
              if (1) {
              }
              return x + 1;
            }
            """
        )

        self.assertNotIn("\tldr w8, [x9]\n", asm)
        self.assertNotIn("\tstr w8, [x9]\n", asm)

    def test_cross_block_mem2reg_keeps_dominating_constant_live(self):
        source = """
        int ififElse() {
          int a;
          a = 5;
          int b;
          b = 10;
          if (a == 5)
            if (b == 10)
              a = 25;
            else
              a = a + 15;
          return a;
        }

        int main() {
          putint(ififElse());
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, ""), "25\n")

    def test_merge_point_mem2reg_eliminates_local_x_traffic(self):
        source = """
        int main() {
          int x;
          if (getint())
            x = 7;
          else
            x = 9;
          putint(x);
          putch(10);
          return 0;
        }
        """
        asm = compile_to_asm(source)

        self.assertNotIn("\tldr w8, [x9]\n", asm)
        self.assertNotIn("\tstr w8, [x9]\n", asm)
        self.assertEqual(compile_and_run(source, "0\n"), "9\n")
        self.assertEqual(compile_and_run(source, "3\n"), "7\n")

    def test_merge_value_flows_into_dominated_blocks(self):
        source = """
        int main() {
          int x;
          if (getint())
            x = 7;
          else
            x = 9;
          if (getint())
            putint(x);
          else
            putint(x + 1);
          putch(10);
          return 0;
        }
        """
        asm = compile_to_asm(source)

        self.assertNotIn("\tldr w8, [x9]\n", asm)
        self.assertNotIn("\tstr w8, [x9]\n", asm)
        self.assertEqual(compile_and_run(source, "0\n0\n"), "10\n")
        self.assertEqual(compile_and_run(source, "0\n1\n"), "9\n")
        self.assertEqual(compile_and_run(source, "3\n0\n"), "8\n")
        self.assertEqual(compile_and_run(source, "3\n1\n"), "7\n")

    def test_branch_overrides_entry_value_without_local_x_traffic(self):
        source = """
        int main() {
          int x;
          x = 1;
          if (getint())
            x = 7;
          else
            x = 9;
          putint(x);
          putch(10);
          return 0;
        }
        """
        asm = compile_to_asm(source)

        self.assertNotIn("\tldr w8, [x9]\n", asm)
        self.assertNotIn("\tstr w8, [x9]\n", asm)
        self.assertEqual(compile_and_run(source, "0\n"), "9\n")
        self.assertEqual(compile_and_run(source, "3\n"), "7\n")

    def test_multi_merge_rewrite_keeps_updated_value(self):
        source = """
        int main() {
          int x;
          if (getint())
            x = 1;
          else
            x = 2;
          if (getint())
            x = x + 10;
          putint(x);
          putch(10);
          return 0;
        }
        """
        asm = compile_to_asm(source)

        self.assertNotIn("\tldr w8, [x9]\n", asm)
        self.assertNotIn("\tstr w8, [x9]\n", asm)
        self.assertEqual(compile_and_run(source, "1\n1\n"), "11\n")
        self.assertEqual(compile_and_run(source, "0\n1\n"), "12\n")
        self.assertEqual(compile_and_run(source, "1\n0\n"), "1\n")
        self.assertEqual(compile_and_run(source, "0\n0\n"), "2\n")

    def test_loop_local_if_chain_preserves_later_scalar_updates(self):
        source = """
        int main() {
          int i = 0;
          while (i < 1) {
            int op = getint();
            int a = 6;
            int b = 3;
            int c = 0;
            if (op == 1) c = a + b;
            if (op == 2) c = b - a;
            if (op == 3) c = a * b;
            if (op == 4) c = a / b;
            if (op == 5) c = a % b;
            putint(c);
            putch(10);
            i = i + 1;
          }
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, "1\n"), "9\n")
        self.assertEqual(compile_and_run(source, "2\n"), "-3\n")
        self.assertEqual(compile_and_run(source, "3\n"), "18\n")
        self.assertEqual(compile_and_run(source, "4\n"), "2\n")
        self.assertEqual(compile_and_run(source, "5\n"), "0\n")

    def test_preview_mem2reg_covers_multi_merge_rewrite_shape(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_x;
                alloca_x.op = hir::Op::Alloca;
                alloca_x.dest = 1;
                alloca_x.imm = 4;
                hir::Instr cond0;
                cond0.op = hir::Op::CondBr;
                cond0.args = {99};
                cond0.label = "then0";
                cond0.strVal = "else0";
                entry.instrs = {alloca_x, cond0};

                hir::BasicBlock then0;
                then0.label = "then0";
                hir::Instr c1;
                c1.op = hir::Op::Add;
                c1.dest = 2;
                c1.imm = 1;
                hir::Instr st1;
                st1.op = hir::Op::Store;
                st1.args = {1, 2};
                st1.type = common::intTy();
                hir::Instr br_then0;
                br_then0.op = hir::Op::Br;
                br_then0.label = "merge0";
                then0.instrs = {c1, st1, br_then0};

                hir::BasicBlock else0;
                else0.label = "else0";
                hir::Instr c2;
                c2.op = hir::Op::Add;
                c2.dest = 3;
                c2.imm = 2;
                hir::Instr st2;
                st2.op = hir::Op::Store;
                st2.args = {1, 3};
                st2.type = common::intTy();
                hir::Instr br_else0;
                br_else0.op = hir::Op::Br;
                br_else0.label = "merge0";
                else0.instrs = {c2, st2, br_else0};

                hir::BasicBlock merge0;
                merge0.label = "merge0";
                hir::Instr cond1;
                cond1.op = hir::Op::CondBr;
                cond1.args = {98};
                cond1.label = "then1";
                cond1.strVal = "merge1";
                merge0.instrs = {cond1};

                hir::BasicBlock then1;
                then1.label = "then1";
                hir::Instr load_x;
                load_x.op = hir::Op::Load;
                load_x.dest = 4;
                load_x.args = {1};
                load_x.type = common::intTy();
                hir::Instr c10;
                c10.op = hir::Op::Add;
                c10.dest = 5;
                c10.imm = 10;
                hir::Instr add10;
                add10.op = hir::Op::Add;
                add10.dest = 6;
                add10.args = {4, 5};
                add10.type = common::intTy();
                hir::Instr st10;
                st10.op = hir::Op::Store;
                st10.args = {1, 6};
                st10.type = common::intTy();
                hir::Instr br_then1;
                br_then1.op = hir::Op::Br;
                br_then1.label = "merge1";
                then1.instrs = {load_x, c10, add10, st10, br_then1};

                hir::BasicBlock merge1;
                merge1.label = "merge1";
                hir::Instr load_ret;
                load_ret.op = hir::Op::Load;
                load_ret.dest = 7;
                load_ret.args = {1};
                load_ret.type = common::intTy();
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {7};
                merge1.instrs = {load_ret, ret};

                func.blocks = {entry, then0, else0, merge0, then1, merge1};

                auto promoted = opt::previewMem2RegForTesting(func);
                for (const auto& block : promoted.blocks) {
                    for (const auto& instr : block.instrs) {
                        if (instr.op == hir::Op::Load || instr.op == hir::Op::Store) return 1;
                    }
                }

                bool saw_phi = false;
                for (const auto& instr : promoted.blocks[5].instrs) {
                    if (instr.op == hir::Op::Phi) saw_phi = true;
                }
                if (!saw_phi) return 2;

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_float_merge_point_mem2reg_eliminates_local_x_traffic(self):
        source = """
        int main() {
          float x;
          if (getint())
            x = 1.5;
          else
            x = 2.5;
          putfloat(x);
          putch(10);
          return 0;
        }
        """
        asm = compile_to_asm(source)

        self.assertNotIn("\tstr s8, [x9]\n", asm)
        self.assertNotIn("\tldr s8, [x9]\n", asm)
        self.assertEqual(compile_and_run(source, "0\n"), "0x1.4p+1\n")
        self.assertEqual(compile_and_run(source, "3\n"), "0x1.8p+0\n")

    def test_preview_mem2reg_promotes_simple_loop_header_phi(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_x;
                alloca_x.op = hir::Op::Alloca;
                alloca_x.dest = 1;
                alloca_x.imm = 4;
                hir::Instr c0;
                c0.op = hir::Op::Add;
                c0.dest = 2;
                c0.imm = 0;
                hir::Instr st0;
                st0.op = hir::Op::Store;
                st0.args = {1, 2};
                st0.type = common::intTy();
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {alloca_x, c0, st0, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr load_hdr;
                load_hdr.op = hir::Op::Load;
                load_hdr.dest = 3;
                load_hdr.args = {1};
                load_hdr.type = common::intTy();
                hir::Instr c3;
                c3.op = hir::Op::Add;
                c3.dest = 4;
                c3.imm = 3;
                hir::Instr lt;
                lt.op = hir::Op::ILt;
                lt.dest = 5;
                lt.args = {3, 4};
                lt.type = common::intTy();
                hir::Instr cond;
                cond.op = hir::Op::CondBr;
                cond.args = {5};
                cond.label = "body";
                cond.strVal = "exit";
                header.instrs = {load_hdr, c3, lt, cond};

                hir::BasicBlock body;
                body.label = "body";
                hir::Instr load_body;
                load_body.op = hir::Op::Load;
                load_body.dest = 6;
                load_body.args = {1};
                load_body.type = common::intTy();
                hir::Instr c1;
                c1.op = hir::Op::Add;
                c1.dest = 7;
                c1.imm = 1;
                hir::Instr add1;
                add1.op = hir::Op::Add;
                add1.dest = 8;
                add1.args = {6, 7};
                add1.type = common::intTy();
                hir::Instr st1;
                st1.op = hir::Op::Store;
                st1.args = {1, 8};
                st1.type = common::intTy();
                hir::Instr br_body;
                br_body.op = hir::Op::Br;
                br_body.label = "header";
                body.instrs = {load_body, c1, add1, st1, br_body};

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr load_exit;
                load_exit.op = hir::Op::Load;
                load_exit.dest = 9;
                load_exit.args = {1};
                load_exit.type = common::intTy();
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {9};
                exit.instrs = {load_exit, ret};

                func.blocks = {entry, header, body, exit};

                auto promoted = opt::previewMem2RegForTesting(func);

                bool saw_phi = false;
                for (const auto& instr : promoted.blocks[1].instrs) {
                    if (instr.op == hir::Op::Phi) saw_phi = true;
                    if (instr.op == hir::Op::Load || instr.op == hir::Op::Store) return 1;
                }
                if (!saw_phi) return 2;
                for (const auto& block : promoted.blocks) {
                    for (const auto& instr : block.instrs) {
                        if (instr.op == hir::Op::Load || instr.op == hir::Op::Store) return 3;
                    }
                }

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_run_o1_promotes_simple_loop_header_phi(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_x;
                alloca_x.op = hir::Op::Alloca;
                alloca_x.dest = 1;
                alloca_x.imm = 4;
                hir::Instr c0;
                c0.op = hir::Op::Add;
                c0.dest = 2;
                c0.imm = 0;
                hir::Instr st0;
                st0.op = hir::Op::Store;
                st0.args = {1, 2};
                st0.type = common::intTy();
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {alloca_x, c0, st0, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr load_hdr;
                load_hdr.op = hir::Op::Load;
                load_hdr.dest = 3;
                load_hdr.args = {1};
                load_hdr.type = common::intTy();
                hir::Instr c3;
                c3.op = hir::Op::Add;
                c3.dest = 4;
                c3.imm = 3;
                hir::Instr lt;
                lt.op = hir::Op::ILt;
                lt.dest = 5;
                lt.args = {3, 4};
                lt.type = common::intTy();
                hir::Instr cond;
                cond.op = hir::Op::CondBr;
                cond.args = {5};
                cond.label = "body";
                cond.strVal = "exit";
                header.instrs = {load_hdr, c3, lt, cond};

                hir::BasicBlock body;
                body.label = "body";
                hir::Instr load_body;
                load_body.op = hir::Op::Load;
                load_body.dest = 6;
                load_body.args = {1};
                load_body.type = common::intTy();
                hir::Instr c1;
                c1.op = hir::Op::Add;
                c1.dest = 7;
                c1.imm = 1;
                hir::Instr add1;
                add1.op = hir::Op::Add;
                add1.dest = 8;
                add1.args = {6, 7};
                add1.type = common::intTy();
                hir::Instr st1;
                st1.op = hir::Op::Store;
                st1.args = {1, 8};
                st1.type = common::intTy();
                hir::Instr br_body;
                br_body.op = hir::Op::Br;
                br_body.label = "header";
                body.instrs = {load_body, c1, add1, st1, br_body};

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr load_exit;
                load_exit.op = hir::Op::Load;
                load_exit.dest = 9;
                load_exit.args = {1};
                load_exit.type = common::intTy();
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {9};
                exit.instrs = {load_exit, ret};

                func.blocks = {entry, header, body, exit};

                hir::Module mod;
                mod.funcs.push_back(func);

                opt::PassManager pm;
                pm.runO1(mod);

                const auto& promoted = mod.funcs[0];
                const auto& promoted_header = promoted.blocks[1];
                if (promoted_header.instrs.empty() || promoted_header.instrs[0].op != hir::Op::Phi) return 1;
                for (const auto& block : promoted.blocks) {
                    for (const auto& instr : block.instrs) {
                        if (instr.op == hir::Op::Load || instr.op == hir::Op::Store) return 2;
                    }
                }

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_preview_mem2reg_promotes_loop_with_intermediate_body_block(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_x;
                alloca_x.op = hir::Op::Alloca;
                alloca_x.dest = 1;
                alloca_x.imm = 4;
                hir::Instr c0;
                c0.op = hir::Op::Add;
                c0.dest = 2;
                c0.imm = 0;
                hir::Instr st0;
                st0.op = hir::Op::Store;
                st0.args = {1, 2};
                st0.type = common::intTy();
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {alloca_x, c0, st0, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr load_hdr;
                load_hdr.op = hir::Op::Load;
                load_hdr.dest = 3;
                load_hdr.args = {1};
                load_hdr.type = common::intTy();
                hir::Instr c3;
                c3.op = hir::Op::Add;
                c3.dest = 4;
                c3.imm = 3;
                hir::Instr lt;
                lt.op = hir::Op::ILt;
                lt.dest = 5;
                lt.args = {3, 4};
                lt.type = common::intTy();
                hir::Instr cond;
                cond.op = hir::Op::CondBr;
                cond.args = {5};
                cond.label = "body_read";
                cond.strVal = "exit";
                header.instrs = {load_hdr, c3, lt, cond};

                hir::BasicBlock body_read;
                body_read.label = "body_read";
                hir::Instr load_mid;
                load_mid.op = hir::Op::Load;
                load_mid.dest = 6;
                load_mid.args = {1};
                load_mid.type = common::intTy();
                hir::Instr copy_mid;
                copy_mid.op = hir::Op::Copy;
                copy_mid.dest = 7;
                copy_mid.args = {6};
                copy_mid.type = common::intTy();
                hir::Instr br_mid;
                br_mid.op = hir::Op::Br;
                br_mid.label = "latch";
                body_read.instrs = {load_mid, copy_mid, br_mid};

                hir::BasicBlock latch;
                latch.label = "latch";
                hir::Instr c1;
                c1.op = hir::Op::Add;
                c1.dest = 8;
                c1.imm = 1;
                hir::Instr add1;
                add1.op = hir::Op::Add;
                add1.dest = 9;
                add1.args = {7, 8};
                add1.type = common::intTy();
                hir::Instr st1;
                st1.op = hir::Op::Store;
                st1.args = {1, 9};
                st1.type = common::intTy();
                hir::Instr br_latch;
                br_latch.op = hir::Op::Br;
                br_latch.label = "header";
                latch.instrs = {c1, add1, st1, br_latch};

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr load_exit;
                load_exit.op = hir::Op::Load;
                load_exit.dest = 10;
                load_exit.args = {1};
                load_exit.type = common::intTy();
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {10};
                exit.instrs = {load_exit, ret};

                func.blocks = {entry, header, body_read, latch, exit};

                auto promoted = opt::previewMem2RegForTesting(func);

                bool saw_phi = false;
                for (const auto& instr : promoted.blocks[1].instrs) {
                    if (instr.op == hir::Op::Phi) saw_phi = true;
                }
                if (!saw_phi) return 1;
                for (const auto& block : promoted.blocks) {
                    for (const auto& instr : block.instrs) {
                        if (instr.op == hir::Op::Load || instr.op == hir::Op::Store) return 2;
                    }
                }

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_run_o1_promotes_loop_with_intermediate_body_block(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_x;
                alloca_x.op = hir::Op::Alloca;
                alloca_x.dest = 1;
                alloca_x.imm = 4;
                hir::Instr c0;
                c0.op = hir::Op::Add;
                c0.dest = 2;
                c0.imm = 0;
                hir::Instr st0;
                st0.op = hir::Op::Store;
                st0.args = {1, 2};
                st0.type = common::intTy();
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {alloca_x, c0, st0, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr load_hdr;
                load_hdr.op = hir::Op::Load;
                load_hdr.dest = 3;
                load_hdr.args = {1};
                load_hdr.type = common::intTy();
                hir::Instr c3;
                c3.op = hir::Op::Add;
                c3.dest = 4;
                c3.imm = 3;
                hir::Instr lt;
                lt.op = hir::Op::ILt;
                lt.dest = 5;
                lt.args = {3, 4};
                lt.type = common::intTy();
                hir::Instr cond;
                cond.op = hir::Op::CondBr;
                cond.args = {5};
                cond.label = "body_read";
                cond.strVal = "exit";
                header.instrs = {load_hdr, c3, lt, cond};

                hir::BasicBlock body_read;
                body_read.label = "body_read";
                hir::Instr load_mid;
                load_mid.op = hir::Op::Load;
                load_mid.dest = 6;
                load_mid.args = {1};
                load_mid.type = common::intTy();
                hir::Instr copy_mid;
                copy_mid.op = hir::Op::Copy;
                copy_mid.dest = 7;
                copy_mid.args = {6};
                copy_mid.type = common::intTy();
                hir::Instr br_mid;
                br_mid.op = hir::Op::Br;
                br_mid.label = "latch";
                body_read.instrs = {load_mid, copy_mid, br_mid};

                hir::BasicBlock latch;
                latch.label = "latch";
                hir::Instr c1;
                c1.op = hir::Op::Add;
                c1.dest = 8;
                c1.imm = 1;
                hir::Instr add1;
                add1.op = hir::Op::Add;
                add1.dest = 9;
                add1.args = {7, 8};
                add1.type = common::intTy();
                hir::Instr st1;
                st1.op = hir::Op::Store;
                st1.args = {1, 9};
                st1.type = common::intTy();
                hir::Instr br_latch;
                br_latch.op = hir::Op::Br;
                br_latch.label = "header";
                latch.instrs = {c1, add1, st1, br_latch};

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr load_exit;
                load_exit.op = hir::Op::Load;
                load_exit.dest = 10;
                load_exit.args = {1};
                load_exit.type = common::intTy();
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {10};
                exit.instrs = {load_exit, ret};

                func.blocks = {entry, header, body_read, latch, exit};

                hir::Module mod;
                mod.funcs.push_back(func);

                opt::PassManager pm;
                pm.runO1(mod);

                const auto& promoted = mod.funcs[0];
                const auto& promoted_header = promoted.blocks[1];
                if (promoted_header.instrs.empty() || promoted_header.instrs[0].op != hir::Op::Phi) return 1;
                for (const auto& block : promoted.blocks) {
                    for (const auto& instr : block.instrs) {
                        if (instr.op == hir::Op::Load || instr.op == hir::Op::Store) return 2;
                    }
                }

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_preview_mem2reg_promotes_loop_with_body_exit_branch(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_x;
                alloca_x.op = hir::Op::Alloca;
                alloca_x.dest = 1;
                alloca_x.imm = 4;
                hir::Instr c0;
                c0.op = hir::Op::Add;
                c0.dest = 2;
                c0.imm = 0;
                hir::Instr st0;
                st0.op = hir::Op::Store;
                st0.args = {1, 2};
                st0.type = common::intTy();
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {alloca_x, c0, st0, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr load_hdr;
                load_hdr.op = hir::Op::Load;
                load_hdr.dest = 3;
                load_hdr.args = {1};
                load_hdr.type = common::intTy();
                hir::Instr c3;
                c3.op = hir::Op::Add;
                c3.dest = 4;
                c3.imm = 3;
                hir::Instr lt;
                lt.op = hir::Op::ILt;
                lt.dest = 5;
                lt.args = {3, 4};
                lt.type = common::intTy();
                hir::Instr cond;
                cond.op = hir::Op::CondBr;
                cond.args = {5};
                cond.label = "body";
                cond.strVal = "exit";
                header.instrs = {load_hdr, c3, lt, cond};

                hir::BasicBlock body;
                body.label = "body";
                hir::Instr load_body;
                load_body.op = hir::Op::Load;
                load_body.dest = 6;
                load_body.args = {1};
                load_body.type = common::intTy();
                hir::Instr cond_body;
                cond_body.op = hir::Op::CondBr;
                cond_body.args = {6};
                cond_body.label = "latch";
                cond_body.strVal = "exit";
                body.instrs = {load_body, cond_body};

                hir::BasicBlock latch;
                latch.label = "latch";
                hir::Instr c1;
                c1.op = hir::Op::Add;
                c1.dest = 7;
                c1.imm = 1;
                hir::Instr add1;
                add1.op = hir::Op::Add;
                add1.dest = 8;
                add1.args = {6, 7};
                add1.type = common::intTy();
                hir::Instr st1;
                st1.op = hir::Op::Store;
                st1.args = {1, 8};
                st1.type = common::intTy();
                hir::Instr br_latch;
                br_latch.op = hir::Op::Br;
                br_latch.label = "header";
                latch.instrs = {c1, add1, st1, br_latch};

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr load_exit;
                load_exit.op = hir::Op::Load;
                load_exit.dest = 9;
                load_exit.args = {1};
                load_exit.type = common::intTy();
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {9};
                exit.instrs = {load_exit, ret};

                func.blocks = {entry, header, body, latch, exit};

                auto promoted = opt::previewMem2RegForTesting(func);

                bool saw_phi = false;
                for (const auto& instr : promoted.blocks[1].instrs) {
                    if (instr.op == hir::Op::Phi) saw_phi = true;
                }
                if (!saw_phi) return 1;
                for (const auto& block : promoted.blocks) {
                    for (const auto& instr : block.instrs) {
                        if (instr.op == hir::Op::Load || instr.op == hir::Op::Store) return 2;
                    }
                }

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_run_o1_promotes_loop_with_body_exit_branch(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_x;
                alloca_x.op = hir::Op::Alloca;
                alloca_x.dest = 1;
                alloca_x.imm = 4;
                hir::Instr c0;
                c0.op = hir::Op::Add;
                c0.dest = 2;
                c0.imm = 0;
                hir::Instr st0;
                st0.op = hir::Op::Store;
                st0.args = {1, 2};
                st0.type = common::intTy();
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {alloca_x, c0, st0, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr load_hdr;
                load_hdr.op = hir::Op::Load;
                load_hdr.dest = 3;
                load_hdr.args = {1};
                load_hdr.type = common::intTy();
                hir::Instr c3;
                c3.op = hir::Op::Add;
                c3.dest = 4;
                c3.imm = 3;
                hir::Instr lt;
                lt.op = hir::Op::ILt;
                lt.dest = 5;
                lt.args = {3, 4};
                lt.type = common::intTy();
                hir::Instr cond;
                cond.op = hir::Op::CondBr;
                cond.args = {5};
                cond.label = "body";
                cond.strVal = "exit";
                header.instrs = {load_hdr, c3, lt, cond};

                hir::BasicBlock body;
                body.label = "body";
                hir::Instr load_body;
                load_body.op = hir::Op::Load;
                load_body.dest = 6;
                load_body.args = {1};
                load_body.type = common::intTy();
                hir::Instr cond_body;
                cond_body.op = hir::Op::CondBr;
                cond_body.args = {6};
                cond_body.label = "latch";
                cond_body.strVal = "exit";
                body.instrs = {load_body, cond_body};

                hir::BasicBlock latch;
                latch.label = "latch";
                hir::Instr c1;
                c1.op = hir::Op::Add;
                c1.dest = 7;
                c1.imm = 1;
                hir::Instr add1;
                add1.op = hir::Op::Add;
                add1.dest = 8;
                add1.args = {6, 7};
                add1.type = common::intTy();
                hir::Instr st1;
                st1.op = hir::Op::Store;
                st1.args = {1, 8};
                st1.type = common::intTy();
                hir::Instr br_latch;
                br_latch.op = hir::Op::Br;
                br_latch.label = "header";
                latch.instrs = {c1, add1, st1, br_latch};

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr load_exit;
                load_exit.op = hir::Op::Load;
                load_exit.dest = 9;
                load_exit.args = {1};
                load_exit.type = common::intTy();
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {9};
                exit.instrs = {load_exit, ret};

                func.blocks = {entry, header, body, latch, exit};

                hir::Module mod;
                mod.funcs.push_back(func);

                opt::PassManager pm;
                pm.runO1(mod);

                const auto& promoted = mod.funcs[0];
                const auto& promoted_header = promoted.blocks[1];
                if (promoted_header.instrs.empty() || promoted_header.instrs[0].op != hir::Op::Phi) return 1;
                for (const auto& block : promoted.blocks) {
                    for (const auto& instr : block.instrs) {
                        if (instr.op == hir::Op::Load || instr.op == hir::Op::Store) return 2;
                    }
                }

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_preview_mem2reg_promotes_path_sensitive_loop_update(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_x;
                alloca_x.op = hir::Op::Alloca;
                alloca_x.dest = 1;
                alloca_x.imm = 4;
                hir::Instr c0;
                c0.op = hir::Op::Add;
                c0.dest = 2;
                c0.imm = 0;
                hir::Instr st0;
                st0.op = hir::Op::Store;
                st0.args = {1, 2};
                st0.type = common::intTy();
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {alloca_x, c0, st0, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr load_hdr;
                load_hdr.op = hir::Op::Load;
                load_hdr.dest = 3;
                load_hdr.args = {1};
                load_hdr.type = common::intTy();
                hir::Instr c8;
                c8.op = hir::Op::Add;
                c8.dest = 4;
                c8.imm = 8;
                hir::Instr lt;
                lt.op = hir::Op::ILt;
                lt.dest = 5;
                lt.args = {3, 4};
                lt.type = common::intTy();
                hir::Instr cond_loop;
                cond_loop.op = hir::Op::CondBr;
                cond_loop.args = {5};
                cond_loop.label = "split";
                cond_loop.strVal = "exit";
                header.instrs = {load_hdr, c8, lt, cond_loop};

                hir::BasicBlock split;
                split.label = "split";
                hir::Instr load_split;
                load_split.op = hir::Op::Load;
                load_split.dest = 6;
                load_split.args = {1};
                load_split.type = common::intTy();
                hir::Instr c2;
                c2.op = hir::Op::Add;
                c2.dest = 7;
                c2.imm = 2;
                hir::Instr lt_inner;
                lt_inner.op = hir::Op::ILt;
                lt_inner.dest = 8;
                lt_inner.args = {6, 7};
                lt_inner.type = common::intTy();
                hir::Instr cond_inner;
                cond_inner.op = hir::Op::CondBr;
                cond_inner.args = {8};
                cond_inner.label = "then";
                cond_inner.strVal = "else";
                split.instrs = {load_split, c2, lt_inner, cond_inner};

                hir::BasicBlock then_block;
                then_block.label = "then";
                hir::Instr load_then;
                load_then.op = hir::Op::Load;
                load_then.dest = 9;
                load_then.args = {1};
                load_then.type = common::intTy();
                hir::Instr c4;
                c4.op = hir::Op::Add;
                c4.dest = 10;
                c4.imm = 4;
                hir::Instr add4;
                add4.op = hir::Op::Add;
                add4.dest = 11;
                add4.args = {9, 10};
                add4.type = common::intTy();
                hir::Instr st_then;
                st_then.op = hir::Op::Store;
                st_then.args = {1, 11};
                st_then.type = common::intTy();
                hir::Instr br_then;
                br_then.op = hir::Op::Br;
                br_then.label = "latch";
                then_block.instrs = {load_then, c4, add4, st_then, br_then};

                hir::BasicBlock else_block;
                else_block.label = "else";
                hir::Instr br_else;
                br_else.op = hir::Op::Br;
                br_else.label = "latch";
                else_block.instrs = {br_else};

                hir::BasicBlock latch;
                latch.label = "latch";
                hir::Instr load_latch;
                load_latch.op = hir::Op::Load;
                load_latch.dest = 12;
                load_latch.args = {1};
                load_latch.type = common::intTy();
                hir::Instr c1;
                c1.op = hir::Op::Add;
                c1.dest = 13;
                c1.imm = 1;
                hir::Instr add1;
                add1.op = hir::Op::Add;
                add1.dest = 14;
                add1.args = {12, 13};
                add1.type = common::intTy();
                hir::Instr st_latch;
                st_latch.op = hir::Op::Store;
                st_latch.args = {1, 14};
                st_latch.type = common::intTy();
                hir::Instr br_latch;
                br_latch.op = hir::Op::Br;
                br_latch.label = "header";
                latch.instrs = {load_latch, c1, add1, st_latch, br_latch};

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr load_exit;
                load_exit.op = hir::Op::Load;
                load_exit.dest = 15;
                load_exit.args = {1};
                load_exit.type = common::intTy();
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {15};
                exit.instrs = {load_exit, ret};

                func.blocks = {entry, header, split, then_block, else_block, latch, exit};

                auto promoted = opt::previewMem2RegForTesting(func);

                bool saw_header_phi = false;
                bool saw_latch_phi = false;
                for (const auto& instr : promoted.blocks[1].instrs) {
                    if (instr.op == hir::Op::Phi) saw_header_phi = true;
                }
                for (const auto& instr : promoted.blocks[5].instrs) {
                    if (instr.op == hir::Op::Phi) saw_latch_phi = true;
                }
                if (!saw_header_phi) return 1;
                if (!saw_latch_phi) return 2;
                for (const auto& block : promoted.blocks) {
                    for (const auto& instr : block.instrs) {
                        if (instr.op == hir::Op::Load || instr.op == hir::Op::Store) return 3;
                    }
                }

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_run_o1_promotes_path_sensitive_loop_update(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_x;
                alloca_x.op = hir::Op::Alloca;
                alloca_x.dest = 1;
                alloca_x.imm = 4;
                hir::Instr c0;
                c0.op = hir::Op::Add;
                c0.dest = 2;
                c0.imm = 0;
                hir::Instr st0;
                st0.op = hir::Op::Store;
                st0.args = {1, 2};
                st0.type = common::intTy();
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {alloca_x, c0, st0, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr load_hdr;
                load_hdr.op = hir::Op::Load;
                load_hdr.dest = 3;
                load_hdr.args = {1};
                load_hdr.type = common::intTy();
                hir::Instr c8;
                c8.op = hir::Op::Add;
                c8.dest = 4;
                c8.imm = 8;
                hir::Instr lt;
                lt.op = hir::Op::ILt;
                lt.dest = 5;
                lt.args = {3, 4};
                lt.type = common::intTy();
                hir::Instr cond_loop;
                cond_loop.op = hir::Op::CondBr;
                cond_loop.args = {5};
                cond_loop.label = "split";
                cond_loop.strVal = "exit";
                header.instrs = {load_hdr, c8, lt, cond_loop};

                hir::BasicBlock split;
                split.label = "split";
                hir::Instr load_split;
                load_split.op = hir::Op::Load;
                load_split.dest = 6;
                load_split.args = {1};
                load_split.type = common::intTy();
                hir::Instr c2;
                c2.op = hir::Op::Add;
                c2.dest = 7;
                c2.imm = 2;
                hir::Instr lt_inner;
                lt_inner.op = hir::Op::ILt;
                lt_inner.dest = 8;
                lt_inner.args = {6, 7};
                lt_inner.type = common::intTy();
                hir::Instr cond_inner;
                cond_inner.op = hir::Op::CondBr;
                cond_inner.args = {8};
                cond_inner.label = "then";
                cond_inner.strVal = "else";
                split.instrs = {load_split, c2, lt_inner, cond_inner};

                hir::BasicBlock then_block;
                then_block.label = "then";
                hir::Instr load_then;
                load_then.op = hir::Op::Load;
                load_then.dest = 9;
                load_then.args = {1};
                load_then.type = common::intTy();
                hir::Instr c4;
                c4.op = hir::Op::Add;
                c4.dest = 10;
                c4.imm = 4;
                hir::Instr add4;
                add4.op = hir::Op::Add;
                add4.dest = 11;
                add4.args = {9, 10};
                add4.type = common::intTy();
                hir::Instr st_then;
                st_then.op = hir::Op::Store;
                st_then.args = {1, 11};
                st_then.type = common::intTy();
                hir::Instr br_then;
                br_then.op = hir::Op::Br;
                br_then.label = "latch";
                then_block.instrs = {load_then, c4, add4, st_then, br_then};

                hir::BasicBlock else_block;
                else_block.label = "else";
                hir::Instr br_else;
                br_else.op = hir::Op::Br;
                br_else.label = "latch";
                else_block.instrs = {br_else};

                hir::BasicBlock latch;
                latch.label = "latch";
                hir::Instr load_latch;
                load_latch.op = hir::Op::Load;
                load_latch.dest = 12;
                load_latch.args = {1};
                load_latch.type = common::intTy();
                hir::Instr c1;
                c1.op = hir::Op::Add;
                c1.dest = 13;
                c1.imm = 1;
                hir::Instr add1;
                add1.op = hir::Op::Add;
                add1.dest = 14;
                add1.args = {12, 13};
                add1.type = common::intTy();
                hir::Instr st_latch;
                st_latch.op = hir::Op::Store;
                st_latch.args = {1, 14};
                st_latch.type = common::intTy();
                hir::Instr br_latch;
                br_latch.op = hir::Op::Br;
                br_latch.label = "header";
                latch.instrs = {load_latch, c1, add1, st_latch, br_latch};

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr load_exit;
                load_exit.op = hir::Op::Load;
                load_exit.dest = 15;
                load_exit.args = {1};
                load_exit.type = common::intTy();
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {15};
                exit.instrs = {load_exit, ret};

                func.blocks = {entry, header, split, then_block, else_block, latch, exit};

                hir::Module mod;
                mod.funcs.push_back(func);

                opt::PassManager pm;
                pm.runO1(mod);

                const auto& promoted = mod.funcs[0];
                const hir::BasicBlock* header_block = nullptr;
                const hir::BasicBlock* latch_block = nullptr;
                for (const auto& block : promoted.blocks) {
                    if (block.label == "header") header_block = &block;
                    if (block.label == "latch") latch_block = &block;
                }
                if (!header_block || !latch_block) return 99;
                bool saw_header_phi = false;
                bool saw_latch_phi = false;
                for (const auto& instr : header_block->instrs) {
                    if (instr.op == hir::Op::Phi) saw_header_phi = true;
                }
                for (const auto& instr : latch_block->instrs) {
                    if (instr.op == hir::Op::Phi) saw_latch_phi = true;
                }
                if (!saw_header_phi) return 1;
                if (!saw_latch_phi) return 2;
                for (const auto& block : promoted.blocks) {
                    for (const auto& instr : block.instrs) {
                        if (instr.op == hir::Op::Load || instr.op == hir::Op::Store) return 3;
                    }
                }

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_path_sensitive_loop_update_preserves_runtime_semantics(self):
        source = """
        int main() {
          int x;
          x = 0;
          while (x < 8) {
            if (x < 2)
              x = x + 4;
            x = x + 1;
          }
          putint(x);
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, ""), "8\n")

    def test_preview_mem2reg_promotes_multi_exit_loop(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_x;
                alloca_x.op = hir::Op::Alloca;
                alloca_x.dest = 1;
                alloca_x.imm = 4;
                hir::Instr c0;
                c0.op = hir::Op::Add;
                c0.dest = 2;
                c0.imm = 0;
                hir::Instr st0;
                st0.op = hir::Op::Store;
                st0.args = {1, 2};
                st0.type = common::intTy();
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {alloca_x, c0, st0, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr load_hdr;
                load_hdr.op = hir::Op::Load;
                load_hdr.dest = 3;
                load_hdr.args = {1};
                load_hdr.type = common::intTy();
                hir::Instr c5;
                c5.op = hir::Op::Add;
                c5.dest = 4;
                c5.imm = 5;
                hir::Instr lt;
                lt.op = hir::Op::ILt;
                lt.dest = 5;
                lt.args = {3, 4};
                lt.type = common::intTy();
                hir::Instr cond_loop;
                cond_loop.op = hir::Op::CondBr;
                cond_loop.args = {5};
                cond_loop.label = "body";
                cond_loop.strVal = "exit_a";
                header.instrs = {load_hdr, c5, lt, cond_loop};

                hir::BasicBlock body;
                body.label = "body";
                hir::Instr load_body;
                load_body.op = hir::Op::Load;
                load_body.dest = 6;
                load_body.args = {1};
                load_body.type = common::intTy();
                hir::Instr c2;
                c2.op = hir::Op::Add;
                c2.dest = 7;
                c2.imm = 2;
                hir::Instr lt_inner;
                lt_inner.op = hir::Op::ILt;
                lt_inner.dest = 8;
                lt_inner.args = {6, 7};
                lt_inner.type = common::intTy();
                hir::Instr cond_inner;
                cond_inner.op = hir::Op::CondBr;
                cond_inner.args = {8};
                cond_inner.label = "exit_b";
                cond_inner.strVal = "latch";
                body.instrs = {load_body, c2, lt_inner, cond_inner};

                hir::BasicBlock latch;
                latch.label = "latch";
                hir::Instr c1;
                c1.op = hir::Op::Add;
                c1.dest = 9;
                c1.imm = 1;
                hir::Instr add1;
                add1.op = hir::Op::Add;
                add1.dest = 10;
                add1.args = {6, 9};
                add1.type = common::intTy();
                hir::Instr st1;
                st1.op = hir::Op::Store;
                st1.args = {1, 10};
                st1.type = common::intTy();
                hir::Instr br_latch;
                br_latch.op = hir::Op::Br;
                br_latch.label = "header";
                latch.instrs = {c1, add1, st1, br_latch};

                hir::BasicBlock exit_a;
                exit_a.label = "exit_a";
                hir::Instr load_exit_a;
                load_exit_a.op = hir::Op::Load;
                load_exit_a.dest = 11;
                load_exit_a.args = {1};
                load_exit_a.type = common::intTy();
                hir::Instr ret_a;
                ret_a.op = hir::Op::Ret;
                ret_a.args = {11};
                exit_a.instrs = {load_exit_a, ret_a};

                hir::BasicBlock exit_b;
                exit_b.label = "exit_b";
                hir::Instr load_exit_b;
                load_exit_b.op = hir::Op::Load;
                load_exit_b.dest = 12;
                load_exit_b.args = {1};
                load_exit_b.type = common::intTy();
                hir::Instr ret_b;
                ret_b.op = hir::Op::Ret;
                ret_b.args = {12};
                exit_b.instrs = {load_exit_b, ret_b};

                func.blocks = {entry, header, body, latch, exit_a, exit_b};

                auto promoted = opt::previewMem2RegForTesting(func);

                bool saw_header_phi = false;
                for (const auto& instr : promoted.blocks[1].instrs) {
                    if (instr.op == hir::Op::Phi) saw_header_phi = true;
                }
                if (!saw_header_phi) return 1;
                for (const auto& block : promoted.blocks) {
                    for (const auto& instr : block.instrs) {
                        if (instr.op == hir::Op::Load || instr.op == hir::Op::Store) return 2;
                    }
                }

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_run_o1_promotes_multi_exit_loop(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_x;
                alloca_x.op = hir::Op::Alloca;
                alloca_x.dest = 1;
                alloca_x.imm = 4;
                hir::Instr c0;
                c0.op = hir::Op::Add;
                c0.dest = 2;
                c0.imm = 0;
                hir::Instr st0;
                st0.op = hir::Op::Store;
                st0.args = {1, 2};
                st0.type = common::intTy();
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {alloca_x, c0, st0, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr load_hdr;
                load_hdr.op = hir::Op::Load;
                load_hdr.dest = 3;
                load_hdr.args = {1};
                load_hdr.type = common::intTy();
                hir::Instr c5;
                c5.op = hir::Op::Add;
                c5.dest = 4;
                c5.imm = 5;
                hir::Instr lt;
                lt.op = hir::Op::ILt;
                lt.dest = 5;
                lt.args = {3, 4};
                lt.type = common::intTy();
                hir::Instr cond_loop;
                cond_loop.op = hir::Op::CondBr;
                cond_loop.args = {5};
                cond_loop.label = "body";
                cond_loop.strVal = "exit_a";
                header.instrs = {load_hdr, c5, lt, cond_loop};

                hir::BasicBlock body;
                body.label = "body";
                hir::Instr load_body;
                load_body.op = hir::Op::Load;
                load_body.dest = 6;
                load_body.args = {1};
                load_body.type = common::intTy();
                hir::Instr c2;
                c2.op = hir::Op::Add;
                c2.dest = 7;
                c2.imm = 2;
                hir::Instr lt_inner;
                lt_inner.op = hir::Op::ILt;
                lt_inner.dest = 8;
                lt_inner.args = {6, 7};
                lt_inner.type = common::intTy();
                hir::Instr cond_inner;
                cond_inner.op = hir::Op::CondBr;
                cond_inner.args = {8};
                cond_inner.label = "exit_b";
                cond_inner.strVal = "latch";
                body.instrs = {load_body, c2, lt_inner, cond_inner};

                hir::BasicBlock latch;
                latch.label = "latch";
                hir::Instr c1;
                c1.op = hir::Op::Add;
                c1.dest = 9;
                c1.imm = 1;
                hir::Instr add1;
                add1.op = hir::Op::Add;
                add1.dest = 10;
                add1.args = {6, 9};
                add1.type = common::intTy();
                hir::Instr st1;
                st1.op = hir::Op::Store;
                st1.args = {1, 10};
                st1.type = common::intTy();
                hir::Instr br_latch;
                br_latch.op = hir::Op::Br;
                br_latch.label = "header";
                latch.instrs = {c1, add1, st1, br_latch};

                hir::BasicBlock exit_a;
                exit_a.label = "exit_a";
                hir::Instr load_exit_a;
                load_exit_a.op = hir::Op::Load;
                load_exit_a.dest = 11;
                load_exit_a.args = {1};
                load_exit_a.type = common::intTy();
                hir::Instr ret_a;
                ret_a.op = hir::Op::Ret;
                ret_a.args = {11};
                exit_a.instrs = {load_exit_a, ret_a};

                hir::BasicBlock exit_b;
                exit_b.label = "exit_b";
                hir::Instr load_exit_b;
                load_exit_b.op = hir::Op::Load;
                load_exit_b.dest = 12;
                load_exit_b.args = {1};
                load_exit_b.type = common::intTy();
                hir::Instr ret_b;
                ret_b.op = hir::Op::Ret;
                ret_b.args = {12};
                exit_b.instrs = {load_exit_b, ret_b};

                func.blocks = {entry, header, body, latch, exit_a, exit_b};

                hir::Module mod;
                mod.funcs.push_back(func);

                opt::PassManager pm;
                pm.runO1(mod);

                const auto& promoted = mod.funcs[0];
                bool saw_header_phi = false;
                for (const auto& instr : promoted.blocks[1].instrs) {
                    if (instr.op == hir::Op::Phi) saw_header_phi = true;
                }
                if (!saw_header_phi) return 1;
                for (const auto& block : promoted.blocks) {
                    for (const auto& instr : block.instrs) {
                        if (instr.op == hir::Op::Load || instr.op == hir::Op::Store) return 2;
                    }
                }

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_multi_exit_loop_preserves_runtime_semantics(self):
        source = """
        int main() {
          int x;
          x = 0;
          while (x < 5) {
            if (x < 2) {
              putint(x);
              putch(10);
              return 0;
            }
            x = x + 1;
          }
          putint(x);
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, ""), "0\n")

    def test_preview_mem2reg_promotes_multi_exit_path_sensitive_loop(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_x;
                alloca_x.op = hir::Op::Alloca;
                alloca_x.dest = 1;
                alloca_x.imm = 4;
                hir::Instr c0;
                c0.op = hir::Op::Add;
                c0.dest = 2;
                c0.imm = 0;
                hir::Instr st0;
                st0.op = hir::Op::Store;
                st0.args = {1, 2};
                st0.type = common::intTy();
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {alloca_x, c0, st0, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr load_hdr;
                load_hdr.op = hir::Op::Load;
                load_hdr.dest = 3;
                load_hdr.args = {1};
                load_hdr.type = common::intTy();
                hir::Instr c8;
                c8.op = hir::Op::Add;
                c8.dest = 4;
                c8.imm = 8;
                hir::Instr lt;
                lt.op = hir::Op::ILt;
                lt.dest = 5;
                lt.args = {3, 4};
                lt.type = common::intTy();
                hir::Instr cond_loop;
                cond_loop.op = hir::Op::CondBr;
                cond_loop.args = {5};
                cond_loop.label = "split";
                cond_loop.strVal = "exit_a";
                header.instrs = {load_hdr, c8, lt, cond_loop};

                hir::BasicBlock split;
                split.label = "split";
                hir::Instr load_split;
                load_split.op = hir::Op::Load;
                load_split.dest = 6;
                load_split.args = {1};
                load_split.type = common::intTy();
                hir::Instr c2;
                c2.op = hir::Op::Add;
                c2.dest = 7;
                c2.imm = 2;
                hir::Instr lt_inner;
                lt_inner.op = hir::Op::ILt;
                lt_inner.dest = 8;
                lt_inner.args = {6, 7};
                lt_inner.type = common::intTy();
                hir::Instr cond_inner;
                cond_inner.op = hir::Op::CondBr;
                cond_inner.args = {8};
                cond_inner.label = "then";
                cond_inner.strVal = "else";
                split.instrs = {load_split, c2, lt_inner, cond_inner};

                hir::BasicBlock then_block;
                then_block.label = "then";
                hir::Instr load_then;
                load_then.op = hir::Op::Load;
                load_then.dest = 9;
                load_then.args = {1};
                load_then.type = common::intTy();
                hir::Instr c4;
                c4.op = hir::Op::Add;
                c4.dest = 10;
                c4.imm = 4;
                hir::Instr add4;
                add4.op = hir::Op::Add;
                add4.dest = 11;
                add4.args = {9, 10};
                add4.type = common::intTy();
                hir::Instr st_then;
                st_then.op = hir::Op::Store;
                st_then.args = {1, 11};
                st_then.type = common::intTy();
                hir::Instr br_then;
                br_then.op = hir::Op::Br;
                br_then.label = "join";
                then_block.instrs = {load_then, c4, add4, st_then, br_then};

                hir::BasicBlock else_block;
                else_block.label = "else";
                hir::Instr br_else;
                br_else.op = hir::Op::Br;
                br_else.label = "join";
                else_block.instrs = {br_else};

                hir::BasicBlock join;
                join.label = "join";
                hir::Instr load_join;
                load_join.op = hir::Op::Load;
                load_join.dest = 12;
                load_join.args = {1};
                load_join.type = common::intTy();
                hir::Instr c5_join;
                c5_join.op = hir::Op::Add;
                c5_join.dest = 13;
                c5_join.imm = 5;
                hir::Instr ge_join;
                ge_join.op = hir::Op::IGe;
                ge_join.dest = 14;
                ge_join.args = {12, 13};
                ge_join.type = common::intTy();
                hir::Instr cond_join;
                cond_join.op = hir::Op::CondBr;
                cond_join.args = {14};
                cond_join.label = "exit_b";
                cond_join.strVal = "latch";
                join.instrs = {load_join, c5_join, ge_join, cond_join};

                hir::BasicBlock latch;
                latch.label = "latch";
                hir::Instr load_latch;
                load_latch.op = hir::Op::Load;
                load_latch.dest = 15;
                load_latch.args = {1};
                load_latch.type = common::intTy();
                hir::Instr c1;
                c1.op = hir::Op::Add;
                c1.dest = 16;
                c1.imm = 1;
                hir::Instr add1;
                add1.op = hir::Op::Add;
                add1.dest = 17;
                add1.args = {15, 16};
                add1.type = common::intTy();
                hir::Instr st_latch;
                st_latch.op = hir::Op::Store;
                st_latch.args = {1, 17};
                st_latch.type = common::intTy();
                hir::Instr br_latch;
                br_latch.op = hir::Op::Br;
                br_latch.label = "header";
                latch.instrs = {load_latch, c1, add1, st_latch, br_latch};

                hir::BasicBlock exit_a;
                exit_a.label = "exit_a";
                hir::Instr load_exit_a;
                load_exit_a.op = hir::Op::Load;
                load_exit_a.dest = 18;
                load_exit_a.args = {1};
                load_exit_a.type = common::intTy();
                hir::Instr ret_a;
                ret_a.op = hir::Op::Ret;
                ret_a.args = {18};
                exit_a.instrs = {load_exit_a, ret_a};

                hir::BasicBlock exit_b;
                exit_b.label = "exit_b";
                hir::Instr load_exit_b;
                load_exit_b.op = hir::Op::Load;
                load_exit_b.dest = 19;
                load_exit_b.args = {1};
                load_exit_b.type = common::intTy();
                hir::Instr ret_b;
                ret_b.op = hir::Op::Ret;
                ret_b.args = {19};
                exit_b.instrs = {load_exit_b, ret_b};

                func.blocks = {entry, header, split, then_block, else_block, join, latch, exit_a, exit_b};

                auto promoted = opt::previewMem2RegForTesting(func);

                bool saw_header_phi = false;
                bool saw_join_phi = false;
                for (const auto& instr : promoted.blocks[1].instrs) {
                    if (instr.op == hir::Op::Phi) saw_header_phi = true;
                }
                for (const auto& instr : promoted.blocks[5].instrs) {
                    if (instr.op == hir::Op::Phi) saw_join_phi = true;
                }
                if (!saw_header_phi) return 1;
                if (!saw_join_phi) return 2;
                for (const auto& block : promoted.blocks) {
                    for (const auto& instr : block.instrs) {
                        if (instr.op == hir::Op::Load || instr.op == hir::Op::Store) return 3;
                    }
                }

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_run_o1_promotes_multi_exit_path_sensitive_loop(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_x;
                alloca_x.op = hir::Op::Alloca;
                alloca_x.dest = 1;
                alloca_x.imm = 4;
                hir::Instr c0;
                c0.op = hir::Op::Add;
                c0.dest = 2;
                c0.imm = 0;
                hir::Instr st0;
                st0.op = hir::Op::Store;
                st0.args = {1, 2};
                st0.type = common::intTy();
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {alloca_x, c0, st0, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr load_hdr;
                load_hdr.op = hir::Op::Load;
                load_hdr.dest = 3;
                load_hdr.args = {1};
                load_hdr.type = common::intTy();
                hir::Instr c8;
                c8.op = hir::Op::Add;
                c8.dest = 4;
                c8.imm = 8;
                hir::Instr lt;
                lt.op = hir::Op::ILt;
                lt.dest = 5;
                lt.args = {3, 4};
                lt.type = common::intTy();
                hir::Instr cond_loop;
                cond_loop.op = hir::Op::CondBr;
                cond_loop.args = {5};
                cond_loop.label = "split";
                cond_loop.strVal = "exit_a";
                header.instrs = {load_hdr, c8, lt, cond_loop};

                hir::BasicBlock split;
                split.label = "split";
                hir::Instr load_split;
                load_split.op = hir::Op::Load;
                load_split.dest = 6;
                load_split.args = {1};
                load_split.type = common::intTy();
                hir::Instr c2;
                c2.op = hir::Op::Add;
                c2.dest = 7;
                c2.imm = 2;
                hir::Instr lt_inner;
                lt_inner.op = hir::Op::ILt;
                lt_inner.dest = 8;
                lt_inner.args = {6, 7};
                lt_inner.type = common::intTy();
                hir::Instr cond_inner;
                cond_inner.op = hir::Op::CondBr;
                cond_inner.args = {8};
                cond_inner.label = "then";
                cond_inner.strVal = "else";
                split.instrs = {load_split, c2, lt_inner, cond_inner};

                hir::BasicBlock then_block;
                then_block.label = "then";
                hir::Instr load_then;
                load_then.op = hir::Op::Load;
                load_then.dest = 9;
                load_then.args = {1};
                load_then.type = common::intTy();
                hir::Instr c4;
                c4.op = hir::Op::Add;
                c4.dest = 10;
                c4.imm = 4;
                hir::Instr add4;
                add4.op = hir::Op::Add;
                add4.dest = 11;
                add4.args = {9, 10};
                add4.type = common::intTy();
                hir::Instr st_then;
                st_then.op = hir::Op::Store;
                st_then.args = {1, 11};
                st_then.type = common::intTy();
                hir::Instr br_then;
                br_then.op = hir::Op::Br;
                br_then.label = "join";
                then_block.instrs = {load_then, c4, add4, st_then, br_then};

                hir::BasicBlock else_block;
                else_block.label = "else";
                hir::Instr br_else;
                br_else.op = hir::Op::Br;
                br_else.label = "join";
                else_block.instrs = {br_else};

                hir::BasicBlock join;
                join.label = "join";
                hir::Instr load_join;
                load_join.op = hir::Op::Load;
                load_join.dest = 12;
                load_join.args = {1};
                load_join.type = common::intTy();
                hir::Instr c5_join;
                c5_join.op = hir::Op::Add;
                c5_join.dest = 13;
                c5_join.imm = 5;
                hir::Instr ge_join;
                ge_join.op = hir::Op::IGe;
                ge_join.dest = 14;
                ge_join.args = {12, 13};
                ge_join.type = common::intTy();
                hir::Instr cond_join;
                cond_join.op = hir::Op::CondBr;
                cond_join.args = {14};
                cond_join.label = "exit_b";
                cond_join.strVal = "latch";
                join.instrs = {load_join, c5_join, ge_join, cond_join};

                hir::BasicBlock latch;
                latch.label = "latch";
                hir::Instr load_latch;
                load_latch.op = hir::Op::Load;
                load_latch.dest = 15;
                load_latch.args = {1};
                load_latch.type = common::intTy();
                hir::Instr c1;
                c1.op = hir::Op::Add;
                c1.dest = 16;
                c1.imm = 1;
                hir::Instr add1;
                add1.op = hir::Op::Add;
                add1.dest = 17;
                add1.args = {15, 16};
                add1.type = common::intTy();
                hir::Instr st_latch;
                st_latch.op = hir::Op::Store;
                st_latch.args = {1, 17};
                st_latch.type = common::intTy();
                hir::Instr br_latch;
                br_latch.op = hir::Op::Br;
                br_latch.label = "header";
                latch.instrs = {load_latch, c1, add1, st_latch, br_latch};

                hir::BasicBlock exit_a;
                exit_a.label = "exit_a";
                hir::Instr load_exit_a;
                load_exit_a.op = hir::Op::Load;
                load_exit_a.dest = 18;
                load_exit_a.args = {1};
                load_exit_a.type = common::intTy();
                hir::Instr ret_a;
                ret_a.op = hir::Op::Ret;
                ret_a.args = {18};
                exit_a.instrs = {load_exit_a, ret_a};

                hir::BasicBlock exit_b;
                exit_b.label = "exit_b";
                hir::Instr load_exit_b;
                load_exit_b.op = hir::Op::Load;
                load_exit_b.dest = 19;
                load_exit_b.args = {1};
                load_exit_b.type = common::intTy();
                hir::Instr ret_b;
                ret_b.op = hir::Op::Ret;
                ret_b.args = {19};
                exit_b.instrs = {load_exit_b, ret_b};

                func.blocks = {entry, header, split, then_block, else_block, join, latch, exit_a, exit_b};

                hir::Module mod;
                mod.funcs.push_back(func);

                opt::PassManager pm;
                pm.runO1(mod);

                const auto& promoted = mod.funcs[0];
                const hir::BasicBlock* header_block = nullptr;
                const hir::BasicBlock* join_block = nullptr;
                for (const auto& block : promoted.blocks) {
                    if (block.label == "header") header_block = &block;
                    if (block.label == "join") join_block = &block;
                }
                if (!header_block || !join_block) return 99;
                bool saw_header_phi = false;
                bool saw_join_phi = false;
                for (const auto& instr : header_block->instrs) {
                    if (instr.op == hir::Op::Phi) saw_header_phi = true;
                }
                for (const auto& instr : join_block->instrs) {
                    if (instr.op == hir::Op::Phi) saw_join_phi = true;
                }
                if (!saw_header_phi) return 1;
                if (!saw_join_phi) return 2;
                for (const auto& block : promoted.blocks) {
                    for (const auto& instr : block.instrs) {
                        if (instr.op == hir::Op::Load || instr.op == hir::Op::Store) return 3;
                    }
                }

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_multi_exit_path_sensitive_loop_preserves_runtime_semantics(self):
        source = """
        int main() {
          int x;
          x = 0;
          while (x < 8) {
            if (x < 2)
              x = x + 4;
            if (x >= 5) {
              putint(x);
              putch(10);
              return 0;
            }
            x = x + 1;
          }
          putint(x);
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, ""), "5\n")

    def test_preview_mem2reg_promotes_multi_latch_loop(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_x;
                alloca_x.op = hir::Op::Alloca;
                alloca_x.dest = 1;
                alloca_x.imm = 4;
                hir::Instr c0;
                c0.op = hir::Op::Add;
                c0.dest = 2;
                c0.imm = 0;
                hir::Instr st0;
                st0.op = hir::Op::Store;
                st0.args = {1, 2};
                st0.type = common::intTy();
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {alloca_x, c0, st0, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr load_hdr;
                load_hdr.op = hir::Op::Load;
                load_hdr.dest = 3;
                load_hdr.args = {1};
                load_hdr.type = common::intTy();
                hir::Instr c5;
                c5.op = hir::Op::Add;
                c5.dest = 4;
                c5.imm = 5;
                hir::Instr lt;
                lt.op = hir::Op::ILt;
                lt.dest = 5;
                lt.args = {3, 4};
                lt.type = common::intTy();
                hir::Instr cond_loop;
                cond_loop.op = hir::Op::CondBr;
                cond_loop.args = {5};
                cond_loop.label = "split";
                cond_loop.strVal = "exit";
                header.instrs = {load_hdr, c5, lt, cond_loop};

                hir::BasicBlock split;
                split.label = "split";
                hir::Instr load_split;
                load_split.op = hir::Op::Load;
                load_split.dest = 6;
                load_split.args = {1};
                load_split.type = common::intTy();
                hir::Instr c2;
                c2.op = hir::Op::Add;
                c2.dest = 7;
                c2.imm = 2;
                hir::Instr lt_inner;
                lt_inner.op = hir::Op::ILt;
                lt_inner.dest = 8;
                lt_inner.args = {6, 7};
                lt_inner.type = common::intTy();
                hir::Instr cond_inner;
                cond_inner.op = hir::Op::CondBr;
                cond_inner.args = {8};
                cond_inner.label = "latch_a";
                cond_inner.strVal = "latch_b";
                split.instrs = {load_split, c2, lt_inner, cond_inner};

                hir::BasicBlock latch_a;
                latch_a.label = "latch_a";
                hir::Instr load_a;
                load_a.op = hir::Op::Load;
                load_a.dest = 9;
                load_a.args = {1};
                load_a.type = common::intTy();
                hir::Instr c2a;
                c2a.op = hir::Op::Add;
                c2a.dest = 10;
                c2a.imm = 2;
                hir::Instr add2;
                add2.op = hir::Op::Add;
                add2.dest = 11;
                add2.args = {9, 10};
                add2.type = common::intTy();
                hir::Instr st_a;
                st_a.op = hir::Op::Store;
                st_a.args = {1, 11};
                st_a.type = common::intTy();
                hir::Instr br_a;
                br_a.op = hir::Op::Br;
                br_a.label = "header";
                latch_a.instrs = {load_a, c2a, add2, st_a, br_a};

                hir::BasicBlock latch_b;
                latch_b.label = "latch_b";
                hir::Instr load_b;
                load_b.op = hir::Op::Load;
                load_b.dest = 12;
                load_b.args = {1};
                load_b.type = common::intTy();
                hir::Instr c3b;
                c3b.op = hir::Op::Add;
                c3b.dest = 13;
                c3b.imm = 3;
                hir::Instr add3;
                add3.op = hir::Op::Add;
                add3.dest = 14;
                add3.args = {12, 13};
                add3.type = common::intTy();
                hir::Instr st_b;
                st_b.op = hir::Op::Store;
                st_b.args = {1, 14};
                st_b.type = common::intTy();
                hir::Instr br_b;
                br_b.op = hir::Op::Br;
                br_b.label = "header";
                latch_b.instrs = {load_b, c3b, add3, st_b, br_b};

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr load_exit;
                load_exit.op = hir::Op::Load;
                load_exit.dest = 15;
                load_exit.args = {1};
                load_exit.type = common::intTy();
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {15};
                exit.instrs = {load_exit, ret};

                func.blocks = {entry, header, split, latch_a, latch_b, exit};

                auto promoted = opt::previewMem2RegForTesting(func);

                bool saw_header_phi = false;
                for (const auto& instr : promoted.blocks[1].instrs) {
                    if (instr.op == hir::Op::Phi) saw_header_phi = true;
                }
                if (!saw_header_phi) return 1;
                for (const auto& block : promoted.blocks) {
                    for (const auto& instr : block.instrs) {
                        if (instr.op == hir::Op::Load || instr.op == hir::Op::Store) return 2;
                    }
                }

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_run_o1_promotes_multi_latch_loop(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_x;
                alloca_x.op = hir::Op::Alloca;
                alloca_x.dest = 1;
                alloca_x.imm = 4;
                hir::Instr c0;
                c0.op = hir::Op::Add;
                c0.dest = 2;
                c0.imm = 0;
                hir::Instr st0;
                st0.op = hir::Op::Store;
                st0.args = {1, 2};
                st0.type = common::intTy();
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {alloca_x, c0, st0, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr load_hdr;
                load_hdr.op = hir::Op::Load;
                load_hdr.dest = 3;
                load_hdr.args = {1};
                load_hdr.type = common::intTy();
                hir::Instr c5;
                c5.op = hir::Op::Add;
                c5.dest = 4;
                c5.imm = 5;
                hir::Instr lt;
                lt.op = hir::Op::ILt;
                lt.dest = 5;
                lt.args = {3, 4};
                lt.type = common::intTy();
                hir::Instr cond_loop;
                cond_loop.op = hir::Op::CondBr;
                cond_loop.args = {5};
                cond_loop.label = "split";
                cond_loop.strVal = "exit";
                header.instrs = {load_hdr, c5, lt, cond_loop};

                hir::BasicBlock split;
                split.label = "split";
                hir::Instr load_split;
                load_split.op = hir::Op::Load;
                load_split.dest = 6;
                load_split.args = {1};
                load_split.type = common::intTy();
                hir::Instr c2;
                c2.op = hir::Op::Add;
                c2.dest = 7;
                c2.imm = 2;
                hir::Instr lt_inner;
                lt_inner.op = hir::Op::ILt;
                lt_inner.dest = 8;
                lt_inner.args = {6, 7};
                lt_inner.type = common::intTy();
                hir::Instr cond_inner;
                cond_inner.op = hir::Op::CondBr;
                cond_inner.args = {8};
                cond_inner.label = "latch_a";
                cond_inner.strVal = "latch_b";
                split.instrs = {load_split, c2, lt_inner, cond_inner};

                hir::BasicBlock latch_a;
                latch_a.label = "latch_a";
                hir::Instr load_a;
                load_a.op = hir::Op::Load;
                load_a.dest = 9;
                load_a.args = {1};
                load_a.type = common::intTy();
                hir::Instr c2a;
                c2a.op = hir::Op::Add;
                c2a.dest = 10;
                c2a.imm = 2;
                hir::Instr add2;
                add2.op = hir::Op::Add;
                add2.dest = 11;
                add2.args = {9, 10};
                add2.type = common::intTy();
                hir::Instr st_a;
                st_a.op = hir::Op::Store;
                st_a.args = {1, 11};
                st_a.type = common::intTy();
                hir::Instr br_a;
                br_a.op = hir::Op::Br;
                br_a.label = "header";
                latch_a.instrs = {load_a, c2a, add2, st_a, br_a};

                hir::BasicBlock latch_b;
                latch_b.label = "latch_b";
                hir::Instr load_b;
                load_b.op = hir::Op::Load;
                load_b.dest = 12;
                load_b.args = {1};
                load_b.type = common::intTy();
                hir::Instr c3b;
                c3b.op = hir::Op::Add;
                c3b.dest = 13;
                c3b.imm = 3;
                hir::Instr add3;
                add3.op = hir::Op::Add;
                add3.dest = 14;
                add3.args = {12, 13};
                add3.type = common::intTy();
                hir::Instr st_b;
                st_b.op = hir::Op::Store;
                st_b.args = {1, 14};
                st_b.type = common::intTy();
                hir::Instr br_b;
                br_b.op = hir::Op::Br;
                br_b.label = "header";
                latch_b.instrs = {load_b, c3b, add3, st_b, br_b};

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr load_exit;
                load_exit.op = hir::Op::Load;
                load_exit.dest = 15;
                load_exit.args = {1};
                load_exit.type = common::intTy();
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {15};
                exit.instrs = {load_exit, ret};

                func.blocks = {entry, header, split, latch_a, latch_b, exit};

                hir::Module mod;
                mod.funcs.push_back(func);

                opt::PassManager pm;
                pm.runO1(mod);

                const auto& promoted = mod.funcs[0];
                bool saw_header_phi = false;
                for (const auto& instr : promoted.blocks[1].instrs) {
                    if (instr.op == hir::Op::Phi) saw_header_phi = true;
                }
                if (!saw_header_phi) return 1;
                for (const auto& block : promoted.blocks) {
                    for (const auto& instr : block.instrs) {
                        if (instr.op == hir::Op::Load || instr.op == hir::Op::Store) return 2;
                    }
                }

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_multi_latch_loop_preserves_runtime_semantics(self):
        output = run_analysis_harness(
            f'''
            #include <cstdlib>
            #include <fstream>
            #include <iostream>
            #include <string>
            #include "opt/pass_manager.h"
            #include "lir/codegen.h"

            int main() {{
                hir::Function func;
                func.name = "main";
                func.retType = common::intTy();

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_x;
                alloca_x.op = hir::Op::Alloca;
                alloca_x.dest = 1;
                alloca_x.imm = 4;
                hir::Instr c0;
                c0.op = hir::Op::Add;
                c0.dest = 2;
                c0.imm = 0;
                hir::Instr st0;
                st0.op = hir::Op::Store;
                st0.args = {{1, 2}};
                st0.type = common::intTy();
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {{alloca_x, c0, st0, br_entry}};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr load_hdr;
                load_hdr.op = hir::Op::Load;
                load_hdr.dest = 3;
                load_hdr.args = {{1}};
                load_hdr.type = common::intTy();
                hir::Instr c5;
                c5.op = hir::Op::Add;
                c5.dest = 4;
                c5.imm = 5;
                hir::Instr lt;
                lt.op = hir::Op::ILt;
                lt.dest = 5;
                lt.args = {{3, 4}};
                lt.type = common::intTy();
                hir::Instr cond_loop;
                cond_loop.op = hir::Op::CondBr;
                cond_loop.args = {{5}};
                cond_loop.label = "split";
                cond_loop.strVal = "exit";
                header.instrs = {{load_hdr, c5, lt, cond_loop}};

                hir::BasicBlock split;
                split.label = "split";
                hir::Instr load_split;
                load_split.op = hir::Op::Load;
                load_split.dest = 6;
                load_split.args = {{1}};
                load_split.type = common::intTy();
                hir::Instr c2;
                c2.op = hir::Op::Add;
                c2.dest = 7;
                c2.imm = 2;
                hir::Instr lt_inner;
                lt_inner.op = hir::Op::ILt;
                lt_inner.dest = 8;
                lt_inner.args = {{6, 7}};
                lt_inner.type = common::intTy();
                hir::Instr cond_inner;
                cond_inner.op = hir::Op::CondBr;
                cond_inner.args = {{8}};
                cond_inner.label = "latch_a";
                cond_inner.strVal = "latch_b";
                split.instrs = {{load_split, c2, lt_inner, cond_inner}};

                hir::BasicBlock latch_a;
                latch_a.label = "latch_a";
                hir::Instr load_a;
                load_a.op = hir::Op::Load;
                load_a.dest = 9;
                load_a.args = {{1}};
                load_a.type = common::intTy();
                hir::Instr c2a;
                c2a.op = hir::Op::Add;
                c2a.dest = 10;
                c2a.imm = 2;
                hir::Instr add2;
                add2.op = hir::Op::Add;
                add2.dest = 11;
                add2.args = {{9, 10}};
                add2.type = common::intTy();
                hir::Instr st_a;
                st_a.op = hir::Op::Store;
                st_a.args = {{1, 11}};
                st_a.type = common::intTy();
                hir::Instr br_a;
                br_a.op = hir::Op::Br;
                br_a.label = "header";
                latch_a.instrs = {{load_a, c2a, add2, st_a, br_a}};

                hir::BasicBlock latch_b;
                latch_b.label = "latch_b";
                hir::Instr load_b;
                load_b.op = hir::Op::Load;
                load_b.dest = 12;
                load_b.args = {{1}};
                load_b.type = common::intTy();
                hir::Instr c3b;
                c3b.op = hir::Op::Add;
                c3b.dest = 13;
                c3b.imm = 3;
                hir::Instr add3;
                add3.op = hir::Op::Add;
                add3.dest = 14;
                add3.args = {{12, 13}};
                add3.type = common::intTy();
                hir::Instr st_b;
                st_b.op = hir::Op::Store;
                st_b.args = {{1, 14}};
                st_b.type = common::intTy();
                hir::Instr br_b;
                br_b.op = hir::Op::Br;
                br_b.label = "header";
                latch_b.instrs = {{load_b, c3b, add3, st_b, br_b}};

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr load_exit;
                load_exit.op = hir::Op::Load;
                load_exit.dest = 15;
                load_exit.args = {{1}};
                load_exit.type = common::intTy();
                hir::Instr call_putint;
                call_putint.op = hir::Op::SysYCall;
                call_putint.funcName = "putint";
                call_putint.args = {{15}};
                call_putint.argTypes = {{common::intTy()}};
                hir::Instr c10;
                c10.op = hir::Op::Add;
                c10.dest = 16;
                c10.imm = 10;
                hir::Instr call_putch;
                call_putch.op = hir::Op::SysYCall;
                call_putch.funcName = "putch";
                call_putch.args = {{16}};
                call_putch.argTypes = {{common::intTy()}};
                hir::Instr cret;
                cret.op = hir::Op::Add;
                cret.dest = 17;
                cret.imm = 0;
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {{17}};
                exit.instrs = {{load_exit, call_putint, c10, call_putch, cret, ret}};

                func.blocks = {{entry, header, split, latch_a, latch_b, exit}};

                hir::Module mod;
                mod.funcs.push_back(func);
                opt::PassManager pm;
                pm.runO1(mod);

                codegen::CodeGen cg(true);
                std::string asm_text = cg.generate(mod);

                char dir_template[] = "/tmp/codex-c9-XXXXXX";
                char* dir = mkdtemp(dir_template);
                if (!dir) return 1;
                std::string asm_path = std::string(dir) + "/case.s";
                std::string runtime_obj = std::string(dir) + "/sysy_runtime_stub.o";
                std::string exe_path = std::string(dir) + "/case";
                std::string out_path = std::string(dir) + "/out.txt";

                std::ofstream asm_file(asm_path);
                asm_file << asm_text;
                asm_file.close();

                std::string runtime_src = "{str(RUNTIME)}";
                std::string compile_runtime = "aarch64-linux-gnu-gcc -c -O2 -o " + runtime_obj + " " + runtime_src;
                if (std::system(compile_runtime.c_str()) != 0) return 2;

                std::string link_cmd = "aarch64-linux-gnu-gcc -static -o " + exe_path + " " + asm_path + " " + runtime_obj;
                if (std::system(link_cmd.c_str()) != 0) return 3;

                std::string run_cmd = "qemu-aarch64 " + exe_path + " > " + out_path;
                if (std::system(run_cmd.c_str()) != 0) return 4;

                std::ifstream out_file(out_path);
                std::string output;
                std::getline(out_file, output);
                if (output != "5") return 5;

                std::cout << "ok\\n";
                return 0;
            }}
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_nested_inner_loop_carried_scalar_preserves_runtime_semantics(self):
        source = """
        int FourWhile() {
          int a;
          a = 5;
          int b;
          int c;
          b = 6;
          c = 7;
          int d;
          d = 10;
          while (a < 20) {
            a = a + 3;
            while (b < 10) {
              b = b + 1;
              while (c == 7) {
                c = c - 1;
                while (d < 20) {
                  d = d + 3;
                }
                d = d - 1;
              }
              c = c + 1;
            }
            b = b - 2;
          }
          return a + b + d + c;
        }

        int main() {
          putint(FourWhile());
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, ""), "54\n")

    def test_continue_edge_preserves_runtime_semantics(self):
        source = """
        int main() {
          int i;
          i = 0;
          int sum;
          sum = 0;
          while (i < 100) {
            if (i == 50) {
              i = i + 1;
              continue;
            }
            sum = sum + i;
            i = i + 1;
          }
          putint(sum);
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, ""), "4900\n")

    def test_continue_discards_dead_tail_before_loop_recheck(self):
        source = """
        int main() {
          int n;
          n = 0;
          int sum;
          sum = 0;
          while (n < 2) {
            n = n + 1;
            continue;
            break;
            sum = sum + 100;
          }
          putint(n);
          putch(32);
          putint(sum);
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, ""), "2 0\n")

    def test_selection_sort_conditional_loop_carried_index_preserves_runtime(self):
        source = """
        int n;

        void sortC(int a[]) {
          int i;
          i = 0;
          while (i < n) {
            int id;
            id = i;
            int j;
            j = i + 1;
            while (j < n) {
              if (a[j] < a[id]) {
                id = j;
              }
              j = j + 1;
            }
            int t;
            t = a[i];
            a[i] = a[id];
            a[id] = t;
            i = i + 1;
          }
        }

        int a[8];

        int main() {
          n = 4;
          a[0] = 160;
          a[1] = 934;
          a[2] = 1493;
          a[3] = 1281;
          sortC(a);
          int i;
          i = 0;
          while (i < n) {
            putint(a[i]);
            putch(32);
            i = i + 1;
          }
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, ""), "160 934 1281 1493 \n")

    def test_phi_of_phi_is_simplified_in_preview(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_x;
                alloca_x.op = hir::Op::Alloca;
                alloca_x.dest = 1;
                alloca_x.imm = 4;
                hir::Instr cond0;
                cond0.op = hir::Op::CondBr;
                cond0.args = {99};
                cond0.label = "then0";
                cond0.strVal = "else0";
                entry.instrs = {alloca_x, cond0};

                hir::BasicBlock then0;
                then0.label = "then0";
                hir::Instr c7a;
                c7a.op = hir::Op::Add;
                c7a.dest = 2;
                c7a.imm = 7;
                hir::Instr st_then0;
                st_then0.op = hir::Op::Store;
                st_then0.args = {1, 2};
                st_then0.type = common::intTy();
                hir::Instr br_then0;
                br_then0.op = hir::Op::Br;
                br_then0.label = "merge0";
                then0.instrs = {c7a, st_then0, br_then0};

                hir::BasicBlock else0;
                else0.label = "else0";
                hir::Instr c7b;
                c7b.op = hir::Op::Add;
                c7b.dest = 20;
                c7b.imm = 7;
                hir::Instr st_else0;
                st_else0.op = hir::Op::Store;
                st_else0.args = {1, 20};
                st_else0.type = common::intTy();
                hir::Instr br_else0;
                br_else0.op = hir::Op::Br;
                br_else0.label = "merge0";
                else0.instrs = {c7b, st_else0, br_else0};

                hir::BasicBlock merge0;
                merge0.label = "merge0";
                hir::Instr load0;
                load0.op = hir::Op::Load;
                load0.dest = 3;
                load0.args = {1};
                load0.type = common::intTy();
                hir::Instr cond1;
                cond1.op = hir::Op::CondBr;
                cond1.args = {98};
                cond1.label = "then1";
                cond1.strVal = "merge1";
                merge0.instrs = {load0, cond1};

                hir::BasicBlock then1;
                then1.label = "then1";
                hir::Instr st_then1;
                st_then1.op = hir::Op::Store;
                st_then1.args = {1, 3};
                st_then1.type = common::intTy();
                hir::Instr br_then1;
                br_then1.op = hir::Op::Br;
                br_then1.label = "merge1";
                then1.instrs = {st_then1, br_then1};

                hir::BasicBlock merge1;
                merge1.label = "merge1";
                hir::Instr load1;
                load1.op = hir::Op::Load;
                load1.dest = 4;
                load1.args = {1};
                load1.type = common::intTy();
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {4};
                merge1.instrs = {load1, ret};

                func.blocks = {entry, then0, else0, merge0, then1, merge1};

                auto promoted = opt::previewMem2RegForTesting(func);
                const auto& merge1_block = promoted.blocks[5];
                const auto& merge0_block = promoted.blocks[3];
                if (!merge0_block.instrs.empty() && merge0_block.instrs[0].op == hir::Op::Phi) return 1;
                if (!merge1_block.instrs.empty() && merge1_block.instrs[0].op == hir::Op::Phi) return 1;
                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_dead_phi_copy_chain_debris_is_removed_after_preview_lowering(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_x;
                alloca_x.op = hir::Op::Alloca;
                alloca_x.dest = 1;
                alloca_x.imm = 4;
                hir::Instr cond;
                cond.op = hir::Op::CondBr;
                cond.args = {99};
                cond.label = "then";
                cond.strVal = "else";
                entry.instrs = {alloca_x, cond};

                hir::BasicBlock then_block;
                then_block.label = "then";
                hir::Instr c7;
                c7.op = hir::Op::Add;
                c7.dest = 2;
                c7.imm = 7;
                hir::Instr st_then;
                st_then.op = hir::Op::Store;
                st_then.args = {1, 2};
                st_then.type = common::intTy();
                hir::Instr br_then;
                br_then.op = hir::Op::Br;
                br_then.label = "merge";
                then_block.instrs = {c7, st_then, br_then};

                hir::BasicBlock else_block;
                else_block.label = "else";
                hir::Instr c9;
                c9.op = hir::Op::Add;
                c9.dest = 3;
                c9.imm = 9;
                hir::Instr st_else;
                st_else.op = hir::Op::Store;
                st_else.args = {1, 3};
                st_else.type = common::intTy();
                hir::Instr br_else;
                br_else.op = hir::Op::Br;
                br_else.label = "merge";
                else_block.instrs = {c9, st_else, br_else};

                hir::BasicBlock merge;
                merge.label = "merge";
                hir::Instr load_x;
                load_x.op = hir::Op::Load;
                load_x.dest = 4;
                load_x.args = {1};
                load_x.type = common::intTy();
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {4};
                merge.instrs = {load_x, ret};

                func.blocks = {entry, then_block, else_block, merge};

                auto lowered = opt::previewPhiLoweringForTesting(func);
                int copyCount = 0;
                for (const auto& block : lowered.blocks) {
                    for (const auto& instr : block.instrs) {
                        if (instr.op == hir::Op::Copy) copyCount++;
                    }
                }
                if (copyCount != 2) return 1;
                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_long_copy_chain_is_coalesced_after_preview_lowering(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr c7;
                c7.op = hir::Op::Add;
                c7.dest = 1;
                c7.imm = 7;
                hir::Instr c1;
                c1.op = hir::Op::Copy;
                c1.dest = 2;
                c1.args = {1};
                c1.type = common::intTy();
                hir::Instr c2instr;
                c2instr.op = hir::Op::Copy;
                c2instr.dest = 3;
                c2instr.args = {2};
                c2instr.type = common::intTy();
                hir::Instr c3instr;
                c3instr.op = hir::Op::Copy;
                c3instr.dest = 4;
                c3instr.args = {3};
                c3instr.type = common::intTy();
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {4};
                entry.instrs = {c7, c1, c2instr, c3instr, ret};

                func.blocks = {entry};

                auto lowered = opt::previewPhiLoweringForTesting(func);
                int copyCount = 0;
                for (const auto& instr : lowered.blocks[0].instrs) {
                    if (instr.op == hir::Op::Copy) copyCount++;
                }
                if (copyCount != 0) return 1;
                if (lowered.blocks[0].instrs.back().args.empty() || lowered.blocks[0].instrs.back().args[0] != 1) return 2;
                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_dead_copy_only_temps_are_removed_after_preview_lowering(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr c7;
                c7.op = hir::Op::Add;
                c7.dest = 1;
                c7.imm = 7;
                hir::Instr copy_a;
                copy_a.op = hir::Op::Copy;
                copy_a.dest = 2;
                copy_a.args = {1};
                copy_a.type = common::intTy();
                hir::Instr copy_b;
                copy_b.op = hir::Op::Copy;
                copy_b.dest = 3;
                copy_b.args = {2};
                copy_b.type = common::intTy();
                hir::Instr copy_dead;
                copy_dead.op = hir::Op::Copy;
                copy_dead.dest = 4;
                copy_dead.args = {1};
                copy_dead.type = common::intTy();
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {3};
                entry.instrs = {c7, copy_a, copy_b, copy_dead, ret};

                func.blocks = {entry};

                auto lowered = opt::previewPhiLoweringForTesting(func);
                for (const auto& instr : lowered.blocks[0].instrs) {
                    if (instr.op == hir::Op::Copy) return 1;
                }
                if (lowered.blocks[0].instrs.back().args.empty() || lowered.blocks[0].instrs.back().args[0] != 1) return 2;
                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_phi_fed_constant_branch_is_simplified(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_x;
                alloca_x.op = hir::Op::Alloca;
                alloca_x.dest = 1;
                alloca_x.imm = 4;
                hir::Instr cond0;
                cond0.op = hir::Op::CondBr;
                cond0.args = {99};
                cond0.label = "then";
                cond0.strVal = "else";
                entry.instrs = {alloca_x, cond0};

                hir::BasicBlock then_block;
                then_block.label = "then";
                hir::Instr c1a;
                c1a.op = hir::Op::Add;
                c1a.dest = 2;
                c1a.imm = 1;
                hir::Instr st_then;
                st_then.op = hir::Op::Store;
                st_then.args = {1, 2};
                st_then.type = common::intTy();
                hir::Instr br_then;
                br_then.op = hir::Op::Br;
                br_then.label = "merge";
                then_block.instrs = {c1a, st_then, br_then};

                hir::BasicBlock else_block;
                else_block.label = "else";
                hir::Instr c1b;
                c1b.op = hir::Op::Add;
                c1b.dest = 3;
                c1b.imm = 1;
                hir::Instr st_else;
                st_else.op = hir::Op::Store;
                st_else.args = {1, 3};
                st_else.type = common::intTy();
                hir::Instr br_else;
                br_else.op = hir::Op::Br;
                br_else.label = "merge";
                else_block.instrs = {c1b, st_else, br_else};

                hir::BasicBlock merge;
                merge.label = "merge";
                hir::Instr load_x;
                load_x.op = hir::Op::Load;
                load_x.dest = 4;
                load_x.args = {1};
                load_x.type = common::intTy();
                hir::Instr cond1;
                cond1.op = hir::Op::CondBr;
                cond1.args = {4};
                cond1.label = "live";
                cond1.strVal = "dead";
                merge.instrs = {load_x, cond1};

                hir::BasicBlock live;
                live.label = "live";
                hir::Instr ret_live;
                ret_live.op = hir::Op::Ret;
                ret_live.args = {4};
                live.instrs = {ret_live};

                hir::BasicBlock dead;
                dead.label = "dead";
                hir::Instr c0;
                c0.op = hir::Op::Add;
                c0.dest = 5;
                c0.imm = 0;
                hir::Instr ret_dead;
                ret_dead.op = hir::Op::Ret;
                ret_dead.args = {5};
                dead.instrs = {c0, ret_dead};

                func.blocks = {entry, then_block, else_block, merge, live, dead};

                hir::Module mod;
                mod.funcs.push_back(func);
                opt::PassManager pm;
                pm.runO1(mod);

                const auto& optimized = mod.funcs[0];
                if (optimized.blocks.size() >= 6) return 1;
                const auto& merge_block = optimized.blocks[3];
                if (merge_block.instrs.empty() || merge_block.instrs.back().op != hir::Op::Br) return 2;
                if (merge_block.instrs.back().label != "live") return 3;
                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_empty_block_is_collapsed_after_branch_simplification(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr c1;
                c1.op = hir::Op::Add;
                c1.dest = 1;
                c1.imm = 1;
                hir::Instr cond;
                cond.op = hir::Op::CondBr;
                cond.args = {1};
                cond.label = "mid";
                cond.strVal = "dead";
                entry.instrs = {c1, cond};

                hir::BasicBlock mid;
                mid.label = "mid";
                hir::Instr br_mid;
                br_mid.op = hir::Op::Br;
                br_mid.label = "live";
                mid.instrs = {br_mid};

                hir::BasicBlock live;
                live.label = "live";
                hir::Instr c7;
                c7.op = hir::Op::Add;
                c7.dest = 2;
                c7.imm = 7;
                hir::Instr ret_live;
                ret_live.op = hir::Op::Ret;
                ret_live.args = {2};
                live.instrs = {c7, ret_live};

                hir::BasicBlock dead;
                dead.label = "dead";
                hir::Instr c0;
                c0.op = hir::Op::Add;
                c0.dest = 3;
                c0.imm = 0;
                hir::Instr ret_dead;
                ret_dead.op = hir::Op::Ret;
                ret_dead.args = {3};
                dead.instrs = {c0, ret_dead};

                func.blocks = {entry, mid, live, dead};

                hir::Module mod;
                mod.funcs.push_back(func);
                opt::PassManager pm;
                pm.runO1(mod);

                const auto& optimized = mod.funcs[0];
                if (optimized.blocks.size() != 2) return 1;
                if (optimized.blocks[0].instrs.empty() || optimized.blocks[0].instrs.back().op != hir::Op::Br) return 2;
                if (optimized.blocks[0].instrs.back().label != "live") return 3;
                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_empty_loop_trampoline_is_collapsed(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "cond";
                entry.instrs = {br_entry};

                hir::BasicBlock cond;
                cond.label = "cond";
                hir::Instr c1;
                c1.op = hir::Op::Add;
                c1.dest = 1;
                c1.imm = 1;
                hir::Instr cond_br;
                cond_br.op = hir::Op::CondBr;
                cond_br.args = {1};
                cond_br.label = "trampoline";
                cond_br.strVal = "exit";
                cond.instrs = {c1, cond_br};

                hir::BasicBlock trampoline;
                trampoline.label = "trampoline";
                hir::Instr br_tramp;
                br_tramp.op = hir::Op::Br;
                br_tramp.label = "body";
                trampoline.instrs = {br_tramp};

                hir::BasicBlock body;
                body.label = "body";
                hir::Instr br_body;
                br_body.op = hir::Op::Br;
                br_body.label = "cond";
                body.instrs = {br_body};

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr c0;
                c0.op = hir::Op::Add;
                c0.dest = 2;
                c0.imm = 0;
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {2};
                exit.instrs = {c0, ret};

                func.blocks = {entry, cond, trampoline, body, exit};

                hir::Module mod;
                mod.funcs.push_back(func);
                opt::PassManager pm;
                pm.runO1(mod);

                const auto& optimized = mod.funcs[0];
                if (optimized.blocks.size() != 1) return 1;
                const auto& only_block = optimized.blocks[0];
                if (only_block.label == "trampoline") return 2;
                if (only_block.instrs.empty()) return 3;
                const auto& tail = only_block.instrs.back();
                if (tail.op != hir::Op::Br && tail.op != hir::Op::Ret) return 4;
                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_zero_fill_loop_avoids_element_by_element_stores(self):
        asm = compile_to_asm(
            """
            int arr[32];

            int main() {
              int i;
              i = 0;
              while (i < 32) {
                arr[i] = 0;
                i = i + 1;
              }
              putint(arr[0]);
              putch(10);
              return 0;
            }
            """
        )

        self.assertIn("\tbl memset\n", asm)
        self.assertNotIn(".Lmain_while.body1:", asm)

    def test_zero_fill_loop_with_inclusive_bound_avoids_element_by_element_stores(self):
        asm = compile_to_asm(
            """
            int arr[32];

            int main() {
              int i;
              i = 0;
              while (i <= 31) {
                arr[i] = 0;
                i = i + 1;
              }
              putint(arr[0]);
              putch(10);
              return 0;
            }
            """
        )

        self.assertIn("\tbl memset\n", asm)
        self.assertNotIn(".Lmain_while.body1:", asm)

    def test_negated_forward_guard_zero_fill_avoids_element_by_element_stores(self):
        asm = compile_to_asm(
            """
            int arr[32];

            int main() {
              int i;
              i = 0;
              while (!(i >= 32)) {
                arr[i] = 0;
                i = i + 1;
              }
              putint(arr[0]);
              putch(10);
              return 0;
            }
            """
        )

        self.assertIn("\tbl memset\n", asm)
        self.assertNotIn(".Lmain_while.body1:", asm)

    def test_invariant_row_base_zero_fill_avoids_element_by_element_stores(self):
        asm = compile_to_asm(
            """
            int arr[2][4];

            int main() {
              int i;
              i = 0;
              while (i < 4) {
                arr[1][i] = 0;
                i = i + 1;
              }
              putint(arr[1][0]);
              putch(10);
              return 0;
            }
            """
        )

        self.assertIn("\tbl memset\n", asm)
        self.assertNotIn(".Lmain_while.body1:", asm)

    def test_invariant_row_base_zero_fill_preserves_runtime(self):
        source = """
        int arr[2][4];

        int main() {
          int i;
          arr[0][0] = 7;
          arr[0][3] = 9;
          i = 0;
          while (i < 4) {
            arr[1][i] = 0;
            i = i + 1;
          }
          putint(arr[0][0]);
          putch(32);
          putint(arr[0][3]);
          putch(32);
          putint(arr[1][0]);
          putch(32);
          putint(arr[1][3]);
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, ""), "7 9 0 0\n")

    def test_loop_invariant_globaladdr_is_hoisted_out_of_loop(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_i;
                alloca_i.op = hir::Op::Alloca;
                alloca_i.dest = 1;
                alloca_i.imm = 4;
                hir::Instr c0;
                c0.op = hir::Op::Add;
                c0.dest = 2;
                c0.imm = 0;
                hir::Instr st0;
                st0.op = hir::Op::Store;
                st0.args = {1, 2};
                st0.type = common::intTy();
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {alloca_i, c0, st0, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr load_i;
                load_i.op = hir::Op::Load;
                load_i.dest = 3;
                load_i.args = {1};
                load_i.type = common::intTy();
                hir::Instr c4;
                c4.op = hir::Op::Add;
                c4.dest = 4;
                c4.imm = 4;
                hir::Instr lt;
                lt.op = hir::Op::ILt;
                lt.dest = 5;
                lt.args = {3, 4};
                lt.type = common::intTy();
                hir::Instr cond_loop;
                cond_loop.op = hir::Op::CondBr;
                cond_loop.args = {5};
                cond_loop.label = "body";
                cond_loop.strVal = "exit";
                header.instrs = {load_i, c4, lt, cond_loop};

                hir::BasicBlock body;
                body.label = "body";
                hir::Instr ga;
                ga.op = hir::Op::GlobalAddr;
                ga.dest = 6;
                ga.strVal = "arr";
                hir::Instr gep;
                gep.op = hir::Op::GEP;
                gep.dest = 7;
                gep.args = {6, 3};
                gep.type = common::intTy();
                hir::Instr c0_body;
                c0_body.op = hir::Op::Add;
                c0_body.dest = 8;
                c0_body.imm = 0;
                hir::Instr st_arr;
                st_arr.op = hir::Op::Store;
                st_arr.args = {7, 8};
                st_arr.type = common::intTy();
                hir::Instr c1;
                c1.op = hir::Op::Add;
                c1.dest = 9;
                c1.imm = 1;
                hir::Instr add1;
                add1.op = hir::Op::Add;
                add1.dest = 10;
                add1.args = {3, 9};
                add1.type = common::intTy();
                hir::Instr st_i;
                st_i.op = hir::Op::Store;
                st_i.args = {1, 10};
                st_i.type = common::intTy();
                hir::Instr br_body;
                br_body.op = hir::Op::Br;
                br_body.label = "header";
                body.instrs = {ga, gep, c0_body, st_arr, c1, add1, st_i, br_body};

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr retc;
                retc.op = hir::Op::Add;
                retc.dest = 11;
                retc.imm = 0;
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {11};
                exit.instrs = {retc, ret};

                func.blocks = {entry, header, body, exit};

                hir::Module mod;
                mod.funcs.push_back(func);
                opt::PassManager pm;
                pm.runO1(mod);

                const auto& optimized = mod.funcs[0];
                const hir::BasicBlock* body_block = nullptr;
                bool saw_memzero = false;
                for (const auto& block : optimized.blocks) {
                    if (block.label == "body") body_block = &block;
                    for (const auto& instr : block.instrs) {
                        if (instr.op == hir::Op::MemZero) saw_memzero = true;
                    }
                }
                if (!body_block) {
                    if (!saw_memzero) return 1;
                    std::cout << "ok\n";
                    return 0;
                }
                for (const auto& instr : body_block->instrs) {
                    if (instr.op == hir::Op::GlobalAddr) return 2;
                }
                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_linear_gep_is_strength_reduced_into_address_phi(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_i;
                alloca_i.op = hir::Op::Alloca;
                alloca_i.dest = 1;
                alloca_i.imm = 4;
                hir::Instr c0;
                c0.op = hir::Op::Add;
                c0.dest = 2;
                c0.imm = 0;
                hir::Instr st0;
                st0.op = hir::Op::Store;
                st0.args = {1, 2};
                st0.type = common::intTy();
                hir::Instr ga;
                ga.op = hir::Op::GlobalAddr;
                ga.dest = 3;
                ga.strVal = "arr";
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {alloca_i, c0, st0, ga, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr load_i;
                load_i.op = hir::Op::Load;
                load_i.dest = 4;
                load_i.args = {1};
                load_i.type = common::intTy();
                hir::Instr c4;
                c4.op = hir::Op::Add;
                c4.dest = 5;
                c4.imm = 4;
                hir::Instr lt;
                lt.op = hir::Op::ILt;
                lt.dest = 6;
                lt.args = {4, 5};
                lt.type = common::intTy();
                hir::Instr cond_loop;
                cond_loop.op = hir::Op::CondBr;
                cond_loop.args = {6};
                cond_loop.label = "body";
                cond_loop.strVal = "exit";
                header.instrs = {load_i, c4, lt, cond_loop};

                hir::BasicBlock body;
                body.label = "body";
                hir::Instr gep;
                gep.op = hir::Op::GEP;
                gep.dest = 7;
                gep.args = {3, 4};
                gep.type = common::intTy();
                hir::Instr c7;
                c7.op = hir::Op::Add;
                c7.dest = 8;
                c7.imm = 7;
                hir::Instr st_arr;
                st_arr.op = hir::Op::Store;
                st_arr.args = {7, 8};
                st_arr.type = common::intTy();
                hir::Instr c1;
                c1.op = hir::Op::Add;
                c1.dest = 9;
                c1.imm = 1;
                hir::Instr add1;
                add1.op = hir::Op::Add;
                add1.dest = 10;
                add1.args = {4, 9};
                add1.type = common::intTy();
                hir::Instr st_i;
                st_i.op = hir::Op::Store;
                st_i.args = {1, 10};
                st_i.type = common::intTy();
                hir::Instr br_body;
                br_body.op = hir::Op::Br;
                br_body.label = "header";
                body.instrs = {gep, c7, st_arr, c1, add1, st_i, br_body};

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr c0e;
                c0e.op = hir::Op::Add;
                c0e.dest = 11;
                c0e.imm = 0;
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {11};
                exit.instrs = {c0e, ret};

                func.blocks = {entry, header, body, exit};

                hir::Module mod;
                mod.funcs.push_back(func);
                opt::PassManager pm;
                pm.runO1(mod);

                const auto& optimized = mod.funcs[0];
                const hir::BasicBlock* header_block = nullptr;
                const hir::BasicBlock* body_block = nullptr;
                for (const auto& block : optimized.blocks) {
                    if (block.label == "header") header_block = &block;
                    if (block.label == "body") body_block = &block;
                }
                if (!header_block || !body_block) {
                    std::cerr << "missing_header_or_body\n";
                    return 1;
                }

                int phiCount = 0;
                for (const auto& instr : header_block->instrs) {
                    if (instr.op == hir::Op::Phi) phiCount++;
                }
                if (phiCount < 2) return 2;

                for (const auto& instr : body_block->instrs) {
                    if (instr.op == hir::Op::GEP && instr.args.size() == 2 && instr.args[0] == 3 && instr.args[1] == 4)
                        return 3;
                }

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_nonzero_start_linear_gep_is_strength_reduced_into_address_phi(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_i;
                alloca_i.op = hir::Op::Alloca;
                alloca_i.dest = 1;
                alloca_i.imm = 4;
                hir::Instr c2;
                c2.op = hir::Op::Add;
                c2.dest = 2;
                c2.imm = 2;
                hir::Instr st0;
                st0.op = hir::Op::Store;
                st0.args = {1, 2};
                st0.type = common::intTy();
                hir::Instr ga;
                ga.op = hir::Op::GlobalAddr;
                ga.dest = 3;
                ga.strVal = "arr";
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {alloca_i, c2, st0, ga, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr load_i;
                load_i.op = hir::Op::Load;
                load_i.dest = 4;
                load_i.args = {1};
                load_i.type = common::intTy();
                hir::Instr c6;
                c6.op = hir::Op::Add;
                c6.dest = 5;
                c6.imm = 6;
                hir::Instr lt;
                lt.op = hir::Op::ILt;
                lt.dest = 6;
                lt.args = {4, 5};
                lt.type = common::intTy();
                hir::Instr cond_loop;
                cond_loop.op = hir::Op::CondBr;
                cond_loop.args = {6};
                cond_loop.label = "body";
                cond_loop.strVal = "exit";
                header.instrs = {load_i, c6, lt, cond_loop};

                hir::BasicBlock body;
                body.label = "body";
                hir::Instr gep;
                gep.op = hir::Op::GEP;
                gep.dest = 7;
                gep.args = {3, 4};
                gep.type = common::intTy();
                hir::Instr c7;
                c7.op = hir::Op::Add;
                c7.dest = 8;
                c7.imm = 7;
                hir::Instr st_arr;
                st_arr.op = hir::Op::Store;
                st_arr.args = {7, 8};
                st_arr.type = common::intTy();
                hir::Instr c1;
                c1.op = hir::Op::Add;
                c1.dest = 9;
                c1.imm = 1;
                hir::Instr add1;
                add1.op = hir::Op::Add;
                add1.dest = 10;
                add1.args = {4, 9};
                add1.type = common::intTy();
                hir::Instr st_i;
                st_i.op = hir::Op::Store;
                st_i.args = {1, 10};
                st_i.type = common::intTy();
                hir::Instr br_body;
                br_body.op = hir::Op::Br;
                br_body.label = "header";
                body.instrs = {gep, c7, st_arr, c1, add1, st_i, br_body};

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr c0e;
                c0e.op = hir::Op::Add;
                c0e.dest = 11;
                c0e.imm = 0;
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {11};
                exit.instrs = {c0e, ret};

                func.blocks = {entry, header, body, exit};

                hir::Module mod;
                mod.funcs.push_back(func);
                opt::PassManager pm;
                pm.runO1(mod);

                const auto& optimized = mod.funcs[0];
                const hir::BasicBlock* header_block = nullptr;
                const hir::BasicBlock* body_block = nullptr;
                for (const auto& block : optimized.blocks) {
                    if (block.label == "header") header_block = &block;
                    if (block.label == "body") body_block = &block;
                }
                if (!header_block || !body_block) return 1;

                int phiCount = 0;
                for (const auto& instr : header_block->instrs) {
                    if (instr.op == hir::Op::Phi) phiCount++;
                }
                if (phiCount < 2) return 2;

                for (const auto& instr : body_block->instrs) {
                    if (instr.op == hir::Op::GEP && instr.args.size() == 2 && instr.args[0] == 3 && instr.args[1] == 4)
                        return 3;
                }

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_constant_step_linear_gep_is_strength_reduced_into_address_phi(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_i;
                alloca_i.op = hir::Op::Alloca;
                alloca_i.dest = 1;
                alloca_i.imm = 4;
                hir::Instr c1;
                c1.op = hir::Op::Add;
                c1.dest = 2;
                c1.imm = 1;
                hir::Instr st0;
                st0.op = hir::Op::Store;
                st0.args = {1, 2};
                st0.type = common::intTy();
                hir::Instr ga;
                ga.op = hir::Op::GlobalAddr;
                ga.dest = 3;
                ga.strVal = "arr";
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {alloca_i, c1, st0, ga, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr load_i;
                load_i.op = hir::Op::Load;
                load_i.dest = 4;
                load_i.args = {1};
                load_i.type = common::intTy();
                hir::Instr c8;
                c8.op = hir::Op::Add;
                c8.dest = 5;
                c8.imm = 8;
                hir::Instr lt;
                lt.op = hir::Op::ILt;
                lt.dest = 6;
                lt.args = {4, 5};
                lt.type = common::intTy();
                hir::Instr cond_loop;
                cond_loop.op = hir::Op::CondBr;
                cond_loop.args = {6};
                cond_loop.label = "body";
                cond_loop.strVal = "exit";
                header.instrs = {load_i, c8, lt, cond_loop};

                hir::BasicBlock body;
                body.label = "body";
                hir::Instr gep;
                gep.op = hir::Op::GEP;
                gep.dest = 7;
                gep.args = {3, 4};
                gep.type = common::intTy();
                hir::Instr c7;
                c7.op = hir::Op::Add;
                c7.dest = 8;
                c7.imm = 7;
                hir::Instr st_arr;
                st_arr.op = hir::Op::Store;
                st_arr.args = {7, 8};
                st_arr.type = common::intTy();
                hir::Instr c2;
                c2.op = hir::Op::Add;
                c2.dest = 9;
                c2.imm = 2;
                hir::Instr add2;
                add2.op = hir::Op::Add;
                add2.dest = 10;
                add2.args = {4, 9};
                add2.type = common::intTy();
                hir::Instr st_i;
                st_i.op = hir::Op::Store;
                st_i.args = {1, 10};
                st_i.type = common::intTy();
                hir::Instr br_body;
                br_body.op = hir::Op::Br;
                br_body.label = "header";
                body.instrs = {gep, c7, st_arr, c2, add2, st_i, br_body};

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr c0e;
                c0e.op = hir::Op::Add;
                c0e.dest = 11;
                c0e.imm = 0;
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {11};
                exit.instrs = {c0e, ret};

                func.blocks = {entry, header, body, exit};

                hir::Module mod;
                mod.funcs.push_back(func);
                opt::PassManager pm;
                pm.runO1(mod);

                const auto& optimized = mod.funcs[0];
                const hir::BasicBlock* header_block = nullptr;
                const hir::BasicBlock* body_block = nullptr;
                for (const auto& block : optimized.blocks) {
                    if (block.label == "header") header_block = &block;
                    if (block.label == "body") body_block = &block;
                }
                if (!header_block || !body_block) return 1;

                int phiCount = 0;
                for (const auto& instr : header_block->instrs) {
                    if (instr.op == hir::Op::Phi) phiCount++;
                }
                if (phiCount < 2) return 2;

                for (const auto& instr : body_block->instrs) {
                    if (instr.op == hir::Op::GEP && instr.args.size() == 2 && instr.args[0] == 3 && instr.args[1] == 4)
                        return 3;
                }

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_linear_gep_strength_reduction_preserves_nonzero_loop_start(self):
        source = """
        int arr[8];

        int main() {
          int i;
          i = 2;
          while (i < 6) {
            arr[i] = 7;
            i = i + 1;
          }
          putint(arr[0]);
          putch(32);
          putint(arr[2]);
          putch(32);
          putint(arr[5]);
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, ""), "0 7 7\n")

    def test_linear_gep_strength_reduction_preserves_constant_step_loop(self):
        source = """
        int arr[10];

        int main() {
          int i;
          i = 1;
          while (i < 8) {
            arr[i] = 5;
            i = i + 2;
          }
          putint(arr[0]);
          putch(32);
          putint(arr[1]);
          putch(32);
          putint(arr[2]);
          putch(32);
          putint(arr[7]);
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, ""), "0 5 0 5\n")

    def test_invariant_row_base_gep_is_hoisted_and_then_strength_reduced(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_i;
                alloca_i.op = hir::Op::Alloca;
                alloca_i.dest = 1;
                alloca_i.imm = 4;
                hir::Instr c0;
                c0.op = hir::Op::Add;
                c0.dest = 2;
                c0.imm = 0;
                hir::Instr st0;
                st0.op = hir::Op::Store;
                st0.args = {1, 2};
                st0.type = common::intTy();
                hir::Instr ga;
                ga.op = hir::Op::GlobalAddr;
                ga.dest = 3;
                ga.strVal = "arr";
                hir::Instr c8;
                c8.op = hir::Op::Add;
                c8.dest = 4;
                c8.imm = 8;
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {alloca_i, c0, st0, ga, c8, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr load_i;
                load_i.op = hir::Op::Load;
                load_i.dest = 5;
                load_i.args = {1};
                load_i.type = common::intTy();
                hir::Instr c4;
                c4.op = hir::Op::Add;
                c4.dest = 6;
                c4.imm = 4;
                hir::Instr lt;
                lt.op = hir::Op::ILt;
                lt.dest = 7;
                lt.args = {5, 6};
                lt.type = common::intTy();
                hir::Instr cond_loop;
                cond_loop.op = hir::Op::CondBr;
                cond_loop.args = {7};
                cond_loop.label = "body";
                cond_loop.strVal = "exit";
                header.instrs = {load_i, c4, lt, cond_loop};

                hir::BasicBlock body;
                body.label = "body";
                hir::Instr row_base;
                row_base.op = hir::Op::GEP;
                row_base.dest = 8;
                row_base.args = {3, 4};
                row_base.type = common::ptrTy();
                hir::Instr elem_gep;
                elem_gep.op = hir::Op::GEP;
                elem_gep.dest = 9;
                elem_gep.args = {8, 5};
                elem_gep.type = common::intTy();
                hir::Instr c7;
                c7.op = hir::Op::Add;
                c7.dest = 10;
                c7.imm = 7;
                hir::Instr st_arr;
                st_arr.op = hir::Op::Store;
                st_arr.args = {9, 10};
                st_arr.type = common::intTy();
                hir::Instr c1;
                c1.op = hir::Op::Add;
                c1.dest = 11;
                c1.imm = 1;
                hir::Instr add1;
                add1.op = hir::Op::Add;
                add1.dest = 12;
                add1.args = {5, 11};
                add1.type = common::intTy();
                hir::Instr st_i;
                st_i.op = hir::Op::Store;
                st_i.args = {1, 12};
                st_i.type = common::intTy();
                hir::Instr br_body;
                br_body.op = hir::Op::Br;
                br_body.label = "header";
                body.instrs = {row_base, elem_gep, c7, st_arr, c1, add1, st_i, br_body};

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr c0e;
                c0e.op = hir::Op::Add;
                c0e.dest = 13;
                c0e.imm = 0;
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {13};
                exit.instrs = {c0e, ret};

                func.blocks = {entry, header, body, exit};

                hir::Module mod;
                mod.funcs.push_back(func);
                opt::PassManager pm;
                pm.runO1(mod);

                const auto& optimized = mod.funcs[0];
                const hir::BasicBlock* entry_block = nullptr;
                const hir::BasicBlock* header_block = nullptr;
                const hir::BasicBlock* body_block = nullptr;
                for (const auto& block : optimized.blocks) {
                    if (block.label == "entry") entry_block = &block;
                    if (block.label == "header") header_block = &block;
                    if (block.label == "body") body_block = &block;
                }
                if (!entry_block || !header_block || !body_block) {
                    std::cerr << "missing blocks\n";
                    return 1;
                }

                bool saw_preheader_gep = false;
                for (const auto& instr : entry_block->instrs) {
                    if (instr.op == hir::Op::GEP && instr.args.size() == 2 &&
                        instr.args[0] == 3 && instr.args[1] == 4) {
                        saw_preheader_gep = true;
                    }
                }
                if (!saw_preheader_gep) return 2;

                int phiCount = 0;
                for (const auto& instr : header_block->instrs) {
                    if (instr.op == hir::Op::Phi) phiCount++;
                }
                if (phiCount < 2) return 3;

                for (const auto& instr : body_block->instrs) {
                    if (instr.op == hir::Op::GEP && instr.args.size() == 2) {
                        if (instr.args[0] == 3 && instr.args[1] == 4) return 4;
                        if (instr.args[0] == 8 && instr.args[1] == 5) return 5;
                    }
                }

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_commuted_compare_linear_gep_is_strength_reduced_into_address_phi(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr c100;
                c100.op = hir::Op::Add;
                c100.dest = 1;
                c100.imm = 100;
                hir::Instr c1;
                c1.op = hir::Op::Add;
                c1.dest = 2;
                c1.imm = 1;
                hir::Instr ga;
                ga.op = hir::Op::GlobalAddr;
                ga.dest = 3;
                ga.strVal = "arr";
                hir::Instr c2;
                c2.op = hir::Op::Add;
                c2.dest = 4;
                c2.imm = 2;
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {c100, c1, ga, c2, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr junk_phi;
                junk_phi.op = hir::Op::Phi;
                junk_phi.dest = 5;
                junk_phi.type = common::intTy();
                junk_phi.args = {1, 11};
                junk_phi.phi_labels = {"entry", "body"};
                hir::Instr index_phi;
                index_phi.op = hir::Op::Phi;
                index_phi.dest = 6;
                index_phi.type = common::intTy();
                index_phi.args = {2, 12};
                index_phi.phi_labels = {"entry", "body"};
                hir::Instr c8;
                c8.op = hir::Op::Add;
                c8.dest = 7;
                c8.imm = 8;
                hir::Instr gt;
                gt.op = hir::Op::IGt;
                gt.dest = 8;
                gt.args = {7, 6};
                gt.type = common::intTy();
                hir::Instr cond_loop;
                cond_loop.op = hir::Op::CondBr;
                cond_loop.args = {8};
                cond_loop.label = "body";
                cond_loop.strVal = "exit";
                header.instrs = {junk_phi, index_phi, c8, gt, cond_loop};

                hir::BasicBlock body;
                body.label = "body";
                hir::Instr gep;
                gep.op = hir::Op::GEP;
                gep.dest = 9;
                gep.args = {3, 6};
                gep.type = common::intTy();
                hir::Instr c7;
                c7.op = hir::Op::Add;
                c7.dest = 10;
                c7.imm = 7;
                hir::Instr st_arr;
                st_arr.op = hir::Op::Store;
                st_arr.args = {9, 10};
                st_arr.type = common::intTy();
                hir::Instr junk_next;
                junk_next.op = hir::Op::Add;
                junk_next.dest = 11;
                junk_next.args = {5, 4};
                junk_next.type = common::intTy();
                hir::Instr index_next;
                index_next.op = hir::Op::Add;
                index_next.dest = 12;
                index_next.args = {6, 4};
                index_next.type = common::intTy();
                hir::Instr br_body;
                br_body.op = hir::Op::Br;
                br_body.label = "header";
                body.instrs = {gep, c7, st_arr, junk_next, index_next, br_body};

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr c0e;
                c0e.op = hir::Op::Add;
                c0e.dest = 13;
                c0e.imm = 0;
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {13};
                exit.instrs = {c0e, ret};

                func.blocks = {entry, header, body, exit};

                hir::Module mod;
                mod.funcs.push_back(func);
                opt::PassManager pm;
                pm.runO1(mod);

                const auto& optimized = mod.funcs[0];
                const hir::BasicBlock* header_block = nullptr;
                const hir::BasicBlock* body_block = nullptr;
                for (const auto& block : optimized.blocks) {
                    if (block.label == "header") header_block = &block;
                    if (block.label == "body") body_block = &block;
                }
                if (!header_block || !body_block) return 1;

                int phi_count = 0;
                for (const auto& instr : header_block->instrs) {
                    if (instr.op == hir::Op::Phi) phi_count++;
                }
                if (phi_count < 2) {
                    std::cerr << "phi_count=" << phi_count << "\n";
                    return 2;
                }

                for (const auto& instr : body_block->instrs) {
                    if (instr.op == hir::Op::GEP && instr.args.size() == 2 &&
                        instr.args[0] == 3 && instr.args[1] == 6) {
                        std::cerr << "original_gep_remains\n";
                        return 3;
                    }
                }

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_commuted_compare_linear_gep_strength_reduction_preserves_runtime(self):
        source = """
        int arr[10];

        int main() {
          int i;
          i = 1;
          while (8 > i) {
            arr[i] = 5;
            i = i + 2;
          }
          putint(arr[0]);
          putch(32);
          putint(arr[1]);
          putch(32);
          putint(arr[2]);
          putch(32);
          putint(arr[7]);
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, ""), "0 5 0 5\n")

    def test_not_equal_guard_linear_gep_is_strength_reduced_into_address_phi(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr c1;
                c1.op = hir::Op::Add;
                c1.dest = 1;
                c1.imm = 1;
                hir::Instr ga;
                ga.op = hir::Op::GlobalAddr;
                ga.dest = 2;
                ga.strVal = "arr";
                hir::Instr c2;
                c2.op = hir::Op::Add;
                c2.dest = 3;
                c2.imm = 2;
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {c1, ga, c2, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr index_phi;
                index_phi.op = hir::Op::Phi;
                index_phi.dest = 4;
                index_phi.type = common::intTy();
                index_phi.args = {1, 9};
                index_phi.phi_labels = {"entry", "body"};
                hir::Instr c9;
                c9.op = hir::Op::Add;
                c9.dest = 5;
                c9.imm = 9;
                hir::Instr ne;
                ne.op = hir::Op::INe;
                ne.dest = 6;
                ne.args = {4, 5};
                ne.type = common::intTy();
                hir::Instr cond_loop;
                cond_loop.op = hir::Op::CondBr;
                cond_loop.args = {6};
                cond_loop.label = "body";
                cond_loop.strVal = "exit";
                header.instrs = {index_phi, c9, ne, cond_loop};

                hir::BasicBlock body;
                body.label = "body";
                hir::Instr gep;
                gep.op = hir::Op::GEP;
                gep.dest = 7;
                gep.args = {2, 4};
                gep.type = common::intTy();
                hir::Instr c5;
                c5.op = hir::Op::Add;
                c5.dest = 8;
                c5.imm = 5;
                hir::Instr st_arr;
                st_arr.op = hir::Op::Store;
                st_arr.args = {7, 8};
                st_arr.type = common::intTy();
                hir::Instr add2;
                add2.op = hir::Op::Add;
                add2.dest = 9;
                add2.args = {4, 3};
                add2.type = common::intTy();
                hir::Instr br_body;
                br_body.op = hir::Op::Br;
                br_body.label = "header";
                body.instrs = {gep, c5, st_arr, add2, br_body};

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr c0e;
                c0e.op = hir::Op::Add;
                c0e.dest = 10;
                c0e.imm = 0;
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {10};
                exit.instrs = {c0e, ret};

                func.blocks = {entry, header, body, exit};

                hir::Module mod;
                mod.funcs.push_back(func);
                opt::PassManager pm;
                pm.runO1(mod);

                const auto& optimized = mod.funcs[0];
                const hir::BasicBlock* header_block = nullptr;
                const hir::BasicBlock* body_block = nullptr;
                for (const auto& block : optimized.blocks) {
                    if (block.label == "header") header_block = &block;
                    if (block.label == "body") body_block = &block;
                }
                if (!header_block || !body_block) return 1;

                int phi_count = 0;
                for (const auto& instr : header_block->instrs) {
                    if (instr.op == hir::Op::Phi) phi_count++;
                }
                if (phi_count < 2) return 2;

                for (const auto& instr : body_block->instrs) {
                    if (instr.op == hir::Op::GEP && instr.args.size() == 2 &&
                        instr.args[0] == 2 && instr.args[1] == 4) {
                        return 3;
                    }
                }

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_not_equal_guard_strength_reduction_preserves_runtime(self):
        source = """
        int arr[10];

        int main() {
          int i;
          i = 1;
          while (i != 9) {
            arr[i] = 5;
            i = i + 2;
          }
          putint(arr[1]);
          putch(32);
          putint(arr[2]);
          putch(32);
          putint(arr[7]);
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, ""), "5 0 5\n")

    def test_array_param_base_load_is_promoted_out_of_loop_body(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();
                func.paramTypes = {common::Type{common::PrimType::Int, {4}}};
                func.paramRegs = {1};

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr param_slot;
                param_slot.op = hir::Op::Alloca;
                param_slot.dest = 1;
                param_slot.imm = 8;
                hir::Instr alloca_i;
                alloca_i.op = hir::Op::Alloca;
                alloca_i.dest = 2;
                alloca_i.imm = 4;
                hir::Instr c0;
                c0.op = hir::Op::Add;
                c0.dest = 3;
                c0.imm = 0;
                c0.type = common::intTy();
                hir::Instr st_i0;
                st_i0.op = hir::Op::Store;
                st_i0.args = {2, 3};
                st_i0.type = common::intTy();
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {param_slot, alloca_i, c0, st_i0, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr load_i;
                load_i.op = hir::Op::Load;
                load_i.dest = 4;
                load_i.args = {2};
                load_i.type = common::intTy();
                hir::Instr c4;
                c4.op = hir::Op::Add;
                c4.dest = 5;
                c4.imm = 4;
                c4.type = common::intTy();
                hir::Instr lt;
                lt.op = hir::Op::ILt;
                lt.dest = 6;
                lt.args = {4, 5};
                lt.type = common::intTy();
                hir::Instr br_header;
                br_header.op = hir::Op::CondBr;
                br_header.args = {6};
                br_header.label = "body";
                br_header.strVal = "exit";
                header.instrs = {load_i, c4, lt, br_header};

                hir::BasicBlock body;
                body.label = "body";
                hir::Instr load_base_store;
                load_base_store.op = hir::Op::Load;
                load_base_store.dest = 7;
                load_base_store.args = {1};
                load_base_store.type = common::Type{common::PrimType::Int, {4}};
                hir::Instr gep_store;
                gep_store.op = hir::Op::GEP;
                gep_store.dest = 8;
                gep_store.args = {7, 4};
                gep_store.type = common::intTy();
                hir::Instr c7;
                c7.op = hir::Op::Add;
                c7.dest = 9;
                c7.imm = 7;
                c7.type = common::intTy();
                hir::Instr st_arr;
                st_arr.op = hir::Op::Store;
                st_arr.args = {8, 9};
                st_arr.type = common::intTy();
                hir::Instr load_base_read;
                load_base_read.op = hir::Op::Load;
                load_base_read.dest = 10;
                load_base_read.args = {1};
                load_base_read.type = common::Type{common::PrimType::Int, {4}};
                hir::Instr gep_read;
                gep_read.op = hir::Op::GEP;
                gep_read.dest = 11;
                gep_read.args = {10, 4};
                gep_read.type = common::intTy();
                hir::Instr load_val;
                load_val.op = hir::Op::Load;
                load_val.dest = 12;
                load_val.args = {11};
                load_val.type = common::intTy();
                hir::Instr c1;
                c1.op = hir::Op::Add;
                c1.dest = 13;
                c1.imm = 1;
                c1.type = common::intTy();
                hir::Instr add1;
                add1.op = hir::Op::Add;
                add1.dest = 14;
                add1.args = {4, 13};
                add1.type = common::intTy();
                hir::Instr st_i;
                st_i.op = hir::Op::Store;
                st_i.args = {2, 14};
                st_i.type = common::intTy();
                hir::Instr br_body;
                br_body.op = hir::Op::Br;
                br_body.label = "header";
                body.instrs = {load_base_store, gep_store, c7, st_arr, load_base_read, gep_read, load_val, c1, add1, st_i, br_body};

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {12};
                exit.instrs = {ret};

                func.blocks = {entry, header, body, exit};

                hir::Module mod;
                mod.funcs.push_back(func);
                opt::PassManager pm;
                pm.runO1(mod);

                const auto& optimized = mod.funcs[0];
                int entry_array_loads = 0;
                int body_array_loads = 0;
                for (const auto& block : optimized.blocks) {
                    for (const auto& instr : block.instrs) {
                        if (instr.op != hir::Op::Load || instr.args.size() != 1 || instr.args[0] != 1 || !instr.type.isArray())
                            continue;
                        if (block.label == "entry") ++entry_array_loads;
                        if (block.label == "body") ++body_array_loads;
                    }
                }
                if (entry_array_loads != 1) return 1;
                if (body_array_loads != 0) return 2;
                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_affine_linear_gep_is_factored_into_row_base_and_address_phi(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_i;
                alloca_i.op = hir::Op::Alloca;
                alloca_i.dest = 1;
                alloca_i.imm = 4;
                hir::Instr c0;
                c0.op = hir::Op::Add;
                c0.dest = 2;
                c0.imm = 0;
                c0.type = common::intTy();
                hir::Instr st_i0;
                st_i0.op = hir::Op::Store;
                st_i0.args = {1, 2};
                st_i0.type = common::intTy();
                hir::Instr ga;
                ga.op = hir::Op::GlobalAddr;
                ga.dest = 3;
                ga.strVal = "arr";
                hir::Instr c8;
                c8.op = hir::Op::Add;
                c8.dest = 4;
                c8.imm = 8;
                c8.type = common::intTy();
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {alloca_i, c0, st_i0, ga, c8, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr load_i;
                load_i.op = hir::Op::Load;
                load_i.dest = 5;
                load_i.args = {1};
                load_i.type = common::intTy();
                hir::Instr c4;
                c4.op = hir::Op::Add;
                c4.dest = 6;
                c4.imm = 4;
                c4.type = common::intTy();
                hir::Instr lt;
                lt.op = hir::Op::ILt;
                lt.dest = 7;
                lt.args = {5, 6};
                lt.type = common::intTy();
                hir::Instr br_header;
                br_header.op = hir::Op::CondBr;
                br_header.args = {7};
                br_header.label = "body";
                br_header.strVal = "exit";
                header.instrs = {load_i, c4, lt, br_header};

                hir::BasicBlock body;
                body.label = "body";
                hir::Instr idx;
                idx.op = hir::Op::Add;
                idx.dest = 8;
                idx.args = {4, 5};
                idx.type = common::intTy();
                hir::Instr gep;
                gep.op = hir::Op::GEP;
                gep.dest = 9;
                gep.args = {3, 8};
                gep.type = common::intTy();
                hir::Instr c7;
                c7.op = hir::Op::Add;
                c7.dest = 10;
                c7.imm = 7;
                c7.type = common::intTy();
                hir::Instr st_arr;
                st_arr.op = hir::Op::Store;
                st_arr.args = {9, 10};
                st_arr.type = common::intTy();
                hir::Instr c1;
                c1.op = hir::Op::Add;
                c1.dest = 11;
                c1.imm = 1;
                c1.type = common::intTy();
                hir::Instr add1;
                add1.op = hir::Op::Add;
                add1.dest = 12;
                add1.args = {5, 11};
                add1.type = common::intTy();
                hir::Instr st_i;
                st_i.op = hir::Op::Store;
                st_i.args = {1, 12};
                st_i.type = common::intTy();
                hir::Instr br_body;
                br_body.op = hir::Op::Br;
                br_body.label = "header";
                body.instrs = {idx, gep, c7, st_arr, c1, add1, st_i, br_body};

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr c0e;
                c0e.op = hir::Op::Add;
                c0e.dest = 13;
                c0e.imm = 0;
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {13};
                exit.instrs = {c0e, ret};

                func.blocks = {entry, header, body, exit};

                hir::Module mod;
                mod.funcs.push_back(func);
                opt::PassManager pm;
                pm.runO1(mod);

                const hir::BasicBlock* entry_block = nullptr;
                const hir::BasicBlock* header_block = nullptr;
                const hir::BasicBlock* body_block = nullptr;
                for (const auto& block : mod.funcs[0].blocks) {
                    if (block.label == "entry") entry_block = &block;
                    if (block.label == "header") header_block = &block;
                    if (block.label == "body") body_block = &block;
                }
                if (!entry_block || !header_block || !body_block) return 1;

                bool saw_row_base_gep = false;
                for (const auto& instr : entry_block->instrs) {
                    if (instr.op == hir::Op::GEP && instr.args.size() == 2 &&
                        instr.args[0] == 3 && instr.args[1] == 4) {
                        saw_row_base_gep = true;
                    }
                }
                if (!saw_row_base_gep) return 2;

                int phi_count = 0;
                for (const auto& instr : header_block->instrs) {
                    if (instr.op == hir::Op::Phi) ++phi_count;
                }
                if (phi_count < 2) return 3;

                for (const auto& instr : body_block->instrs) {
                    if (instr.op == hir::Op::GEP && instr.args.size() == 2 &&
                        instr.args[0] == 3 && instr.args[1] == 8) {
                        return 4;
                    }
                }

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_runtime_stride_affine_gep_is_factored_into_row_base_and_address_phi(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();
                func.paramTypes = {common::Type{common::PrimType::Int, {4}}, common::intTy(), common::intTy()};
                func.paramRegs = {30, 31, 32};

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_j;
                alloca_j.op = hir::Op::Alloca;
                alloca_j.dest = 1;
                alloca_j.imm = 4;
                hir::Instr c0;
                c0.op = hir::Op::Add;
                c0.dest = 2;
                c0.imm = 0;
                c0.type = common::intTy();
                hir::Instr st_j0;
                st_j0.op = hir::Op::Store;
                st_j0.args = {1, 2};
                st_j0.type = common::intTy();
                hir::Instr row_offset;
                row_offset.op = hir::Op::Mul;
                row_offset.dest = 3;
                row_offset.args = {31, 32};
                row_offset.type = common::intTy();
                hir::Instr c4;
                c4.op = hir::Op::Add;
                c4.dest = 4;
                c4.imm = 4;
                c4.type = common::intTy();
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {alloca_j, c0, st_j0, row_offset, c4, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr load_j;
                load_j.op = hir::Op::Load;
                load_j.dest = 5;
                load_j.args = {1};
                load_j.type = common::intTy();
                hir::Instr lt;
                lt.op = hir::Op::ILt;
                lt.dest = 6;
                lt.args = {5, 4};
                lt.type = common::intTy();
                hir::Instr br_header;
                br_header.op = hir::Op::CondBr;
                br_header.args = {6};
                br_header.label = "body";
                br_header.strVal = "exit";
                header.instrs = {load_j, lt, br_header};

                hir::BasicBlock body;
                body.label = "body";
                hir::Instr idx;
                idx.op = hir::Op::Add;
                idx.dest = 7;
                idx.args = {3, 5};
                idx.type = common::intTy();
                hir::Instr gep;
                gep.op = hir::Op::GEP;
                gep.dest = 8;
                gep.args = {30, 7};
                gep.type = common::intTy();
                hir::Instr c7;
                c7.op = hir::Op::Add;
                c7.dest = 9;
                c7.imm = 7;
                c7.type = common::intTy();
                hir::Instr st_arr;
                st_arr.op = hir::Op::Store;
                st_arr.args = {8, 9};
                st_arr.type = common::intTy();
                hir::Instr c1;
                c1.op = hir::Op::Add;
                c1.dest = 10;
                c1.imm = 1;
                c1.type = common::intTy();
                hir::Instr add1;
                add1.op = hir::Op::Add;
                add1.dest = 11;
                add1.args = {5, 10};
                add1.type = common::intTy();
                hir::Instr st_j;
                st_j.op = hir::Op::Store;
                st_j.args = {1, 11};
                st_j.type = common::intTy();
                hir::Instr br_body;
                br_body.op = hir::Op::Br;
                br_body.label = "header";
                body.instrs = {idx, gep, c7, st_arr, c1, add1, st_j, br_body};

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                exit.instrs = {ret};

                func.blocks = {entry, header, body, exit};

                hir::Module mod;
                mod.funcs.push_back(func);
                opt::PassManager pm;
                pm.runO1(mod);

                const hir::BasicBlock* entry_block = nullptr;
                const hir::BasicBlock* header_block = nullptr;
                const hir::BasicBlock* body_block = nullptr;
                for (const auto& block : mod.funcs[0].blocks) {
                    if (block.label == "entry") entry_block = &block;
                    if (block.label == "header") header_block = &block;
                    if (block.label == "body") body_block = &block;
                }
                if (!entry_block || !header_block || !body_block) return 1;

                bool saw_row_base_gep = false;
                for (const auto& instr : entry_block->instrs) {
                    if (instr.op == hir::Op::GEP && instr.args.size() == 2 &&
                        instr.args[0] == 30 && instr.args[1] == 3) {
                        saw_row_base_gep = true;
                    }
                }
                if (!saw_row_base_gep) return 2;

                int phi_count = 0;
                for (const auto& instr : header_block->instrs) {
                    if (instr.op == hir::Op::Phi) ++phi_count;
                }
                if (phi_count < 2) return 3;

                for (const auto& instr : body_block->instrs) {
                    if (instr.op == hir::Op::GEP && instr.args.size() == 2 &&
                        instr.args[0] == 30 && instr.args[1] == 7) {
                        return 4;
                    }
                }

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_three_dimensional_affine_gep_is_factored_into_base_and_address_phi(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();
                func.paramTypes = {
                    common::Type{common::PrimType::Int, {4}},
                    common::intTy(),
                    common::intTy(),
                    common::intTy(),
                    common::intTy()
                };
                func.paramRegs = {40, 41, 42, 43, 44}; // base, i, j, plane, row

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_k;
                alloca_k.op = hir::Op::Alloca;
                alloca_k.dest = 1;
                alloca_k.imm = 4;
                hir::Instr c0;
                c0.op = hir::Op::Add;
                c0.dest = 2;
                c0.imm = 0;
                c0.type = common::intTy();
                hir::Instr st_k0;
                st_k0.op = hir::Op::Store;
                st_k0.args = {1, 2};
                st_k0.type = common::intTy();
                hir::Instr plane_offset;
                plane_offset.op = hir::Op::Mul;
                plane_offset.dest = 3;
                plane_offset.args = {41, 43};
                plane_offset.type = common::intTy();
                hir::Instr row_offset;
                row_offset.op = hir::Op::Mul;
                row_offset.dest = 4;
                row_offset.args = {42, 44};
                row_offset.type = common::intTy();
                hir::Instr outer_offset;
                outer_offset.op = hir::Op::Add;
                outer_offset.dest = 5;
                outer_offset.args = {3, 4};
                outer_offset.type = common::intTy();
                hir::Instr bound;
                bound.op = hir::Op::Add;
                bound.dest = 6;
                bound.imm = 4;
                bound.type = common::intTy();
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {alloca_k, c0, st_k0, plane_offset, row_offset, outer_offset, bound, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr load_k;
                load_k.op = hir::Op::Load;
                load_k.dest = 7;
                load_k.args = {1};
                load_k.type = common::intTy();
                hir::Instr lt;
                lt.op = hir::Op::ILt;
                lt.dest = 8;
                lt.args = {7, 6};
                lt.type = common::intTy();
                hir::Instr br_header;
                br_header.op = hir::Op::CondBr;
                br_header.args = {8};
                br_header.label = "body";
                br_header.strVal = "exit";
                header.instrs = {load_k, lt, br_header};

                hir::BasicBlock body;
                body.label = "body";
                hir::Instr idx;
                idx.op = hir::Op::Add;
                idx.dest = 9;
                idx.args = {5, 7};
                idx.type = common::intTy();
                hir::Instr gep;
                gep.op = hir::Op::GEP;
                gep.dest = 10;
                gep.args = {40, 9};
                gep.type = common::intTy();
                hir::Instr value;
                value.op = hir::Op::Add;
                value.dest = 11;
                value.imm = 7;
                value.type = common::intTy();
                hir::Instr st_arr;
                st_arr.op = hir::Op::Store;
                st_arr.args = {10, 11};
                st_arr.type = common::intTy();
                hir::Instr one;
                one.op = hir::Op::Add;
                one.dest = 12;
                one.imm = 1;
                one.type = common::intTy();
                hir::Instr next;
                next.op = hir::Op::Add;
                next.dest = 13;
                next.args = {7, 12};
                next.type = common::intTy();
                hir::Instr st_k;
                st_k.op = hir::Op::Store;
                st_k.args = {1, 13};
                st_k.type = common::intTy();
                hir::Instr br_body;
                br_body.op = hir::Op::Br;
                br_body.label = "header";
                body.instrs = {idx, gep, value, st_arr, one, next, st_k, br_body};

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                exit.instrs = {ret};

                func.blocks = {entry, header, body, exit};

                hir::Module mod;
                mod.funcs.push_back(func);
                opt::PassManager pm;
                pm.runO1(mod);

                const hir::BasicBlock* entry_block = nullptr;
                const hir::BasicBlock* header_block = nullptr;
                const hir::BasicBlock* body_block = nullptr;
                for (const auto& block : mod.funcs[0].blocks) {
                    if (block.label == "entry") entry_block = &block;
                    if (block.label == "header") header_block = &block;
                    if (block.label == "body") body_block = &block;
                }
                if (!entry_block || !header_block || !body_block) return 1;

                bool saw_outer_base_gep = false;
                for (const auto& instr : entry_block->instrs) {
                    if (instr.op == hir::Op::GEP && instr.args.size() == 2 &&
                        instr.args[0] == 40 && instr.args[1] == 5) {
                        saw_outer_base_gep = true;
                    }
                }
                if (!saw_outer_base_gep) return 2;

                int phi_count = 0;
                for (const auto& instr : header_block->instrs) {
                    if (instr.op == hir::Op::Phi) ++phi_count;
                }
                if (phi_count < 2) return 3;

                for (const auto& instr : body_block->instrs) {
                    if (instr.op == hir::Op::GEP && instr.args.size() == 2 &&
                        instr.args[0] == 40 && instr.args[1] == 9) {
                        return 4;
                    }
                }

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_affine_linear_gep_strength_reduction_preserves_runtime(self):
        source = """
        int update_row(int n, int a[]) {
          int row = 2;
          int col = 0;
          while (col < n) {
            a[row * n + col] = a[row * n + col] + 1;
            col = col + 1;
          }
          return a[row * n] + a[row * n + n - 1];
        }

        int main() {
          int n = 4;
          int arr[16];
          int i = 0;
          while (i < 16) {
            arr[i] = i;
            i = i + 1;
          }
          putint(update_row(n, arr));
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, ""), "21\n")

    def test_linear_gep_reduction_saturates_across_multiple_loops(self):
        output = run_full_pipeline_analysis_harness(
            r'''
            #include <iostream>
            #include <string>
            #include "frontend/lexer.h"
            #include "frontend/parser.h"
            #include "frontend/sema.h"
            #include "hir/hir_builder.h"
            #include "opt/pass_manager.h"

            static const hir::Instr* find_def(const hir::Function& func, int reg) {
                for (const auto& block : func.blocks) {
                    for (const auto& instr : block.instrs) {
                        if (instr.dest == reg) return &instr;
                    }
                }
                return nullptr;
            }

            int main() {
                std::string src = R"SY(
                int arr[16];

                int main() {
                  int i = 0;
                  while (i < 4) {
                    arr[i] = 1;
                    i = i + 1;
                  }
                  i = 0;
                  while (i < 4) {
                    arr[i] = 2;
                    i = i + 1;
                  }
                  i = 0;
                  while (i < 4) {
                    arr[i] = 3;
                    i = i + 1;
                  }
                  return 0;
                }
                )SY";

                lexer::Lexer lex(src);
                parser::Parser par(lex);
                auto ast = par.parse();
                sema::SemAnalyzer sema;
                sema.analyze(ast);
                hir::Builder builder;
                auto mod = builder.build(ast);

                opt::PassManager pm;
                pm.runO1(mod);

                const auto& func = mod.funcs[0];
                int direct_global_base_geps = 0;
                for (const auto& block : func.blocks) {
                    for (const auto& instr : block.instrs) {
                        if (instr.op != hir::Op::GEP || instr.args.size() != 2) continue;
                        const auto* base = find_def(func, instr.args[0]);
                        if (base && base->op == hir::Op::GlobalAddr) {
                            ++direct_global_base_geps;
                        }
                    }
                }
                if (direct_global_base_geps != 0) {
                    std::cerr << "remaining_direct_global_base_geps=" << direct_global_base_geps << "\n";
                    return 1;
                }

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_single_use_gep_store_does_not_spill_address_to_stack(self):
        source = """
        int arr[16];

        int main() {
          int i = getint();
          arr[i] = i + 3;
          putint(i);
          putch(10);
          return 0;
        }
        """

        asm = compile_to_asm(source)

        self.assertLessEqual(asm.count("\tstr x8, [x17]\n"), 1)

    def test_single_use_gep_store_fusion_preserves_runtime(self):
        source = """
        int arr[8];

        int main() {
          int i = 0;
          while (i < 8) {
            arr[i] = i * 2;
            i = i + 1;
          }
          int sum = 0;
          i = 0;
          while (i < 8) {
            sum = sum + arr[i];
            i = i + 1;
          }
          putint(sum);
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, ""), "56\n")

    def test_single_use_gep_load_does_not_spill_address_to_stack(self):
        source = """
        int arr[16] = {0, 1, 2, 3, 4, 5, 6, 7};

        int main() {
          int i = getint();
          int v = arr[i];
          putint(v);
          putch(10);
          return 0;
        }
        """

        asm = compile_to_asm(source)

        self.assertLessEqual(asm.count("\tstr x8, [x17]\n"), 1)

    def test_single_use_gep_load_fusion_preserves_runtime(self):
        source = """
        int arr[8];

        int main() {
          int i = 0;
          while (i < 8) {
            arr[i] = i + 1;
            i = i + 1;
          }
          int sum = 0;
          i = 0;
          while (i < 8) {
            sum = sum + arr[i];
            i = i + 1;
          }
          putint(sum);
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, ""), "36\n")

    def test_direct_gep_memory_uses_scaled_register_offset(self):
        source = """
        int arr[16];

        int main() {
          int i = getint();
          arr[i] = i + 5;
          int v = arr[i];
          putint(v);
          putch(10);
          return 0;
        }
        """

        asm = compile_to_asm(source)

        self.assertIn("[x9,w10,uxtw #2]", asm)
        self.assertNotIn("\tlsl w10, w10, #2\n", asm)

    def test_const_index_gep_load_uses_immediate_offset(self):
        source = """
        int arr[16] = {0, 1, 2, 3, 4, 5};

        int main() {
          int v = arr[5];
          putint(v);
          putch(10);
          return 0;
        }
        """

        asm = compile_to_asm(source)

        self.assertIn("\tldr w8, [x9,#20]\n", asm)
        self.assertNotIn("[x9,w10,uxtw #2]", asm)

    def test_const_index_gep_store_uses_immediate_offset(self):
        source = """
        int arr[16];

        int main() {
          arr[5] = 42;
          putint(arr[5]);
          putch(10);
          return 0;
        }
        """

        asm = compile_to_asm(source)

        self.assertIn("\tstr w8, [x9,#20]\n", asm)

    def test_const_index_gep_immediate_offset_preserves_runtime(self):
        source = """
        int arr[16] = {0, 1, 2, 3, 4, 5};

        int main() {
          arr[5] = arr[5] + 37;
          putint(arr[5]);
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, ""), "42\n")

    def test_large_const_row_gep_falls_back_when_add_immediate_cannot_encode(self):
        source = """
        int arr[5000][2];

        int main() {
          arr[4095][1] = 7;
          putint(arr[4095][1]);
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, ""), "7\n")

    def test_zero_gep_store_uses_zero_register_scaled_offset(self):
        source = """
        int arr[16];

        int main() {
          int i = getint();
          arr[i] = 0;
          putint(i);
          putch(10);
          return 0;
        }
        """

        asm = compile_to_asm(source)

        self.assertIn("\tstr wzr, [x9,w10,uxtw #2]\n", asm)

    def test_scaled_gep_memory_lowering_preserves_runtime(self):
        source = """
        int arr[16];

        int main() {
          int i = getint();
          int j = getint();
          arr[i] = i + 7;
          arr[j] = arr[i] + j;
          putint(arr[j]);
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, "3\n9\n"), "19\n")

    def test_rmw_gep_address_is_split_for_direct_load_store_lowering(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();

                hir::BasicBlock entry;
                entry.label = "entry";

                hir::Instr ga;
                ga.op = hir::Op::GlobalAddr;
                ga.dest = 1;
                ga.strVal = "arr";

                hir::Instr idx;
                idx.op = hir::Op::Add;
                idx.dest = 2;
                idx.imm = 3;
                idx.type = common::intTy();

                hir::Instr gep;
                gep.op = hir::Op::GEP;
                gep.dest = 3;
                gep.args = {1, 2};
                gep.type = common::ptrTy();

                hir::Instr load;
                load.op = hir::Op::Load;
                load.dest = 4;
                load.args = {3};
                load.type = common::intTy();

                hir::Instr one;
                one.op = hir::Op::Add;
                one.dest = 5;
                one.imm = 1;
                one.type = common::intTy();

                hir::Instr add;
                add.op = hir::Op::Add;
                add.dest = 6;
                add.args = {4, 5};
                add.type = common::intTy();

                hir::Instr store;
                store.op = hir::Op::Store;
                store.args = {3, 6};
                store.type = common::intTy();

                hir::Instr zero;
                zero.op = hir::Op::Add;
                zero.dest = 7;
                zero.imm = 0;
                zero.type = common::intTy();

                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {7};

                entry.instrs = {ga, idx, gep, load, one, add, store, zero, ret};
                func.blocks = {entry};

                hir::Module mod;
                mod.funcs.push_back(func);
                opt::PassManager pm;
                pm.runO1(mod);

                const auto& block = mod.funcs[0].blocks[0];
                int gep_count = 0;
                int load_addr = -1;
                int store_addr = -1;
                for (const auto& instr : block.instrs) {
                    if (instr.op == hir::Op::GEP && instr.args.size() == 2 &&
                        instr.args[0] == 1 && instr.args[1] == 2) {
                        gep_count++;
                    }
                    if (instr.op == hir::Op::Load && instr.args.size() == 1) load_addr = instr.args[0];
                    if (instr.op == hir::Op::Store && instr.args.size() == 2) store_addr = instr.args[0];
                }

                if (gep_count < 2) return 1;
                if (load_addr <= 0 || store_addr <= 0 || load_addr == store_addr) return 2;
                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_block_local_store_then_load_same_address_is_forwarded(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();

                hir::BasicBlock entry;
                entry.label = "entry";

                hir::Instr ga;
                ga.op = hir::Op::GlobalAddr;
                ga.dest = 1;
                ga.strVal = "arr";

                hir::Instr idx;
                idx.op = hir::Op::Add;
                idx.dest = 2;
                idx.imm = 3;
                idx.type = common::intTy();

                hir::Instr gep;
                gep.op = hir::Op::GEP;
                gep.dest = 3;
                gep.args = {1, 2};
                gep.type = common::ptrTy();

                hir::Instr zero;
                zero.op = hir::Op::Add;
                zero.dest = 4;
                zero.imm = 0;
                zero.type = common::intTy();

                hir::Instr store_zero;
                store_zero.op = hir::Op::Store;
                store_zero.args = {3, 4};
                store_zero.type = common::intTy();

                hir::Instr load;
                load.op = hir::Op::Load;
                load.dest = 5;
                load.args = {3};
                load.type = common::intTy();

                hir::Instr seven;
                seven.op = hir::Op::Add;
                seven.dest = 6;
                seven.imm = 7;
                seven.type = common::intTy();

                hir::Instr add;
                add.op = hir::Op::Add;
                add.dest = 7;
                add.args = {5, 6};
                add.type = common::intTy();

                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {7};

                entry.instrs = {ga, idx, gep, zero, store_zero, load, seven, add, ret};
                func.blocks = {entry};

                hir::Module mod;
                mod.funcs.push_back(func);
                opt::PassManager pm;
                pm.runO1(mod);

                const auto& block = mod.funcs[0].blocks[0];
                for (const auto& instr : block.instrs) {
                    if (instr.op == hir::Op::Load && instr.args.size() == 1 && instr.args[0] == 3)
                        return 1;
                }

                if (block.instrs.empty() || block.instrs.back().op != hir::Op::Ret ||
                    block.instrs.back().args.size() != 1) {
                    return 2;
                }
                int ret_reg = block.instrs.back().args[0];
                for (const auto& instr : block.instrs) {
                    if (instr.dest == ret_reg && instr.op == hir::Op::Add &&
                        instr.args.empty() && instr.imm == 7) {
                        std::cout << "ok\n";
                        return 0;
                    }
                }
                return 3;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_multiuse_gep_memory_ops_are_localized_after_store_load_forwarding(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include <unordered_map>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();

                hir::BasicBlock entry;
                entry.label = "entry";

                hir::Instr ga;
                ga.op = hir::Op::GlobalAddr;
                ga.dest = 1;
                ga.strVal = "arr";

                hir::Instr idx;
                idx.op = hir::Op::Add;
                idx.dest = 2;
                idx.imm = 3;
                idx.type = common::intTy();

                hir::Instr gep;
                gep.op = hir::Op::GEP;
                gep.dest = 3;
                gep.args = {1, 2};
                gep.type = common::ptrTy();

                hir::Instr zero;
                zero.op = hir::Op::Add;
                zero.dest = 4;
                zero.imm = 0;
                zero.type = common::intTy();

                hir::Instr store_zero;
                store_zero.op = hir::Op::Store;
                store_zero.args = {3, 4};
                store_zero.type = common::intTy();

                hir::Instr load;
                load.op = hir::Op::Load;
                load.dest = 5;
                load.args = {3};
                load.type = common::intTy();

                hir::Instr seven;
                seven.op = hir::Op::Add;
                seven.dest = 6;
                seven.imm = 7;
                seven.type = common::intTy();

                hir::Instr add;
                add.op = hir::Op::Add;
                add.dest = 7;
                add.args = {5, 6};
                add.type = common::intTy();

                hir::Instr store_final;
                store_final.op = hir::Op::Store;
                store_final.args = {3, 7};
                store_final.type = common::intTy();

                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {7};

                entry.instrs = {ga, idx, gep, zero, store_zero, load, seven, add, store_final, ret};
                func.blocks = {entry};

                hir::Module mod;
                mod.funcs.push_back(func);
                opt::PassManager pm;
                pm.runO1(mod);

                const auto& block = mod.funcs[0].blocks[0];
                std::unordered_map<int, int> gep_uses;
                int gep_count = 0;
                for (const auto& instr : block.instrs) {
                    if (instr.op == hir::Op::GEP) gep_count++;
                    for (int arg : instr.args) gep_uses[arg]++;
                    if (instr.op == hir::Op::Load && instr.args.size() == 1 && instr.args[0] == 3)
                        return 1;
                }

                if (gep_count < 2) return 2;
                for (const auto& instr : block.instrs) {
                    if (instr.op == hir::Op::GEP && instr.dest > 0 && gep_uses[instr.dest] > 1)
                        return 3;
                }
                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_rmw_address_split_and_store_load_forwarding_preserve_runtime(self):
        source = """
        int arr[8];

        int main() {
          int i = 0;
          while (i < 8) {
            arr[i] = 0;
            arr[i] = arr[i] + i + 1;
            i = i + 1;
          }
          int sum = 0;
          i = 0;
          while (i < 8) {
            sum = sum + arr[i];
            i = i + 1;
          }
          putint(sum);
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, ""), "36\n")

    def test_loop_local_exact_address_rmw_is_promoted_to_scalar_accumulator(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();
                func.paramTypes = {common::Type{common::PrimType::Int, {4}}, common::intTy()};
                func.paramRegs = {30, 31}; // base, addend

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_i;
                alloca_i.op = hir::Op::Alloca;
                alloca_i.dest = 1;
                alloca_i.imm = 4;
                hir::Instr c0;
                c0.op = hir::Op::Add;
                c0.dest = 2;
                c0.imm = 0;
                c0.type = common::intTy();
                hir::Instr st_i0;
                st_i0.op = hir::Op::Store;
                st_i0.args = {1, 2};
                st_i0.type = common::intTy();
                hir::Instr idx0;
                idx0.op = hir::Op::Add;
                idx0.dest = 3;
                idx0.imm = 0;
                idx0.type = common::intTy();
                hir::Instr addr0;
                addr0.op = hir::Op::GEP;
                addr0.dest = 4;
                addr0.args = {30, 3};
                addr0.type = common::ptrTy();
                hir::Instr initial;
                initial.op = hir::Op::Load;
                initial.dest = 5;
                initial.args = {4};
                initial.type = common::intTy();
                hir::Instr bound;
                bound.op = hir::Op::Add;
                bound.dest = 6;
                bound.imm = 4;
                bound.type = common::intTy();
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {alloca_i, c0, st_i0, idx0, addr0, initial, bound, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr load_i;
                load_i.op = hir::Op::Load;
                load_i.dest = 7;
                load_i.args = {1};
                load_i.type = common::intTy();
                hir::Instr lt;
                lt.op = hir::Op::ILt;
                lt.dest = 8;
                lt.args = {7, 6};
                lt.type = common::intTy();
                hir::Instr br_header;
                br_header.op = hir::Op::CondBr;
                br_header.args = {8};
                br_header.label = "body";
                br_header.strVal = "exit";
                header.instrs = {load_i, lt, br_header};

                hir::BasicBlock body;
                body.label = "body";
                hir::Instr addr;
                addr.op = hir::Op::GEP;
                addr.dest = 9;
                addr.args = {30, 3};
                addr.type = common::ptrTy();
                hir::Instr load_acc;
                load_acc.op = hir::Op::Load;
                load_acc.dest = 10;
                load_acc.args = {9};
                load_acc.type = common::intTy();
                hir::Instr add_acc;
                add_acc.op = hir::Op::Add;
                add_acc.dest = 11;
                add_acc.args = {10, 31};
                add_acc.type = common::intTy();
                hir::Instr store_acc;
                store_acc.op = hir::Op::Store;
                store_acc.args = {9, 11};
                store_acc.type = common::intTy();
                hir::Instr one;
                one.op = hir::Op::Add;
                one.dest = 12;
                one.imm = 1;
                one.type = common::intTy();
                hir::Instr next;
                next.op = hir::Op::Add;
                next.dest = 13;
                next.args = {7, 12};
                next.type = common::intTy();
                hir::Instr st_i;
                st_i.op = hir::Op::Store;
                st_i.args = {1, 13};
                st_i.type = common::intTy();
                hir::Instr br_body;
                br_body.op = hir::Op::Br;
                br_body.label = "header";
                body.instrs = {addr, load_acc, add_acc, store_acc, one, next, st_i, br_body};

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                exit.instrs = {ret};

                func.blocks = {entry, header, body, exit};

                hir::Module mod;
                mod.funcs.push_back(func);
                opt::PassManager pm;
                pm.runO1(mod);

                const hir::BasicBlock* header_block = nullptr;
                const hir::BasicBlock* body_block = nullptr;
                const hir::BasicBlock* exit_block = nullptr;
                for (const auto& block : mod.funcs[0].blocks) {
                    if (block.label == "header") header_block = &block;
                    if (block.label == "body") body_block = &block;
                    if (block.label == "exit") exit_block = &block;
                }
                if (!header_block || !body_block || !exit_block) return 1;

                int phi_count = 0;
                for (const auto& instr : header_block->instrs) {
                    if (instr.op == hir::Op::Phi) ++phi_count;
                }
                if (phi_count < 2) return 2;

                for (const auto& instr : body_block->instrs) {
                    if (instr.op == hir::Op::Load && instr.args.size() == 1 && instr.args[0] == 9)
                        return 3;
                    if (instr.op == hir::Op::Store && instr.args.size() == 2 && instr.args[0] == 9)
                        return 4;
                }

                bool saw_final_store = false;
                for (const auto& instr : exit_block->instrs) {
                    if (instr.op == hir::Op::Store && instr.args.size() == 2) saw_final_store = true;
                }
                if (!saw_final_store) return 5;

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_loop_local_exact_address_rmw_uses_preheader_store_as_initial_value(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();
                func.paramTypes = {common::Type{common::PrimType::Int, {4}}, common::intTy()};
                func.paramRegs = {30, 31};

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_i;
                alloca_i.op = hir::Op::Alloca;
                alloca_i.dest = 1;
                alloca_i.imm = 4;
                hir::Instr c0;
                c0.op = hir::Op::Add;
                c0.dest = 2;
                c0.imm = 0;
                c0.type = common::intTy();
                hir::Instr st_i0;
                st_i0.op = hir::Op::Store;
                st_i0.args = {1, 2};
                st_i0.type = common::intTy();
                hir::Instr idx0;
                idx0.op = hir::Op::Add;
                idx0.dest = 3;
                idx0.imm = 0;
                idx0.type = common::intTy();
                hir::Instr addr0;
                addr0.op = hir::Op::GEP;
                addr0.dest = 4;
                addr0.args = {30, 3};
                addr0.type = common::ptrTy();
                hir::Instr zero_store;
                zero_store.op = hir::Op::Store;
                zero_store.args = {4, 2};
                zero_store.type = common::intTy();
                hir::Instr bound;
                bound.op = hir::Op::Add;
                bound.dest = 6;
                bound.imm = 4;
                bound.type = common::intTy();
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {alloca_i, c0, st_i0, idx0, addr0, zero_store, bound, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr load_i;
                load_i.op = hir::Op::Load;
                load_i.dest = 7;
                load_i.args = {1};
                load_i.type = common::intTy();
                hir::Instr lt;
                lt.op = hir::Op::ILt;
                lt.dest = 8;
                lt.args = {7, 6};
                lt.type = common::intTy();
                hir::Instr br_header;
                br_header.op = hir::Op::CondBr;
                br_header.args = {8};
                br_header.label = "body";
                br_header.strVal = "exit";
                header.instrs = {load_i, lt, br_header};

                hir::BasicBlock body;
                body.label = "body";
                hir::Instr addr;
                addr.op = hir::Op::GEP;
                addr.dest = 9;
                addr.args = {30, 3};
                addr.type = common::ptrTy();
                hir::Instr load_acc;
                load_acc.op = hir::Op::Load;
                load_acc.dest = 10;
                load_acc.args = {9};
                load_acc.type = common::intTy();
                hir::Instr add_acc;
                add_acc.op = hir::Op::Add;
                add_acc.dest = 11;
                add_acc.args = {10, 31};
                add_acc.type = common::intTy();
                hir::Instr store_acc;
                store_acc.op = hir::Op::Store;
                store_acc.args = {9, 11};
                store_acc.type = common::intTy();
                hir::Instr one;
                one.op = hir::Op::Add;
                one.dest = 12;
                one.imm = 1;
                one.type = common::intTy();
                hir::Instr next;
                next.op = hir::Op::Add;
                next.dest = 13;
                next.args = {7, 12};
                next.type = common::intTy();
                hir::Instr st_i;
                st_i.op = hir::Op::Store;
                st_i.args = {1, 13};
                st_i.type = common::intTy();
                hir::Instr br_body;
                br_body.op = hir::Op::Br;
                br_body.label = "header";
                body.instrs = {addr, load_acc, add_acc, store_acc, one, next, st_i, br_body};

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                exit.instrs = {ret};

                func.blocks = {entry, header, body, exit};

                hir::Module mod;
                mod.funcs.push_back(func);
                opt::PassManager pm;
                pm.runO1(mod);

                const hir::BasicBlock* header_block = nullptr;
                const hir::BasicBlock* body_block = nullptr;
                const hir::BasicBlock* exit_block = nullptr;
                for (const auto& block : mod.funcs[0].blocks) {
                    if (block.label == "header") header_block = &block;
                    if (block.label == "body") body_block = &block;
                    if (block.label == "exit") exit_block = &block;
                }
                if (!header_block || !body_block || !exit_block) return 1;

                int phi_count = 0;
                for (const auto& instr : header_block->instrs) {
                    if (instr.op == hir::Op::Phi) ++phi_count;
                }
                if (phi_count < 2) return 2;

                for (const auto& instr : body_block->instrs) {
                    if (instr.op == hir::Op::Load && instr.args.size() == 1 && instr.args[0] == 9)
                        return 3;
                    if (instr.op == hir::Op::Store && instr.args.size() == 2 && instr.args[0] == 9)
                        return 4;
                }

                bool saw_final_store = false;
                for (const auto& instr : exit_block->instrs) {
                    if (instr.op == hir::Op::Store && instr.args.size() == 2) saw_final_store = true;
                }
                if (!saw_final_store) return 5;

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_loop_local_rmw_with_extra_store_is_not_promoted(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();
                func.paramTypes = {
                    common::Type{common::PrimType::Int, {4}},
                    common::Type{common::PrimType::Int, {4}},
                    common::intTy()
                };
                func.paramRegs = {30, 31, 32};

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_i;
                alloca_i.op = hir::Op::Alloca;
                alloca_i.dest = 1;
                alloca_i.imm = 4;
                hir::Instr c0;
                c0.op = hir::Op::Add;
                c0.dest = 2;
                c0.imm = 0;
                c0.type = common::intTy();
                hir::Instr st_i0;
                st_i0.op = hir::Op::Store;
                st_i0.args = {1, 2};
                st_i0.type = common::intTy();
                hir::Instr idx0;
                idx0.op = hir::Op::Add;
                idx0.dest = 3;
                idx0.imm = 0;
                idx0.type = common::intTy();
                hir::Instr addr0;
                addr0.op = hir::Op::GEP;
                addr0.dest = 4;
                addr0.args = {30, 3};
                addr0.type = common::ptrTy();
                hir::Instr initial;
                initial.op = hir::Op::Load;
                initial.dest = 5;
                initial.args = {4};
                initial.type = common::intTy();
                hir::Instr bound;
                bound.op = hir::Op::Add;
                bound.dest = 6;
                bound.imm = 4;
                bound.type = common::intTy();
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {alloca_i, c0, st_i0, idx0, addr0, initial, bound, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr load_i;
                load_i.op = hir::Op::Load;
                load_i.dest = 7;
                load_i.args = {1};
                load_i.type = common::intTy();
                hir::Instr lt;
                lt.op = hir::Op::ILt;
                lt.dest = 8;
                lt.args = {7, 6};
                lt.type = common::intTy();
                hir::Instr br_header;
                br_header.op = hir::Op::CondBr;
                br_header.args = {8};
                br_header.label = "body";
                br_header.strVal = "exit";
                header.instrs = {load_i, lt, br_header};

                hir::BasicBlock body;
                body.label = "body";
                hir::Instr addr;
                addr.op = hir::Op::GEP;
                addr.dest = 9;
                addr.args = {30, 3};
                addr.type = common::ptrTy();
                hir::Instr load_acc;
                load_acc.op = hir::Op::Load;
                load_acc.dest = 10;
                load_acc.args = {9};
                load_acc.type = common::intTy();
                hir::Instr add_acc;
                add_acc.op = hir::Op::Add;
                add_acc.dest = 11;
                add_acc.args = {10, 32};
                add_acc.type = common::intTy();
                hir::Instr store_acc;
                store_acc.op = hir::Op::Store;
                store_acc.args = {9, 11};
                store_acc.type = common::intTy();
                hir::Instr other_addr;
                other_addr.op = hir::Op::GEP;
                other_addr.dest = 12;
                other_addr.args = {31, 3};
                other_addr.type = common::ptrTy();
                hir::Instr other_store;
                other_store.op = hir::Op::Store;
                other_store.args = {12, 11};
                other_store.type = common::intTy();
                hir::Instr one;
                one.op = hir::Op::Add;
                one.dest = 13;
                one.imm = 1;
                one.type = common::intTy();
                hir::Instr next;
                next.op = hir::Op::Add;
                next.dest = 14;
                next.args = {7, 13};
                next.type = common::intTy();
                hir::Instr st_i;
                st_i.op = hir::Op::Store;
                st_i.args = {1, 14};
                st_i.type = common::intTy();
                hir::Instr br_body;
                br_body.op = hir::Op::Br;
                br_body.label = "header";
                body.instrs = {
                    addr, load_acc, add_acc, store_acc, other_addr, other_store, one, next, st_i, br_body
                };

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                exit.instrs = {ret};

                func.blocks = {entry, header, body, exit};

                hir::Module mod;
                mod.funcs.push_back(func);
                opt::PassManager pm;
                pm.runO1(mod);

                const hir::BasicBlock* body_block = nullptr;
                const hir::BasicBlock* exit_block = nullptr;
                for (const auto& block : mod.funcs[0].blocks) {
                    if (block.label == "body") body_block = &block;
                    if (block.label == "exit") exit_block = &block;
                }
                if (!body_block || !exit_block) return 1;

                bool saw_body_load = false;
                bool saw_body_store = false;
                for (const auto& instr : body_block->instrs) {
                    if (instr.op == hir::Op::Load) saw_body_load = true;
                    if (instr.op == hir::Op::Store) saw_body_store = true;
                }
                if (!saw_body_load || !saw_body_store) return 2;

                for (const auto& instr : exit_block->instrs) {
                    if (instr.op == hir::Op::Store) return 3;
                }

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_fixed_trip_byte_pattern_fill_loop_becomes_memset(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();
                func.paramTypes = {common::Type{common::PrimType::Int, {8}}};
                func.paramRegs = {30};

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr c0;
                c0.op = hir::Op::Add;
                c0.dest = 1;
                c0.imm = 0;
                c0.type = common::intTy();
                hir::Instr c8;
                c8.op = hir::Op::Add;
                c8.dest = 2;
                c8.imm = 8;
                c8.type = common::intTy();
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {c0, c8, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr phi;
                phi.op = hir::Op::Phi;
                phi.dest = 3;
                phi.args = {1, 8};
                phi.phi_labels = {"entry", "body"};
                phi.type = common::intTy();
                hir::Instr lt;
                lt.op = hir::Op::ILt;
                lt.dest = 4;
                lt.args = {3, 2};
                lt.type = common::intTy();
                hir::Instr br_header;
                br_header.op = hir::Op::CondBr;
                br_header.args = {4};
                br_header.label = "body";
                br_header.strVal = "exit";
                header.instrs = {phi, lt, br_header};

                hir::BasicBlock body;
                body.label = "body";
                hir::Instr addr;
                addr.op = hir::Op::GEP;
                addr.dest = 5;
                addr.args = {30, 3};
                addr.type = common::ptrTy();
                hir::Instr minus_one;
                minus_one.op = hir::Op::Add;
                minus_one.dest = 6;
                minus_one.imm = -1;
                minus_one.type = common::intTy();
                hir::Instr store;
                store.op = hir::Op::Store;
                store.args = {5, 6};
                store.type = common::intTy();
                hir::Instr one;
                one.op = hir::Op::Add;
                one.dest = 7;
                one.imm = 1;
                one.type = common::intTy();
                hir::Instr next;
                next.op = hir::Op::Add;
                next.dest = 8;
                next.args = {3, 7};
                next.type = common::intTy();
                hir::Instr br_body;
                br_body.op = hir::Op::Br;
                br_body.label = "header";
                body.instrs = {addr, minus_one, store, one, next, br_body};

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                exit.instrs = {ret};

                func.blocks = {entry, header, body, exit};

                hir::Module mod;
                mod.funcs.push_back(func);
                opt::PassManager pm;
                pm.runO1(mod);

                bool saw_memset = false;
                bool header_branches_to_exit = false;
                for (const auto& block : mod.funcs[0].blocks) {
                    for (const auto& instr : block.instrs) {
                        if (instr.op == hir::Op::MemSet && instr.args.size() == 3) {
                            int32_t fill_byte = -1;
                            if (!instr.args.empty()) saw_memset = true;
                        }
                    }
                    if (block.label == "entry" && !block.instrs.empty()) {
                        const auto& tail = block.instrs.back();
                        header_branches_to_exit = tail.op == hir::Op::Br && tail.label == "exit";
                    }
                }
                if (!saw_memset) return 1;
                if (!header_branches_to_exit) return 2;
                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_byte_pattern_fill_memset_preserves_runtime(self):
        source = """
        int a[8];

        int main() {
          int i = 0;
          while (i < 8) {
            a[i] = -1;
            i = i + 1;
          }
          putint(a[0]);
          putch(32);
          putint(a[7]);
          putch(10);
          return 0;
        }
        """

        asm = compile_to_asm(source)
        self.assertIn("\tbl memset\n", asm)
        self.assertEqual(compile_and_run(source, ""), "-1 -1\n")

    def test_non_byte_pattern_fill_loop_is_not_rewritten_to_memset(self):
        source = """
        int a[8];

        int main() {
          int i = 0;
          while (i < 8) {
            a[i] = 16909060;
            i = i + 1;
          }
          putint(a[0]);
          putch(32);
          putint(a[7]);
          putch(10);
          return 0;
        }
        """

        asm = compile_to_asm(source)
        self.assertNotIn("\tbl memset\n", asm)
        self.assertEqual(compile_and_run(source, ""), "16909060 16909060\n")

    def test_branch_inverted_forward_guard_linear_gep_is_strength_reduced_into_address_phi(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr c1;
                c1.op = hir::Op::Add;
                c1.dest = 1;
                c1.imm = 1;
                hir::Instr ga;
                ga.op = hir::Op::GlobalAddr;
                ga.dest = 2;
                ga.strVal = "arr";
                hir::Instr c2;
                c2.op = hir::Op::Add;
                c2.dest = 3;
                c2.imm = 2;
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {c1, ga, c2, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr index_phi;
                index_phi.op = hir::Op::Phi;
                index_phi.dest = 4;
                index_phi.type = common::intTy();
                index_phi.args = {1, 9};
                index_phi.phi_labels = {"entry", "body"};
                hir::Instr c9;
                c9.op = hir::Op::Add;
                c9.dest = 5;
                c9.imm = 9;
                hir::Instr ge;
                ge.op = hir::Op::IGe;
                ge.dest = 6;
                ge.args = {4, 5};
                ge.type = common::intTy();
                hir::Instr cond_loop;
                cond_loop.op = hir::Op::CondBr;
                cond_loop.args = {6};
                cond_loop.label = "exit";
                cond_loop.strVal = "body";
                header.instrs = {index_phi, c9, ge, cond_loop};

                hir::BasicBlock body;
                body.label = "body";
                hir::Instr gep;
                gep.op = hir::Op::GEP;
                gep.dest = 7;
                gep.args = {2, 4};
                gep.type = common::intTy();
                hir::Instr c5;
                c5.op = hir::Op::Add;
                c5.dest = 8;
                c5.imm = 5;
                hir::Instr st_arr;
                st_arr.op = hir::Op::Store;
                st_arr.args = {7, 8};
                st_arr.type = common::intTy();
                hir::Instr add2;
                add2.op = hir::Op::Add;
                add2.dest = 9;
                add2.args = {4, 3};
                add2.type = common::intTy();
                hir::Instr br_body;
                br_body.op = hir::Op::Br;
                br_body.label = "header";
                body.instrs = {gep, c5, st_arr, add2, br_body};

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr c0e;
                c0e.op = hir::Op::Add;
                c0e.dest = 10;
                c0e.imm = 0;
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {10};
                exit.instrs = {c0e, ret};

                func.blocks = {entry, header, body, exit};

                hir::Module mod;
                mod.funcs.push_back(func);
                opt::PassManager pm;
                pm.runO1(mod);

                const auto& optimized = mod.funcs[0];
                const hir::BasicBlock* header_block = nullptr;
                const hir::BasicBlock* body_block = nullptr;
                for (const auto& block : optimized.blocks) {
                    if (block.label == "header") header_block = &block;
                    if (block.label == "body") body_block = &block;
                }
                if (!header_block || !body_block) return 1;

                int phi_count = 0;
                for (const auto& instr : header_block->instrs) {
                    if (instr.op == hir::Op::Phi) phi_count++;
                }
                if (phi_count < 2) return 2;

                for (const auto& instr : body_block->instrs) {
                    if (instr.op == hir::Op::GEP && instr.args.size() == 2 &&
                        instr.args[0] == 2 && instr.args[1] == 4) {
                        return 3;
                    }
                }

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_negated_forward_guard_strength_reduction_preserves_runtime(self):
        source = """
        int arr[10];

        int main() {
          int i;
          i = 1;
          while (!(i >= 9)) {
            arr[i] = 5;
            i = i + 2;
          }
          putint(arr[1]);
          putch(32);
          putint(arr[2]);
          putch(32);
          putint(arr[7]);
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, ""), "5 0 5\n")

    def test_preheader_bound_copy_linear_gep_is_strength_reduced_into_address_phi(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr c1;
                c1.op = hir::Op::Add;
                c1.dest = 1;
                c1.imm = 1;
                hir::Instr ga;
                ga.op = hir::Op::GlobalAddr;
                ga.dest = 2;
                ga.strVal = "arr";
                hir::Instr c2;
                c2.op = hir::Op::Add;
                c2.dest = 3;
                c2.imm = 2;
                hir::Instr c9;
                c9.op = hir::Op::Add;
                c9.dest = 4;
                c9.imm = 9;
                hir::Instr copy9;
                copy9.op = hir::Op::Copy;
                copy9.dest = 5;
                copy9.args = {4};
                copy9.type = common::intTy();
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {c1, ga, c2, c9, copy9, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr index_phi;
                index_phi.op = hir::Op::Phi;
                index_phi.dest = 6;
                index_phi.type = common::intTy();
                index_phi.args = {1, 11};
                index_phi.phi_labels = {"entry", "body"};
                hir::Instr lt;
                lt.op = hir::Op::ILt;
                lt.dest = 7;
                lt.args = {6, 5};
                lt.type = common::intTy();
                hir::Instr cond_loop;
                cond_loop.op = hir::Op::CondBr;
                cond_loop.args = {7};
                cond_loop.label = "body";
                cond_loop.strVal = "exit";
                header.instrs = {index_phi, lt, cond_loop};

                hir::BasicBlock body;
                body.label = "body";
                hir::Instr gep;
                gep.op = hir::Op::GEP;
                gep.dest = 8;
                gep.args = {2, 6};
                gep.type = common::intTy();
                hir::Instr c5;
                c5.op = hir::Op::Add;
                c5.dest = 9;
                c5.imm = 5;
                hir::Instr st_arr;
                st_arr.op = hir::Op::Store;
                st_arr.args = {8, 9};
                st_arr.type = common::intTy();
                hir::Instr add2;
                add2.op = hir::Op::Add;
                add2.dest = 11;
                add2.args = {6, 3};
                add2.type = common::intTy();
                hir::Instr br_body;
                br_body.op = hir::Op::Br;
                br_body.label = "header";
                body.instrs = {gep, c5, st_arr, add2, br_body};

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr c0e;
                c0e.op = hir::Op::Add;
                c0e.dest = 12;
                c0e.imm = 0;
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {12};
                exit.instrs = {c0e, ret};

                func.blocks = {entry, header, body, exit};

                hir::Module mod;
                mod.funcs.push_back(func);
                opt::PassManager pm;
                pm.runO1(mod);

                const auto& optimized = mod.funcs[0];
                const hir::BasicBlock* header_block = nullptr;
                const hir::BasicBlock* body_block = nullptr;
                for (const auto& block : optimized.blocks) {
                    if (block.label == "header") header_block = &block;
                    if (block.label == "body") body_block = &block;
                }
                if (!header_block || !body_block) return 1;

                int phi_count = 0;
                for (const auto& instr : header_block->instrs) {
                    if (instr.op == hir::Op::Phi) phi_count++;
                }
                if (phi_count < 2) return 2;

                for (const auto& instr : body_block->instrs) {
                    if (instr.op == hir::Op::GEP && instr.args.size() == 2 &&
                        instr.args[0] == 2 && instr.args[1] == 6) {
                        return 3;
                    }
                }

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_invariant_bound_phi_linear_gep_is_strength_reduced_into_address_phi(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr c1;
                c1.op = hir::Op::Add;
                c1.dest = 1;
                c1.imm = 1;
                hir::Instr ga;
                ga.op = hir::Op::GlobalAddr;
                ga.dest = 2;
                ga.strVal = "arr";
                hir::Instr c2;
                c2.op = hir::Op::Add;
                c2.dest = 3;
                c2.imm = 2;
                hir::Instr c9;
                c9.op = hir::Op::Add;
                c9.dest = 4;
                c9.imm = 9;
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {c1, ga, c2, c9, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr index_phi;
                index_phi.op = hir::Op::Phi;
                index_phi.dest = 5;
                index_phi.type = common::intTy();
                index_phi.args = {1, 10};
                index_phi.phi_labels = {"entry", "body"};
                hir::Instr bound_phi;
                bound_phi.op = hir::Op::Phi;
                bound_phi.dest = 6;
                bound_phi.type = common::intTy();
                bound_phi.args = {4, 6};
                bound_phi.phi_labels = {"entry", "body"};
                hir::Instr lt;
                lt.op = hir::Op::ILt;
                lt.dest = 7;
                lt.args = {5, 6};
                lt.type = common::intTy();
                hir::Instr cond_loop;
                cond_loop.op = hir::Op::CondBr;
                cond_loop.args = {7};
                cond_loop.label = "body";
                cond_loop.strVal = "exit";
                header.instrs = {index_phi, bound_phi, lt, cond_loop};

                hir::BasicBlock body;
                body.label = "body";
                hir::Instr gep;
                gep.op = hir::Op::GEP;
                gep.dest = 8;
                gep.args = {2, 5};
                gep.type = common::intTy();
                hir::Instr c5;
                c5.op = hir::Op::Add;
                c5.dest = 9;
                c5.imm = 5;
                hir::Instr st_arr;
                st_arr.op = hir::Op::Store;
                st_arr.args = {8, 9};
                st_arr.type = common::intTy();
                hir::Instr add2;
                add2.op = hir::Op::Add;
                add2.dest = 10;
                add2.args = {5, 3};
                add2.type = common::intTy();
                hir::Instr br_body;
                br_body.op = hir::Op::Br;
                br_body.label = "header";
                body.instrs = {gep, c5, st_arr, add2, br_body};

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr c0e;
                c0e.op = hir::Op::Add;
                c0e.dest = 11;
                c0e.imm = 0;
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {11};
                exit.instrs = {c0e, ret};

                func.blocks = {entry, header, body, exit};

                hir::Module mod;
                mod.funcs.push_back(func);
                opt::PassManager pm;
                pm.runO1(mod);

                const auto& optimized = mod.funcs[0];
                const hir::BasicBlock* header_block = nullptr;
                const hir::BasicBlock* body_block = nullptr;
                for (const auto& block : optimized.blocks) {
                    if (block.label == "header") header_block = &block;
                    if (block.label == "body") body_block = &block;
                }
                if (!header_block || !body_block) return 1;

                int phi_count = 0;
                for (const auto& instr : header_block->instrs) {
                    if (instr.op == hir::Op::Phi) phi_count++;
                }
                if (phi_count < 2) return 2;

                for (const auto& instr : body_block->instrs) {
                    if (instr.op == hir::Op::GEP && instr.args.size() == 2 &&
                        instr.args[0] == 2 && instr.args[1] == 5) {
                        return 3;
                    }
                }

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_preheader_bound_expr_zero_fill_avoids_element_by_element_stores(self):
        asm = compile_to_asm(
            """
            int arr[32];

            int main() {
              int limit;
              limit = 30 + 2;
              int i;
              i = 0;
              while (i < limit) {
                arr[i] = 0;
                i = i + 1;
              }
              putint(arr[0]);
              putch(10);
              return 0;
            }
            """
        )

        self.assertIn("\tbl memset\n", asm)
        self.assertNotIn(".Lmain_while.body1:", asm)

    def test_dynamic_bound_zero_fill_loop_uses_memset(self):
        asm = compile_to_asm(
            """
            int arr[16];

            int main() {
              int n = getint();
              int i;
              i = 0;
              while (i < n) {
                arr[i] = 0;
                i = i + 1;
              }
              putint(arr[0]);
              putch(10);
              return 0;
            }
            """
        )

        self.assertIn("\tbl memset\n", asm)
        self.assertNotIn(".Lmain_while.body1:", asm)

    def test_dynamic_bound_zero_fill_preserves_nonpositive_runtime(self):
        source = """
        int arr[16];

        int main() {
          arr[0] = 7;
          arr[3] = 11;
          int n = getint();
          int i;
          i = 0;
          while (i < n) {
            arr[i] = 0;
            i = i + 1;
          }
          putint(arr[0]);
          putch(32);
          putint(arr[3]);
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, "4\n"), "0 0\n")
        self.assertEqual(compile_and_run(source, "0\n"), "7 11\n")

    def test_dynamic_bound_row_zero_fill_loop_uses_memset(self):
        asm = compile_to_asm(
            """
            int arr[4][16];

            int main() {
              int row = getint();
              int n = getint();
              int i;
              i = 0;
              while (i < n) {
                arr[row][i] = 0;
                i = i + 1;
              }
              putint(arr[row][0]);
              putch(10);
              return 0;
            }
            """
        )

        self.assertIn("\tbl memset\n", asm)
        self.assertNotIn(".Lmain_while.body1:", asm)

    def test_dynamic_bound_row_zero_fill_preserves_runtime(self):
        source = """
        int arr[4][16];

        int main() {
          arr[1][0] = 7;
          arr[1][3] = 11;
          arr[2][0] = 13;
          int n = getint();
          int i;
          i = 0;
          while (i < n) {
            arr[1][i] = 0;
            i = i + 1;
          }
          putint(arr[1][0]);
          putch(32);
          putint(arr[1][3]);
          putch(32);
          putint(arr[2][0]);
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, "4\n"), "0 0 13\n")
        self.assertEqual(compile_and_run(source, "0\n"), "7 11 13\n")

    def test_nested_dynamic_byte_pattern_fill_loop_becomes_memset(self):
        asm = compile_to_asm(
            """
            int arr[8][8];

            int main() {
              int t = getint();
              int i;
              i = 0;
              while (i < t) {
                if (i >= t / 2) {
                  int j;
                  j = 0;
                  while (j < t) {
                    arr[i][j] = -1;
                    j = j + 1;
                  }
                }
                i = i + 1;
              }
              putint(arr[t / 2][0]);
              putch(10);
              return 0;
            }
            """
        )

        self.assertIn("\tbl memset\n", asm)

    def test_nested_dynamic_byte_pattern_fill_memset_preserves_runtime(self):
        source = """
        int arr[8][8];

        int main() {
          int t = getint();
          arr[1][0] = 7;
          arr[2][0] = 13;
          arr[3][3] = 17;
          int i;
          i = 0;
          while (i < t) {
            if (i >= t / 2) {
              int j;
              j = 0;
              while (j < t) {
                arr[i][j] = -1;
                j = j + 1;
              }
            }
            i = i + 1;
          }
          putint(arr[1][0]);
          putch(32);
          putint(arr[2][0]);
          putch(32);
          putint(arr[3][3]);
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, "4\n"), "7 -1 -1\n")

    def test_adjacent_same_bound_disjoint_loops_are_fused(self):
        output = run_full_pipeline_analysis_harness(
            r'''
            #include <iostream>
            #include <string>
            #include "frontend/lexer.h"
            #include "frontend/parser.h"
            #include "frontend/sema.h"
            #include "hir/hir_builder.h"
            #include "opt/pass_manager.h"

            int main() {
                std::string src = R"SY(
                int A[16];
                int B[16];
                int C[16];
                int D[16];

                int main() {
                  int n = getint();
                  int i = 0;
                  while (i < n) {
                    A[i] = B[i] + 1;
                    i = i + 1;
                  }
                  int j = 0;
                  while (j < n) {
                    C[j] = D[j] - 1;
                    j = j + 1;
                  }
                  return A[0] + C[0];
                }
                )SY";

                lexer::Lexer lex(src);
                parser::Parser par(lex);
                auto ast = par.parse();
                sema::SemAnalyzer sema;
                sema.analyze(ast);
                hir::Builder builder;
                auto mod = builder.build(ast);

                opt::PassManager pm;
                pm.runO1(mod);

                int loop_headers = 0;
                int body_stores = 0;
                for (const auto& block : mod.funcs[0].blocks) {
                    bool has_cond_br = false;
                    bool has_phi = false;
                    for (const auto& instr : block.instrs) {
                        if (instr.op == hir::Op::CondBr) has_cond_br = true;
                        if (instr.op == hir::Op::Phi) has_phi = true;
                    }
                    if (has_cond_br && has_phi) loop_headers++;
                    if (block.label.find("while.body") != std::string::npos) {
                        for (const auto& instr : block.instrs) {
                            if (instr.op == hir::Op::Store) body_stores++;
                        }
                    }
                }

                if (loop_headers != 1) return 1;
                if (body_stores != 2) return 2;
                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_adjacent_loop_fusion_rejects_mismatched_bounds(self):
        output = run_full_pipeline_analysis_harness(
            r'''
            #include <iostream>
            #include <string>
            #include "frontend/lexer.h"
            #include "frontend/parser.h"
            #include "frontend/sema.h"
            #include "hir/hir_builder.h"
            #include "opt/pass_manager.h"

            int main() {
                std::string src = R"SY(
                int A[16];
                int B[16];

                int main() {
                  int n = getint();
                  int i = 0;
                  while (i < n) {
                    A[i] = 1;
                    i = i + 1;
                  }
                  int j = 0;
                  while (j < n + 1) {
                    B[j] = 2;
                    j = j + 1;
                  }
                  return A[0] + B[0];
                }
                )SY";

                lexer::Lexer lex(src);
                parser::Parser par(lex);
                auto ast = par.parse();
                sema::SemAnalyzer sema;
                sema.analyze(ast);
                hir::Builder builder;
                auto mod = builder.build(ast);

                opt::PassManager pm;
                pm.runO1(mod);

                int loop_headers = 0;
                for (const auto& block : mod.funcs[0].blocks) {
                    bool has_cond_br = false;
                    bool has_phi = false;
                    for (const auto& instr : block.instrs) {
                        if (instr.op == hir::Op::CondBr) has_cond_br = true;
                        if (instr.op == hir::Op::Phi) has_phi = true;
                    }
                    if (has_cond_br && has_phi) loop_headers++;
                }

                if (loop_headers != 2) return 1;
                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_adjacent_loop_fusion_rejects_cross_loop_memory_dependency(self):
        output = run_full_pipeline_analysis_harness(
            r'''
            #include <iostream>
            #include <string>
            #include "frontend/lexer.h"
            #include "frontend/parser.h"
            #include "frontend/sema.h"
            #include "hir/hir_builder.h"
            #include "opt/pass_manager.h"

            int main() {
                std::string src = R"SY(
                int A[16];
                int C[16];

                int main() {
                  int n = getint();
                  int i = 0;
                  while (i < n) {
                    A[i] = i + 1;
                    i = i + 1;
                  }
                  int j = 0;
                  while (j < n) {
                    C[j] = A[n - 1];
                    j = j + 1;
                  }
                  return C[0];
                }
                )SY";

                lexer::Lexer lex(src);
                parser::Parser par(lex);
                auto ast = par.parse();
                sema::SemAnalyzer sema;
                sema.analyze(ast);
                hir::Builder builder;
                auto mod = builder.build(ast);

                opt::PassManager pm;
                pm.runO1(mod);

                int loop_headers = 0;
                for (const auto& block : mod.funcs[0].blocks) {
                    bool has_cond_br = false;
                    bool has_phi = false;
                    for (const auto& instr : block.instrs) {
                        if (instr.op == hir::Op::CondBr) has_cond_br = true;
                        if (instr.op == hir::Op::Phi) has_phi = true;
                    }
                    if (has_cond_br && has_phi) loop_headers++;
                }

                if (loop_headers != 2) return 1;
                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_adjacent_loop_fusion_preserves_runtime(self):
        source = """
        int A[16];
        int B[16];
        int C[16];
        int D[16];

        int main() {
          int n = getint();
          B[0] = 4;
          B[1] = 5;
          D[0] = 9;
          D[1] = 11;
          int i = 0;
          while (i < n) {
            A[i] = B[i] + 1;
            i = i + 1;
          }
          int j = 0;
          while (j < n) {
            C[j] = D[j] - 1;
            j = j + 1;
          }
          putint(A[0]);
          putch(32);
          putint(A[1]);
          putch(32);
          putint(C[0]);
          putch(32);
          putint(C[1]);
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, "2\n"), "5 6 8 10\n")

    def test_dynamic_bound_array_param_row_zero_fill_loop_uses_memset(self):
        asm = compile_to_asm(
            """
            int arr[4][16];

            void clear(int n, int row, int a[][16]) {
              int i;
              i = 0;
              while (i < n) {
                a[row][i] = 0;
                i = i + 1;
              }
            }

            int main() {
              int n = getint();
              clear(n, 1, arr);
              putint(arr[1][0]);
              putch(10);
              return 0;
            }
            """
        )

        self.assertIn("\tbl memset\n", asm)
        self.assertNotIn(".Lclear_while.body1:", asm)

    def test_dynamic_zero_fill_rejects_nonzero_memory_index_start(self):
        asm = compile_to_asm(
            """
            int arr[16];

            int main() {
              int n = getint();
              int stride = getint();
              arr[0] = 7;
              arr[3] = 11;
              int i;
              i = n - stride + 1;
              while (i < n) {
                arr[i] = 0;
                i = i + 1;
              }
              putint(arr[0]);
              putch(32);
              putint(arr[3]);
              putch(10);
              return 0;
            }
            """
        )

        self.assertNotIn("\tbl memset\n", asm)

    def test_preheader_bound_expr_strength_reduction_preserves_runtime(self):
        source = """
        int arr[10];

        int main() {
          int limit;
          limit = 7 + 2;
          int i;
          i = 1;
          while (i < limit) {
            arr[i] = 5;
            i = i + 2;
          }
          putint(arr[1]);
          putch(32);
          putint(arr[2]);
          putch(32);
          putint(arr[7]);
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, ""), "5 0 5\n")

    def test_multi_address_linear_geps_are_strength_reduced_into_address_phis(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr c1;
                c1.op = hir::Op::Add;
                c1.dest = 1;
                c1.imm = 1;
                hir::Instr ga_a;
                ga_a.op = hir::Op::GlobalAddr;
                ga_a.dest = 2;
                ga_a.strVal = "arr";
                hir::Instr ga_b;
                ga_b.op = hir::Op::GlobalAddr;
                ga_b.dest = 3;
                ga_b.strVal = "brr";
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {c1, ga_a, ga_b, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr index_phi;
                index_phi.op = hir::Op::Phi;
                index_phi.dest = 4;
                index_phi.type = common::intTy();
                index_phi.args = {1, 11};
                index_phi.phi_labels = {"entry", "body"};
                hir::Instr c8;
                c8.op = hir::Op::Add;
                c8.dest = 5;
                c8.imm = 8;
                hir::Instr lt;
                lt.op = hir::Op::ILt;
                lt.dest = 6;
                lt.args = {4, 5};
                lt.type = common::intTy();
                hir::Instr cond_loop;
                cond_loop.op = hir::Op::CondBr;
                cond_loop.args = {6};
                cond_loop.label = "body";
                cond_loop.strVal = "exit";
                header.instrs = {index_phi, c8, lt, cond_loop};

                hir::BasicBlock body;
                body.label = "body";
                hir::Instr gep_a;
                gep_a.op = hir::Op::GEP;
                gep_a.dest = 7;
                gep_a.args = {2, 4};
                gep_a.type = common::intTy();
                hir::Instr gep_b;
                gep_b.op = hir::Op::GEP;
                gep_b.dest = 8;
                gep_b.args = {3, 4};
                gep_b.type = common::intTy();
                hir::Instr c7;
                c7.op = hir::Op::Add;
                c7.dest = 9;
                c7.imm = 7;
                hir::Instr c9;
                c9.op = hir::Op::Add;
                c9.dest = 10;
                c9.imm = 9;
                hir::Instr st_a;
                st_a.op = hir::Op::Store;
                st_a.args = {7, 9};
                st_a.type = common::intTy();
                hir::Instr st_b;
                st_b.op = hir::Op::Store;
                st_b.args = {8, 10};
                st_b.type = common::intTy();
                hir::Instr c2;
                c2.op = hir::Op::Add;
                c2.dest = 12;
                c2.imm = 2;
                hir::Instr add2;
                add2.op = hir::Op::Add;
                add2.dest = 11;
                add2.args = {4, 12};
                add2.type = common::intTy();
                hir::Instr br_body;
                br_body.op = hir::Op::Br;
                br_body.label = "header";
                body.instrs = {gep_a, gep_b, c7, c9, st_a, st_b, c2, add2, br_body};

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr c0e;
                c0e.op = hir::Op::Add;
                c0e.dest = 13;
                c0e.imm = 0;
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {13};
                exit.instrs = {c0e, ret};

                func.blocks = {entry, header, body, exit};

                hir::Module mod;
                mod.funcs.push_back(func);
                opt::PassManager pm;
                pm.runO1(mod);

                const auto& optimized = mod.funcs[0];
                const hir::BasicBlock* header_block = nullptr;
                const hir::BasicBlock* body_block = nullptr;
                for (const auto& block : optimized.blocks) {
                    if (block.label == "header") header_block = &block;
                    if (block.label == "body") body_block = &block;
                }
                if (!header_block || !body_block) return 1;

                int phi_count = 0;
                for (const auto& instr : header_block->instrs) {
                    if (instr.op == hir::Op::Phi) phi_count++;
                }
                if (phi_count < 3) return 2;

                for (const auto& instr : body_block->instrs) {
                    if (instr.op == hir::Op::GEP && instr.args.size() == 2 &&
                        ((instr.args[0] == 2 && instr.args[1] == 4) ||
                         (instr.args[0] == 3 && instr.args[1] == 4))) {
                        return 3;
                    }
                }

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_multi_address_linear_gep_strength_reduction_preserves_runtime(self):
        source = """
        int arr[10];
        int brr[10];

        int main() {
          int i;
          i = 1;
          while (i < 8) {
            arr[i] = 5;
            brr[i] = 9;
            i = i + 2;
          }
          putint(arr[1]);
          putch(32);
          putint(arr[2]);
          putch(32);
          putint(brr[1]);
          putch(32);
          putint(brr[2]);
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, ""), "5 0 9 0\n")

    def test_layered_linear_geps_are_strength_reduced_into_address_phis(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr c0;
                c0.op = hir::Op::Add;
                c0.dest = 1;
                c0.imm = 0;
                hir::Instr ga_arr;
                ga_arr.op = hir::Op::GlobalAddr;
                ga_arr.dest = 2;
                ga_arr.strVal = "arr";
                hir::Instr c4;
                c4.op = hir::Op::Add;
                c4.dest = 3;
                c4.imm = 4;
                hir::Instr c1;
                c1.op = hir::Op::Add;
                c1.dest = 4;
                c1.imm = 1;
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {c0, ga_arr, c4, c1, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr index_phi;
                index_phi.op = hir::Op::Phi;
                index_phi.dest = 5;
                index_phi.type = common::intTy();
                index_phi.args = {1, 12};
                index_phi.phi_labels = {"entry", "body"};
                hir::Instr c3;
                c3.op = hir::Op::Add;
                c3.dest = 6;
                c3.imm = 3;
                hir::Instr lt;
                lt.op = hir::Op::ILt;
                lt.dest = 7;
                lt.args = {5, 6};
                lt.type = common::intTy();
                hir::Instr cond_loop;
                cond_loop.op = hir::Op::CondBr;
                cond_loop.args = {7};
                cond_loop.label = "body";
                cond_loop.strVal = "exit";
                header.instrs = {index_phi, c3, lt, cond_loop};

                hir::BasicBlock body;
                body.label = "body";
                hir::Instr row_gep;
                row_gep.op = hir::Op::GEP;
                row_gep.dest = 8;
                row_gep.args = {2, 5};
                row_gep.type = common::ptrTy();
                hir::Instr elem_gep;
                elem_gep.op = hir::Op::GEP;
                elem_gep.dest = 9;
                elem_gep.args = {8, 3};
                elem_gep.type = common::intTy();
                hir::Instr c7;
                c7.op = hir::Op::Add;
                c7.dest = 10;
                c7.imm = 7;
                hir::Instr st_arr;
                st_arr.op = hir::Op::Store;
                st_arr.args = {9, 10};
                st_arr.type = common::intTy();
                hir::Instr add1;
                add1.op = hir::Op::Add;
                add1.dest = 12;
                add1.args = {5, 4};
                add1.type = common::intTy();
                hir::Instr br_body;
                br_body.op = hir::Op::Br;
                br_body.label = "header";
                body.instrs = {row_gep, elem_gep, c7, st_arr, add1, br_body};

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr c0e;
                c0e.op = hir::Op::Add;
                c0e.dest = 13;
                c0e.imm = 0;
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {13};
                exit.instrs = {c0e, ret};

                func.blocks = {entry, header, body, exit};

                hir::Module mod;
                mod.funcs.push_back(func);
                opt::PassManager pm;
                pm.runO1(mod);

                const auto& optimized = mod.funcs[0];
                const hir::BasicBlock* header_block = nullptr;
                const hir::BasicBlock* body_block = nullptr;
                for (const auto& block : optimized.blocks) {
                    if (block.label == "header") header_block = &block;
                    if (block.label == "body") body_block = &block;
                }
                if (!header_block || !body_block) return 1;

                int phi_count = 0;
                for (const auto& instr : header_block->instrs) {
                    if (instr.op == hir::Op::Phi) phi_count++;
                }
                if (phi_count < 3) return 2;

                for (const auto& instr : body_block->instrs) {
                    if (instr.op == hir::Op::GEP && instr.args.size() == 2) {
                        if (instr.args[0] == 2 && instr.args[1] == 5) return 3;
                        if (instr.args[0] == 8 && instr.args[1] == 3) return 4;
                    }
                }

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_layered_linear_gep_strength_reduction_preserves_runtime(self):
        output = run_analysis_harness(
            f'''
            #include <cstdlib>
            #include <fstream>
            #include <iostream>
            #include <string>
            #include "opt/pass_manager.h"
            #include "lir/codegen.h"

            int main() {{
                hir::Function func;
                func.name = "main";
                func.retType = common::intTy();

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr c0;
                c0.op = hir::Op::Add;
                c0.dest = 1;
                c0.imm = 0;
                hir::Instr ga_arr;
                ga_arr.op = hir::Op::GlobalAddr;
                ga_arr.dest = 2;
                ga_arr.strVal = "arr";
                hir::Instr c4;
                c4.op = hir::Op::Add;
                c4.dest = 3;
                c4.imm = 4;
                hir::Instr c1;
                c1.op = hir::Op::Add;
                c1.dest = 4;
                c1.imm = 1;
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {{c0, ga_arr, c4, c1, br_entry}};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr index_phi;
                index_phi.op = hir::Op::Phi;
                index_phi.dest = 5;
                index_phi.type = common::intTy();
                index_phi.args = {{1, 12}};
                index_phi.phi_labels = {{"entry", "body"}};
                hir::Instr c3;
                c3.op = hir::Op::Add;
                c3.dest = 6;
                c3.imm = 3;
                hir::Instr lt;
                lt.op = hir::Op::ILt;
                lt.dest = 7;
                lt.args = {{5, 6}};
                lt.type = common::intTy();
                hir::Instr cond_loop;
                cond_loop.op = hir::Op::CondBr;
                cond_loop.args = {{7}};
                cond_loop.label = "body";
                cond_loop.strVal = "exit";
                header.instrs = {{index_phi, c3, lt, cond_loop}};

                hir::BasicBlock body;
                body.label = "body";
                hir::Instr row_gep;
                row_gep.op = hir::Op::GEP;
                row_gep.dest = 8;
                row_gep.args = {{2, 5}};
                row_gep.type = common::ptrTy();
                hir::Instr elem_gep;
                elem_gep.op = hir::Op::GEP;
                elem_gep.dest = 9;
                elem_gep.args = {{8, 3}};
                elem_gep.type = common::intTy();
                hir::Instr store_val;
                store_val.op = hir::Op::Add;
                store_val.dest = 10;
                store_val.args = {{5, 4}};
                store_val.type = common::intTy();
                hir::Instr st_arr;
                st_arr.op = hir::Op::Store;
                st_arr.args = {{9, 10}};
                st_arr.type = common::intTy();
                hir::Instr add1;
                add1.op = hir::Op::Add;
                add1.dest = 12;
                add1.args = {{5, 4}};
                add1.type = common::intTy();
                hir::Instr br_body;
                br_body.op = hir::Op::Br;
                br_body.label = "header";
                body.instrs = {{row_gep, elem_gep, store_val, st_arr, add1, br_body}};

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr g0;
                g0.op = hir::Op::GEP;
                g0.dest = 13;
                g0.args = {{2, 3}};
                g0.type = common::intTy();
                hir::Instr l0;
                l0.op = hir::Op::Load;
                l0.dest = 14;
                l0.args = {{13}};
                l0.type = common::intTy();
                hir::Instr c5;
                c5.op = hir::Op::Add;
                c5.dest = 15;
                c5.imm = 5;
                hir::Instr g1;
                g1.op = hir::Op::GEP;
                g1.dest = 16;
                g1.args = {{2, 15}};
                g1.type = common::intTy();
                hir::Instr l1;
                l1.op = hir::Op::Load;
                l1.dest = 17;
                l1.args = {{16}};
                l1.type = common::intTy();
                hir::Instr c6;
                c6.op = hir::Op::Add;
                c6.dest = 18;
                c6.imm = 6;
                hir::Instr g2;
                g2.op = hir::Op::GEP;
                g2.dest = 19;
                g2.args = {{2, 18}};
                g2.type = common::intTy();
                hir::Instr l2;
                l2.op = hir::Op::Load;
                l2.dest = 20;
                l2.args = {{19}};
                l2.type = common::intTy();
                hir::Instr put0;
                put0.op = hir::Op::SysYCall;
                put0.funcName = "putint";
                put0.args = {{14}};
                put0.argTypes = {{common::intTy()}};
                hir::Instr space0;
                space0.op = hir::Op::Add;
                space0.dest = 21;
                space0.imm = 32;
                hir::Instr ch0;
                ch0.op = hir::Op::SysYCall;
                ch0.funcName = "putch";
                ch0.args = {{21}};
                ch0.argTypes = {{common::intTy()}};
                hir::Instr put1;
                put1.op = hir::Op::SysYCall;
                put1.funcName = "putint";
                put1.args = {{17}};
                put1.argTypes = {{common::intTy()}};
                hir::Instr space1;
                space1.op = hir::Op::Add;
                space1.dest = 22;
                space1.imm = 32;
                hir::Instr ch1;
                ch1.op = hir::Op::SysYCall;
                ch1.funcName = "putch";
                ch1.args = {{22}};
                ch1.argTypes = {{common::intTy()}};
                hir::Instr put2;
                put2.op = hir::Op::SysYCall;
                put2.funcName = "putint";
                put2.args = {{20}};
                put2.argTypes = {{common::intTy()}};
                hir::Instr c10;
                c10.op = hir::Op::Add;
                c10.dest = 23;
                c10.imm = 10;
                hir::Instr ch2;
                ch2.op = hir::Op::SysYCall;
                ch2.funcName = "putch";
                ch2.args = {{23}};
                ch2.argTypes = {{common::intTy()}};
                hir::Instr cret;
                cret.op = hir::Op::Add;
                cret.dest = 24;
                cret.imm = 0;
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {{24}};
                exit.instrs = {{g0, l0, c5, g1, l1, c6, g2, l2, put0, space0, ch0, put1, space1, ch1, put2, c10, ch2, cret, ret}};

                func.blocks = {{entry, header, body, exit}};

                hir::Module mod;
                mod.funcs.push_back(func);
                mod.globals.push_back({{"arr", common::Type{{common::PrimType::Int, {{16}}}}}});
                opt::PassManager pm;
                pm.runO1(mod);

                codegen::CodeGen cg(true);
                std::string asm_text = cg.generate(mod);

                char dir_template[] = "/tmp/codex-e6-XXXXXX";
                char* dir = mkdtemp(dir_template);
                if (!dir) return 1;
                std::string asm_path = std::string(dir) + "/case.s";
                std::string runtime_obj = std::string(dir) + "/sysy_runtime_stub.o";
                std::string exe_path = std::string(dir) + "/case";
                std::string out_path = std::string(dir) + "/out.txt";

                std::ofstream asm_file(asm_path);
                asm_file << asm_text;
                asm_file.close();

                std::string runtime_src = "{str(RUNTIME)}";
                std::string compile_runtime = "aarch64-linux-gnu-gcc -c -O2 -o " + runtime_obj + " " + runtime_src;
                if (std::system(compile_runtime.c_str()) != 0) return 2;

                std::string link_cmd = "aarch64-linux-gnu-gcc -static -o " + exe_path + " " + asm_path + " " + runtime_obj;
                if (std::system(link_cmd.c_str()) != 0) return 3;

                std::string run_cmd = "qemu-aarch64 " + exe_path + " > " + out_path;
                if (std::system(run_cmd.c_str()) != 0) return 4;

                std::ifstream out_file(out_path);
                std::string output;
                std::getline(out_file, output);
                if (output != "1 2 3") return 5;

                std::cout << "ok\\n";
                return 0;
            }}
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_simple_invariant_body_add_is_hoisted_to_loop_preheader(self):
        output = run_analysis_harness(
            r'''
            #include <iostream>
            #include "opt/pass_manager.h"

            int main() {
                hir::Function func;
                func.name = "f";
                func.retType = common::intTy();
                func.paramTypes = {common::intTy()};
                func.paramRegs = {20};

                hir::BasicBlock entry;
                entry.label = "entry";
                hir::Instr alloca_i;
                alloca_i.op = hir::Op::Alloca;
                alloca_i.dest = 1;
                alloca_i.imm = 4;
                hir::Instr c0;
                c0.op = hir::Op::Add;
                c0.dest = 2;
                c0.imm = 0;
                hir::Instr st0;
                st0.op = hir::Op::Store;
                st0.args = {1, 2};
                st0.type = common::intTy();
                hir::Instr ga;
                ga.op = hir::Op::GlobalAddr;
                ga.dest = 3;
                ga.strVal = "arr";
                hir::Instr br_entry;
                br_entry.op = hir::Op::Br;
                br_entry.label = "header";
                entry.instrs = {alloca_i, c0, st0, ga, br_entry};

                hir::BasicBlock header;
                header.label = "header";
                hir::Instr load_i;
                load_i.op = hir::Op::Load;
                load_i.dest = 4;
                load_i.args = {1};
                load_i.type = common::intTy();
                hir::Instr c4;
                c4.op = hir::Op::Add;
                c4.dest = 5;
                c4.imm = 4;
                hir::Instr lt;
                lt.op = hir::Op::ILt;
                lt.dest = 6;
                lt.args = {4, 5};
                lt.type = common::intTy();
                hir::Instr cond_loop;
                cond_loop.op = hir::Op::CondBr;
                cond_loop.args = {6};
                cond_loop.label = "body";
                cond_loop.strVal = "exit";
                header.instrs = {load_i, c4, lt, cond_loop};

                hir::BasicBlock body;
                body.label = "body";
                hir::Instr c7;
                c7.op = hir::Op::Add;
                c7.dest = 7;
                c7.imm = 7;
                hir::Instr inv;
                inv.op = hir::Op::Add;
                inv.dest = 8;
                inv.args = {20, 7};
                inv.type = common::intTy();
                hir::Instr gep;
                gep.op = hir::Op::GEP;
                gep.dest = 9;
                gep.args = {3, 4};
                gep.type = common::intTy();
                hir::Instr st_arr;
                st_arr.op = hir::Op::Store;
                st_arr.args = {9, 8};
                st_arr.type = common::intTy();
                hir::Instr c1;
                c1.op = hir::Op::Add;
                c1.dest = 10;
                c1.imm = 1;
                hir::Instr add1;
                add1.op = hir::Op::Add;
                add1.dest = 11;
                add1.args = {4, 10};
                add1.type = common::intTy();
                hir::Instr st_i;
                st_i.op = hir::Op::Store;
                st_i.args = {1, 11};
                st_i.type = common::intTy();
                hir::Instr br_body;
                br_body.op = hir::Op::Br;
                br_body.label = "header";
                body.instrs = {c7, inv, gep, st_arr, c1, add1, st_i, br_body};

                hir::BasicBlock exit;
                exit.label = "exit";
                hir::Instr c0e;
                c0e.op = hir::Op::Add;
                c0e.dest = 12;
                c0e.imm = 0;
                hir::Instr ret;
                ret.op = hir::Op::Ret;
                ret.args = {12};
                exit.instrs = {c0e, ret};

                func.blocks = {entry, header, body, exit};

                hir::Module mod;
                mod.funcs.push_back(func);
                opt::PassManager pm;
                pm.runO1(mod);

                const hir::BasicBlock* entry_block = nullptr;
                const hir::BasicBlock* body_block = nullptr;
                for (const auto& block : mod.funcs[0].blocks) {
                    if (block.label == "entry") entry_block = &block;
                    if (block.label == "body") body_block = &block;
                }
                if (!entry_block || !body_block) return 1;

                for (const auto& instr : body_block->instrs) {
                    if (instr.dest == 7 || instr.dest == 8) return 2;
                }

                bool saw_hoisted_c7 = false;
                bool saw_hoisted_inv = false;
                for (const auto& instr : entry_block->instrs) {
                    if (instr.dest == 7 && instr.op == hir::Op::Add && instr.args.empty() && instr.imm == 7) {
                        saw_hoisted_c7 = true;
                    }
                    if (instr.dest == 8 && instr.op == hir::Op::Add && instr.args.size() == 2 &&
                        instr.args[0] == 20 && instr.args[1] == 7) {
                        saw_hoisted_inv = true;
                    }
                }
                if (!saw_hoisted_c7 || !saw_hoisted_inv) return 3;

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_fixed_local_const_table_loop_is_staticized_to_global_const_array(self):
        asm = compile_to_asm(
            """
            int build_and_sum() {
              int table[8];
              int i = 0;
              while (i < 8) {
                if (i < 4) {
                  table[i] = 11;
                } else {
                  table[i] = 13;
                }
                i = i + 1;
              }
              return table[0] + table[3] + table[4] + table[7];
            }

            int main() {
              putint(build_and_sum());
              putch(10);
              return 0;
            }
            """
        )

        self.assertIn("__o1_local_const_table_", asm)

    def test_fixed_local_const_table_staticization_preserves_runtime(self):
        source = """
        int build_and_sum() {
          int table[8];
          int i = 0;
          while (i < 8) {
            if (i < 4) {
              table[i] = 11;
            } else {
              table[i] = 13;
            }
            i = i + 1;
          }
          return table[0] + table[3] + table[4] + table[7];
        }

        int main() {
          putint(build_and_sum());
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, ""), "48\n")

    def test_fixed_local_const_table_staticization_rejects_post_init_write(self):
        asm = compile_to_asm(
            """
            int main() {
              int table[8];
              int i = 0;
              while (i < 8) {
                if (i < 4) {
                  table[i] = 11;
                } else {
                  table[i] = 13;
                }
                i = i + 1;
              }
              table[4] = getint();
              putint(table[0] + table[4]);
              putch(10);
              return 0;
            }
            """
        )

        self.assertNotIn("__o1_local_const_table_", asm)

    def test_loop_local_parallel_updates_preserve_runtime_under_o1(self):
        source = """
        int independent_computation(int iterations) {
          int a = 1, b = 2, c = 3, d = 4;
          int i = 0;
          while (i < iterations) {
            int a_new = a + b;
            int b_new = b + c;
            int c_new = c + d;
            int d_new = d + a;
            a = a_new;
            b = b_new;
            c = c_new;
            d = d_new;
            i = i + 1;
          }
          return a + b + c + d;
        }

        int main() {
          putint(independent_computation(getint()));
          putch(10);
          return 0;
        }
        """

        self.assertEqual(compile_and_run(source, "5\n"), "320\n")

    def test_preview_mem2reg_keeps_loop_parallel_update_backedge_values_defined(self):
        output = run_full_pipeline_analysis_harness(
            r'''
            #include <iostream>
            #include <string>
            #include <unordered_set>
            #include "frontend/lexer.h"
            #include "frontend/parser.h"
            #include "frontend/sema.h"
            #include "hir/hir_builder.h"
            #include "opt/pass_manager.h"

            int main() {
                std::string src = R"SY(
                int independent_computation(int iterations) {
                  int a = 1, b = 2, c = 3, d = 4;
                  int i = 0;
                  while (i < iterations) {
                    int a_new = a + b;
                    int b_new = b + c;
                    int c_new = c + d;
                    int d_new = d + a;
                    a = a_new;
                    b = b_new;
                    c = c_new;
                    d = d_new;
                    i = i + 1;
                  }
                  return a + b + c + d;
                }

                int main() {
                  return independent_computation(5);
                }
                )SY";

                lexer::Lexer lex(src);
                parser::Parser par(lex);
                auto ast = par.parse();
                sema::SemAnalyzer sema;
                sema.analyze(ast);
                hir::Builder builder;
                auto mod = builder.build(ast);

                hir::Function func;
                for (const auto& candidate : mod.funcs) {
                    if (candidate.name == "independent_computation") {
                        func = candidate;
                        break;
                    }
                }

                func = opt::previewMem2RegForTesting(func);

                std::unordered_set<int> defs;
                for (const auto& block : func.blocks) {
                    for (const auto& instr : block.instrs) {
                        if (instr.dest > 0) defs.insert(instr.dest);
                    }
                }

                for (const auto& block : func.blocks) {
                    for (const auto& instr : block.instrs) {
                        if (instr.op != hir::Op::Phi) continue;
                        for (int arg : instr.args) {
                            if (!defs.count(arg)) return 1;
                        }
                    }
                }

                bool saw_loop_updates = false;
                for (const auto& block : func.blocks) {
                    if (block.instrs.empty()) continue;
                    if (block.instrs.back().op != hir::Op::Br) continue;
                    if (block.instrs.back().label.find("while.cond") != 0) continue;
                    int add_count = 0;
                    for (const auto& instr : block.instrs) {
                        if (instr.op == hir::Op::Add && instr.args.size() == 2) ++add_count;
                    }
                    if (add_count >= 5) saw_loop_updates = true;
                }
                if (!saw_loop_updates) return 2;

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")

    def test_loop_carried_values_are_not_promoted_by_merge_shortcuts(self):
        source = """
        int doubleWhile() {
          int i;
          i = 5;
          int j;
          j = 7;
          while (i < 100) {
            i = i + 30;
            while (j < 100) {
              j = j + 6;
            }
            j = j - 100;
          }
          putint(j);
          putch(10);
          return 0;
        }

        int main() {
          return doubleWhile();
        }
        """

        self.assertEqual(compile_and_run(source, ""), "3\n")

    def test_o1_preserves_phi_predecessor_labels_after_trivial_block_collapse(self):
        output = run_full_pipeline_analysis_harness(
            r'''
            #include <iostream>
            #include <string>
            #include <unordered_set>
            #include "frontend/lexer.h"
            #include "frontend/parser.h"
            #include "frontend/sema.h"
            #include "hir/hir_builder.h"
            #include "opt/pass_manager.h"

            int main() {
                std::string src = R"SY(
                int main() {
                  int i = 1;
                  while (i <= 2) {
                    int j = 1;
                    while (j <= 2) {
                      if (i == j) {
                        putint(0);
                      } else {
                        putint(1);
                      }
                      j = j + 1;
                    }
                    i = i + 1;
                  }
                  return 0;
                }
                )SY";

                lexer::Lexer lex(src);
                parser::Parser par(lex);
                auto ast = par.parse();
                sema::SemAnalyzer sema;
                sema.analyze(ast);
                hir::Builder builder;
                auto mod = builder.build(ast);

                opt::PassManager pm;
                pm.runO1(mod);

                for (const auto& func : mod.funcs) {
                    std::unordered_set<std::string> labels;
                    for (const auto& block : func.blocks) labels.insert(block.label);

                    for (const auto& block : func.blocks) {
                        for (const auto& instr : block.instrs) {
                            if (instr.op != hir::Op::Phi) continue;
                            for (const auto& label : instr.phi_labels) {
                                if (!labels.count(label)) return 1;
                            }
                        }
                    }
                }

                std::cout << "ok\n";
                return 0;
            }
            '''
        )

        self.assertEqual(output.strip(), "ok")


if __name__ == "__main__":
    unittest.main()
