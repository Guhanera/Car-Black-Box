#ifndef DASH_OP_H
#define DASH_OP_H

#include <xc.h>
#include "adc.h"
#include "i2c.h"
#include "ds1307.h"
#include "i2c_eeprom.h"
#include "lcd.h"
#include "matrix_keypad.h"
#include "uart.h"
#include <stdint.h>
#include "menu_operations.h"
#include "i2c_eeprom.h"
#include "password.h"

#define SPEED_ADC_CHANNEL   4
#define MAX_LOG_COUNT       10
#define TOTAL_BYTES         100U
#define MAX_SPEED           250

#define HAZARD_LIGHT_ON()   (PORTB = PORTB | 0XC3)
#define HAZARD_LIGHT_OFF()  (PORTB = PORTB & ~0XC3)

static void display_time(void);

static void log_data(void);

static uint16_t disp_speed(void);

static unsigned char get_gear_pos(void);

void disp_dashboard_info(void);

#endif