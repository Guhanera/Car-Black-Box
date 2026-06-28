#ifndef MENU_OP
#define MENU_OP

#include <stdint.h>
#include "adc.h"
#include "i2c.h"
#include "ds1307.h"
#include "i2c_eeprom.h"
#include "lcd.h"
#include "matrix_keypad.h"
#include "uart.h"
#include "dashboard_operations.h"
#include "password.h"

#define SEC_FIELD   0
#define MIN_FIELD   1
#define HR_FIELD    2

char* my_strcpy(char *d, char *s);

void set_time(void);
void view_logs(void);
void clear_logs(void);
void download_logs(void);

void disp_menu(void);

#endif