#include "menu_operations.h"
#include <stdint.h>

extern unsigned char toggle_disp_flag;
extern unsigned char collision_flag;
extern uint8_t log_count;
extern char time[9];

char* menu_options[] ={"View log","Clear log","Download log","Set Time","Change Password"};

char* my_strcpy(char *d,char *s)
{
    char *ptr = d;
    while(*s)
    {
        *d = *s;
        d++;
        s++;
    }
    *d = '\0';

    return ptr;
}

void set_time()
{
    unsigned char field = 0;
    unsigned int blink_flag = 0;

    while(1)
    {
        //  Read matrix keys
        unsigned char key = read_mat_kp(EDGE);

        //  Write the updated time to the RTC registers
        if(key == UPDATE_TIME)
        {
            uint8_t second = (uint8_t)((time[6] - '0') << 4) | (time[7] - '0');
            uint8_t minute = (uint8_t)((time[3] - '0') << 4) | (time[4] - '0');
            uint8_t hour = (uint8_t)((time[0] - '0') << 4) | (time[1] - '0');

            write_ds1307(SEC_ADDR, second);
            write_ds1307(MIN_ADDR, minute);
            write_ds1307(HOUR_ADDR, hour);

            CLEAR_DISP;

            break;
        }

        //  Change the field (HH, MM, SS)
        if(key == FIELD_KEY)
        {
            field = (field + 1) % 3;
        }

        //  Increment the value on the field
        if(key == INC_KEY)
        {
            if(field == SEC_FIELD)  //  Increment and rollback to 0 on reaching 60
            {
                time[7]++;
                if(time[7] > '9')
                {
                    time[7] = '0';
                    time[6]++;
                    if(time[6] > '5')
                    {
                        time[6] = '0';
                    }
                }
            }
            else if(field == MIN_FIELD)     //  Increment and rollback to 0 on reaching 60
            {
                time[4]++;
                if(time[4] > '9')
                {
                    time[4] = '0';
                    time[3]++;
                    if(time[3] > '5')
                    {
                        time[3] = '0';
                    }
                }
            }
            else if(field == HR_FIELD)      //  Increment and rollback to 0 on reaching 23
            {
                time[1]++;
                if(time[1] > '9' || (time[0] == '2' && time[1] == '4'))
                {
                    time[1] = '0';
                    time[0]++;
                    if(time[0] > '2')
                    {
                        time[0] = '0';
                    }
                }
            }
        }

        //  Decrement the value on the field
        if(key == DEC_KEY)
        {
            if(field == SEC_FIELD)  //  Decrement and rollback to 59 on reaching 0
            {
                time[7]--;
                if(time[7] < '0')
                {
                    time[7] = '9';
                    time[6]--;
                    if(time[6] < '0')
                    {
                        time[6] = '5';
                    }
                }
            }
            else if(field == MIN_FIELD)   //    Decrement and rollback to 59 on reaching 0
            {
                time[4]--;
                if(time[4] < '0')
                {
                    time[4] = '9';
                    time[3]--;
                    if(time[3] < '0')
                    {
                        time[3] = '5';
                    }
                }
            }
            else if(field == HR_FIELD)  //  Decrement and rollback to 23 on reaching 0
            {
                time[1]--;
                if(time[1] < '0')
                {
                    if(time[0] == '0')
                    {
                        time[1] = '3';
                    }
                    else
                    {
                        time[1] = '9';
                    }
                    time[0]--;
                    if(time[0] < '0')
                    {
                        time[0] = '2';
                    }
                }
            }
        }

        static unsigned int delay = 0;
        static unsigned char blink_flag = 0;

        if(delay++ >= 250)
        {
            delay = 0;
            blink_flag = !blink_flag;
        }

        //  Blink the targeted field
        if(blink_flag)
        {
            if(field == SEC_FIELD)
            {
                lcd_putstr("  ", 1, 14);
            }
            else if(field == MIN_FIELD)
            {
                lcd_putstr("  ", 1, 11);
            }
            else if(field == HR_FIELD)
            {
                lcd_putstr("  ", 1, 8);
            }        }
        else
        {
            lcd_putstr("SET     HH:MM:SS", 0, 0);
            lcd_putstr("TIME", 1, 0);
            lcd_putstr(time, 1, 8);
        }
    }
}

void view_logs(void)
{
    //  If log count == 0 -> no logs and return to Menu Page
    if(log_count == 0)
    {
        puts("No logs\r\n");
        lcd_putstr("No logs present",0,1);
        __delay_ms(1000);

        CLEAR_DISP;
        return;
    }

    //  Buffer to store all the available logs
    char logs[MAX_LOG_COUNT][17];

    uint8_t idx = 0;

    while(idx < log_count)
    {
        //  As we stored logs in address of multiples of 10 -> read logs from address of multiples of 10
        uint8_t eeprom_addr = idx * 10;

        //  Buffer to store the read values
        //  As we have stored 10 values for each log -> we need to retrieve 10 values
        char log_buf[11];
        uint8_t len;

        i2c_eeprom_page_read(eeprom_addr, log_buf, &len);
        log_buf[10] = '\0';

        logs[idx][0] = idx + 1 + '0';   // Log index
        logs[idx][1] = ' ';

        int i = 0;

        //  Reframe by adding Colon(:) and inter-spaces
        for(int j = 2; j < 16; j++)
        {
            if(j == 4 || j == 7)
            {
                logs[idx][j] = ':';
            }
            else if(j == 10 || j == 12)
            {
                logs[idx][j] = ' ';
            }
            else
            {
                logs[idx][j] = log_buf[i++];
            }
        }

        logs[idx][16] = '\0';

        idx++;
    }

    int top = 0;

    while(1)
    {
        //  Read matrix keys
        unsigned char key = read_mat_kp(EDGE);

        if(key == EXIT)     //  Exit to Menu page
        {
            CLEAR_DISP;
            return;
        }
        else if(key == SCROLL_UP)   //  Scroll up the page
        {
            if(top > 0)
            {
                top--;
                CLEAR_DISP;
            }
        }
        else if(key == SCROLL_DOWN)     //  Scroll down the page
        {
            if(top < (log_count - 2))
            {
                top++;
                CLEAR_DISP;
            }
        }

        //  Display two logs at a time
        lcd_putstr(logs[top], 0, 0);

        if(top + 1 < log_count)
        {
            lcd_putstr(logs[top + 1], 1, 0);
        }
    }
}

void clear_logs()
{
    //  Reset the log count to 0
    log_count = 0;
    lcd_putstr("Cleared Logs", 0, 1);
    __delay_ms(1500);
    CLEAR_DISP;
}

void download_logs()
{
    //  If no logs present -> return to Menu page
    if(log_count == 0)
    {
        puts("No logs\r\n");
        lcd_putstr("No logs present",0,1);
        __delay_ms(1000);

        CLEAR_DISP;
        return;
    }

    unsigned char eeprom_addr = 0x00;
    uint8_t count = 0;

    //  Buffer to store the read values
    char buf[17];
    puts("  TIME    G  SPD\r\n");

    while(count < log_count)
    {
        char log_buf[11];
        uint8_t len;

        //  Read the values from address in multiples of 10
        eeprom_addr = count * 10;
        i2c_eeprom_page_read(eeprom_addr, log_buf, &len);   //  Read values from the address pf EEPROM
        log_buf[10] = '\0';

        int i = 0;

        //  Reframe the buffer by adding colon(:) and space(' ')
        for(int k=0;k<16;k++)
        {
            if(k == 2 || k == 5)
            {
                buf[k] = ':';
            }
            else if(k == 8 || k == 9 || k == 11 || k == 12)
            {
                buf[k] = ' ';
            }
            else
            {
                buf[k] = log_buf[i++];
            }
        }
        buf[16] = '\0';

        //  Send the data to UART
        puts(buf);
        puts("\r\n");

        count++;
    }

    //  Send to terminal
    puts("               \r\n");
    puts("Logs downloaded successfully\r\n");

    //  Send to LCD
    lcd_putstr("Logs downloaded", 0, 0);
    lcd_putstr("successfully", 1, 0);
    __delay_ms(2000);

    CLEAR_DISP;
}

void disp_menu(void)
{
    /*
    <--- MENU PAGE --->

    1. View logs
    2. Clear logs
    3. Download logs
    4. Set time
    5. Change password
    */

    CLEAR_DISP;

    int i = 0;
    int j = 0;

    while(1)
    {
        unsigned char key = read_mat_kp(EDGE);  //  Read matrix keys
        __delay_ms(50);

        //  If toggle key pressed -> Toggle the display to Dashboard page
        if(key == TOGGLE_DISP)
        {
            toggle_disp_flag = !toggle_disp_flag;
            CLEAR_DISP;
            return;
        }

        //  Scroll up the Menu page
        if(key == SCROLL_UP)
        {
            if(i != 0 || j != 0)
            {
                j--;
                if(j < 0)
                {
                    j = 1;
                    if(i > 0)
                    {
                        i--;
                        CLEAR_DISP;
                    }
                }
            }
        }
        //  Scroll down the Menu page
        else if(key == SCROLL_DOWN)
        {
            if(i != 3 || j != 1)
            {
                j++;
                if(j > 1)
                {
                    j = 0;
                    if(i < 3)
                    {
                        i++;
                        CLEAR_DISP;
                    }
                }
            }
        }
        //  Enter the option targeted by arrow
        else if(key == ENTER)
        {
            int option = i + j;

            CLEAR_DISP;

            //  State machine
            switch(option)
            {
                //  Enter : View logs
                case 0:
                view_logs();
                break;

                //  Enter : Clear logs
                case 1:
                clear_logs();
                break;

                //  Enter : Download logs
                case 2:
                download_logs();
                break;

                //  Enter : Set time page
                case 3:
                set_time();
                break;

                //  Enter : Change password process
                case 4:
                //  If change password -> Failure -> Again Change password
                if(change_password() == FAILURE)
                {
                    CLEAR_DISP;

                    lcd_putstr("PWD NOT MATCH", 0, 0);
                    lcd_putstr("TRY AGAIN", 1, 4);
                    __delay_ms(1500);

                    change_password();
                }
                break;

                default:
                break;
            }
        }
        else if(key == EXIT)    //  Exit to Dashboard page
        {
            CLEAR_DISP;
            toggle_disp_flag = 0;
            break;
        }

        //  Display the Menu options
        lcd_putstr(menu_options[i], 0, 2);
        lcd_putstr(menu_options[i+1], 1, 2);

        //  Display Arrow to select the field
        if(j == 0)
        {
            lcd_putch(0X7E, 0, 0);
            lcd_putch(' ', 1, 0);
        }
        else if(j == 1)
        {
            lcd_putch(0X7E, 1, 0);
            lcd_putch(' ', 0, 0);
        }
    }
}