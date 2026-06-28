#ifndef PASSWORD_H
#define PASSWORD_H

#include <xc.h>
#include "lcd.h"
#include "matrix_keypad.h"
#include "menu_operations.h"
#include <stdint.h>

#define _XTAL_FREQ 20000000

#define SUCCESS 1
#define FAILURE 0

int enter_password(void);
int change_password(void);

#endif