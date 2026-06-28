/**
 * @file main.c
 * @author Guhan Era
 * @date 2026-06-13
 * @brief Car Black Box
 */

#include <stdint.h>
#include "adc.h"
#include "i2c.h"
#include "ds1307.h"
#include "i2c_eeprom.h"
#include "lcd.h"
#include "matrix_keypad.h"
#include "uart.h"
#include "dashboard_operations.h"
#include "menu_operations.h"
#include "password.h"

unsigned char toggle_disp_flag = 0;
unsigned char collision_flag = 0;
uint8_t max_password_attempts = 3;
uint8_t attempts = 0;
uint8_t log_count = 0;

void init_config()
{
    init_i2c();
    init_uart();
    init_adc();
    init_lcd();
    init_ds1307();
    init_mat_kp();
}

int main()
{
    init_config();

    while(1)
    {
        switch (toggle_disp_flag)
        {
            case 0:

                disp_dashboard_info();

                break;

            case 1:

                if(attempts < max_password_attempts)
                {
                    if(enter_password() == SUCCESS)     //  Correct Password
                    {
                        toggle_disp_flag = 1;
                        disp_menu();
                    }
                    else                //  if Exited without entering password
                    {
                        CLEAR_DISP;
                        toggle_disp_flag = 0;
                    }
                }
                else        //  If max attempts reached -> No Login
                {
                    toggle_disp_flag = 0;
                }

                break;

            default:
                break;
        }
    }
}
