#ifndef MAT_KP
#define MAT_KP

#include <xc.h>

#define ROW1    PORTBbits.RB5
#define ROW2    PORTBbits.RB6
#define ROW3    PORTBbits.RB7

#define COL1    PORTBbits.RB1
#define COL2    PORTBbits.RB2
#define COL3    PORTBbits.RB3
#define COL4    PORTBbits.RB4

#define LEVEL       0
#define EDGE        1

#define GEAR_UP         1
#define GEAR_DOWN       2

#define COLLISION       3
#define TOGGLE_DISP     4

#define ENTER           5
#define EXIT            6

#define SCROLL_UP       7
#define SCROLL_DOWN     8

#define INC_KEY         1
#define DEC_KEY         2
#define FIELD_KEY       3
#define UPDATE_TIME     6

void init_mat_kp(void);
unsigned char scan_keys(void);
unsigned char read_mat_kp(unsigned char trig);

#endif