#include "password.h"

char password[10] = "11111111";
extern uint8_t max_password_attempts;
extern uint8_t attempts;

int my_strcmp(char *str1, char *str2)
{
    while(*str1)
    {
        if(*str1 != *str2)
        {
            return FAILURE;
        }
        str1++;
        str2++;
    }
    return SUCCESS;
}

int enter_password(void)
{
    CLEAR_DISP;

    char temp[9];
    unsigned char i = 0;
    unsigned char match_flag = 0;
    unsigned int delay = 0;
    unsigned char toggle_flag = 0;

    lcd_putstr("Enter Password:", 0, 0);
    __delay_ms(500);

    while(1)
    {
        if(match_flag)  //  Password matched -> Return SUCCESS
        {
            CLEAR_DISP;
            __delay_us(100);

            lcd_putstr("Password match", 0, 0);
            lcd_putstr("Successfully", 1, 0);

            __delay_ms(1000);

            return SUCCESS;
        }

        if(attempts == max_password_attempts && !match_flag)    //  Max attempts reached
        {
            CLEAR_DISP;
            __delay_us(100);

            lcd_putstr("No tries left", 0, 0);
            lcd_putstr("Reset board", 1, 0);

            __delay_ms(2000);

            return FAILURE;
        }

        while(attempts < max_password_attempts)     //  Enter password
        {
            if(delay++ >= 500)
            {
                delay = 0;
                toggle_flag = !toggle_flag;
            }

            if(toggle_flag)
            {
                lcd_putch('_',1, i);
            }
            else
            {
                lcd_putch(' ', 1, i);
            }

            unsigned char key = read_mat_kp(EDGE);
            __delay_ms(50);

            if(key == EXIT)
            {
                CLEAR_DISP;
                return FAILURE;
            }

            if(i<8 && (key != 0))   //  Enter password
            {
                temp[i] = key + '0';
                lcd_putch(key + '0', 1, i);
                __delay_ms(500);
                lcd_putch('*', 1, i);
                __delay_ms(200);
                i++;
            }

            if(i == 8)
            {
                temp[i] = '\0';

                //  Check password
                unsigned char flag = 0;
                for(int j=0;j<8;j++)
                {
                    if(temp[j] != password[j])
                    {
                        flag = 1;
                        break;
                    }
                }

                if(!flag)   //  If matched -> return Success
                {
                    match_flag = 1;
                    break;
                }

                if(flag)
                {
                    CLEAR_DISP;
                    __delay_us(100);

                    if(max_password_attempts - attempts - 1 == 0)
                    {
                        CLEAR_DISP;
                        __delay_us(100);

                        lcd_putstr("No tries left", 0, 0);
                        lcd_putstr("Reset board", 1, 0);

                        __delay_ms(2000);

                        attempts++;

                        return FAILURE;
                    }

                    lcd_putstr("Wrong Password", 0, 0);
                    lcd_putch((max_password_attempts - attempts - 1) + '0', 1, 0);
                    lcd_putstr("tries left", 1, 2);
                    __delay_ms(2000);

                    CLEAR_DISP;
                    __delay_us(100);

                    lcd_putstr("Enter Password:", 0, 0);
                    __delay_ms(500);

                    i = 0;
                    attempts++;
                }
            }
        }
    }
}

int change_password(void)
{
    /*
    Take two buffers -> one for Enter passowrd and other for Re-enter password
    Compare both buffers -> If same -> change the original password with entered password
    */
    unsigned char i = 0;

    char buf1[10];
    char buf2[10];

    CLEAR_DISP;
    lcd_putstr("Enter new Pass", 0, 0);
    __delay_ms(500);

    //  Enter new password
    while(1)
    {
        //  Read matrix keys
        unsigned char key = read_mat_kp(EDGE);

        if(key == EXIT)     //  Return to Menu page
        {
            CLEAR_DISP;
            return 3;
        }

        if(key != 0)
        {
            buf1[i] = key + '0';    //  Append the pressed key to buffer
            lcd_putch(key + '0', 1, i);
            __delay_ms(500);
            lcd_putch('*', 1, i);
            __delay_ms(200);

            i++;

            if(i == 8)
            {
                buf1[i] = '\0';
                break;
            }
        }
    }

    //  Re-enter password

    CLEAR_DISP;
    lcd_putstr("Re-Enter Pass", 0, 0);
    i = 0;

    while(1)
    {
        //  Read matrix keys
        unsigned char key = read_mat_kp(EDGE);

        if(key != 0)
        {
            buf2[i] = key + '0';    //  Append the values to the buffer
            lcd_putch(key + '0', 1, i);
            __delay_ms(500);
            lcd_putch('*', 1, i);

            i++;

            if(i == 8)
            {
                buf2[i] = '\0';
                break;
            }
        }
    }

    //  If both password matches -> return Success else Failure
    if(my_strcmp(buf1, buf2) == SUCCESS)
    {
        CLEAR_DISP;

        lcd_putstr("Password changed",0, 0);
        lcd_putstr("successfully",1,0);
        __delay_ms(2000);

        my_strcpy(password, buf1);  //  Copy the newly entered password to Original password and reset the attempts
        attempts = 0;

        CLEAR_DISP;

        return SUCCESS;
    }
    return FAILURE;

}