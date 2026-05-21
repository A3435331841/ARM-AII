// SysY runtime header. Included when compiling .sy as C.
#ifndef SYLIB_H
#define SYLIB_H
#include <stdio.h>
#include <stdarg.h>
#include <sys/time.h>

int  getint(void);
int  getch(void);
float getfloat(void);
int  getarray(int a[]);
int  getfarray(float a[]);
void putint(int x);
void putch(int c);
void putfloat(float f);
void putarray(int n, int a[]);
void putfarray(int n, float a[]);
void putf(const char* fmt, ...);

void _sysy_starttime(int line);
void _sysy_stoptime(int line);

#define starttime() _sysy_starttime(__LINE__)
#define stoptime()  _sysy_stoptime(__LINE__)

#endif
