#include "matrix_keypad.h"

void init_mat_kp(void)
{
    TRISB = (TRISB | 0X1E) & 0X1F;
    RBPU = 0;
    PORTB |= 0XE0;
}

unsigned char scan_keys(void)
{
    ROW1 = 0; ROW2 = 1; ROW3 = 1;
    if(COL1 == 0)
        return 1;
    if(COL2 == 0)
        return 4;
    if(COL3 == 0)
        return 7;
    if(COL4 == 0)
        return 10;

    ROW2 = 0; ROW1 = 1; ROW3 = 1;
    if(COL1 == 0)
        return 2;
    if(COL2 == 0)
        return 5;
    if(COL3 == 0)
        return 8;
    if(COL4 == 0)
        return 11;

    ROW3 = 0; ROW1 = 1; ROW2 = 1;
    if(COL1 == 0)
        return 3;
    if(COL2 == 0)
        return 6;
    if(COL3 == 0)
        return 9;
    if(COL4 == 0)
        return 12;

    return 0;

}

unsigned char read_mat_kp(unsigned char trig)
{
    static unsigned char key;
    static unsigned char flag = 0;
    static unsigned delay = 0;

    if(trig == LEVEL)
    {
        return scan_keys();
    }
    else if(trig == EDGE)
    {
        key = scan_keys();
        if(key != 0 && flag == 0)
        {
            flag = 1;
            return key;
        }
        else if(key == 0)
        {
            flag = 0;
        }
    }
    return 0;
}