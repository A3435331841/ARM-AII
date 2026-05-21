#pragma once

extern "C" {

int getint();
int getch();
float getfloat();
int getarray(void*);
int getfarray(void*);

void putint(int);
void putch(int);
void putfloat(float);
void putarray(int, void*);
void putfarray(int, void*);
void putf(const char*, ...);

void starttime();
void stoptime();

}
