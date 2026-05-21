// Minimal SysY runtime (functional subset). Compile for aarch64:
//   aarch64-linux-gnu-gcc -c sylib.c -o sylib.o
//   ar rcs libsysy.a sylib.o

#include <stdio.h>
#include <stdlib.h>
#include <sys/time.h>
#include <string.h>
#include <stdarg.h>

int getint(void) {
    int x;
    if (scanf("%d", &x) != 1) return 0;
    return x;
}

int getch(void) {
    int c = getchar();
    return c;
}

float getfloat(void) {
    float x;
    if (scanf("%f", &x) != 1) return 0.0f;
    return x;
}

int getarray(int a[]) {
    int n, i;
    if (scanf("%d", &n) != 1) return 0;
    for (i = 0; i < n; i++) scanf("%d", &a[i]);
    return n;
}

int getfarray(float a[]) {
    int n, i;
    if (scanf("%d", &n) != 1) return 0;
    for (i = 0; i < n; i++) scanf("%f", &a[i]);
    return n;
}

void putint(int x) { printf("%d", x); }
void putch(int c)  { putchar(c); }
void putfloat(float f) { printf("%f", f); }

void putarray(int n, int a[]) {
    printf("%d:", n);
    for (int i = 0; i < n; i++) printf(" %d", a[i]);
    putchar('\n');
}

void putfarray(int n, float a[]) {
    printf("%d:", n);
    for (int i = 0; i < n; i++) printf(" %f", a[i]);
    putchar('\n');
}

// putf: raw printf passthrough. SysY's putf only uses %d, %c, %f.
void putf(const char* fmt, ...) {
    va_list ap; va_start(ap, fmt);
    vprintf(fmt, ap);
    va_end(ap);
}

// Timer support.
static struct timeval _ts, _te;
static long long _total_us = 0;
static int _tcount = 0;

void _sysy_starttime(int line) { (void)line; gettimeofday(&_ts, NULL); }
void _sysy_stoptime(int line) {
    (void)line;
    gettimeofday(&_te, NULL);
    long long us = (_te.tv_sec - _ts.tv_sec) * 1000000LL + (_te.tv_usec - _ts.tv_usec);
    _total_us += us;
    _tcount++;
}
void starttime(void) { gettimeofday(&_ts, NULL); }
void stoptime(void) {
    gettimeofday(&_te, NULL);
    long long us = (_te.tv_sec - _ts.tv_sec) * 1000000LL + (_te.tv_usec - _ts.tv_usec);
    _total_us += us;
    _tcount++;
}

// Emit final timer report to stderr.
__attribute__((destructor))
static void _sysy_atexit(void) {
    if (_tcount == 0) return;
    long long us = _total_us;
    int h = us / 3600000000LL; us %= 3600000000LL;
    int m = us / 60000000LL;   us %= 60000000LL;
    int s = us / 1000000LL;    us %= 1000000LL;
    fprintf(stderr, "TOTAL: %dH-%dM-%dS-%lldus\n", h, m, s, us);
}

// Parallel runtime is in parallel_rt.c (linked separately).
