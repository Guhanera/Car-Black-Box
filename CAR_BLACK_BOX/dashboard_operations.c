#include "dashboard_operations.h"

extern unsigned char toggle_disp_flag;
extern unsigned char collision_flag;
extern uint8_t log_count;

char gear[] = {'N','1','2','3','4','5','6','R','C'};

char clock_reg[3];
char time[9];
static uint8_t curr_eeprom_addr;

uint16_t speed;
unsigned char gear_pos;

static void display_time(void)
{
	clock_reg[0] = read_ds1307(HOUR_ADDR);  //  Store the Hour
	clock_reg[1] = read_ds1307(MIN_ADDR);   //  Store the minute
    clock_reg[2] = read_ds1307(SEC_ADDR);   //  Store the seconds

	if (clock_reg[0] & 0x40)    //  Hour in 12-hr format
	{
		time[0] = '0' + ((clock_reg[0] >> 4) & 0x01);
		time[1] = '0' + (clock_reg[0] & 0x0F);
	}
	else                        //  Hour in 24-hr format
	{
		time[0] = '0' + ((clock_reg[0] >> 4) & 0x03);
		time[1] = '0' + (clock_reg[0] & 0x0F);
	}
	time[2] = ':';
	time[3] = '0' + ((clock_reg[1] >> 4) & 0x0F);   //  Minutes
	time[4] = '0' + (clock_reg[1] & 0x0F);
	time[5] = ':';
	time[6] = '0' + ((clock_reg[2] >> 4) & 0x0F);   //  Seconds
	time[7] = '0' + (clock_reg[2] & 0x0F);
	time[8] = '\0';

    lcd_putstr(time, 1, 0); //  Display the time in 24-hr format
}

static uint16_t disp_speed(void)
{
    if(collision_flag)      //  If collision -> speed = 0;
    {
        speed = 0;
    }
    else
    {
        uint32_t sum = 0;

        //  Averaging the adc_values
        for(unsigned char i = 0; i < 16; i++)
        {
            sum += read_adc(SPEED_ADC_CHANNEL);
        }

        uint16_t adc_val = (uint16_t)(sum >> 4);      // divide by 16

        speed = (uint16_t)((uint32_t)adc_val * MAX_SPEED / 1023U);  //  Calculate speed
    }

    //  String to display Speed
    char speed_str[12] = "SPEED : ";
    unsigned int temp = speed;
    int digits = 0;
    unsigned int n = temp;

    do
    {
        digits++;
        n /= 10;
    } while(n);

    int idx = 8 + digits - 1;

    do
    {
        speed_str[idx--] = (temp % 10) + '0';
        temp /= 10;
    } while(temp);

    speed_str[8 + digits] = '\0';

    //  Disp speed
    if(speed < 9)
    {
        lcd_putstr("  ", 1, 14);
    }
    else if(speed < 99)
    {
        lcd_putstr(" ", 1, 15);
    }

    lcd_putstr(speed_str + 8, 1, 13);

    //  Send speed in UART
    static unsigned int delay = 0;

    if(delay++ > 10)
    {
        puts(speed_str);
        puts("\r\n");
        delay=  0;
    }

    return speed;
}

static unsigned char get_gear_pos()
{
    static unsigned char idx = 0;
    unsigned char key = read_mat_kp(EDGE);  //  Read matrix switches

    if(key == TOGGLE_DISP)  //  If toggle key pressed -> toggle to menu page
    {
        toggle_disp_flag = !toggle_disp_flag;
        return TOGGLE_DISP;
    }

	// 	Get gear position and for every gear change -> Log data
    if(!collision_flag)
    {
        if(key == GEAR_UP && idx < 7)   //  Increment Gear
        {
            idx++;
            gear_pos = gear[idx];
            lcd_putch(gear[idx], 1, 10);
            log_data();                 //  Log data
        }
        else if(key == GEAR_DOWN && idx > 0)    //  Decrement gear and log data
        {
            idx--;
            gear_pos = gear[idx];
            lcd_putch(gear[idx], 1, 10);
            log_data();
        }
        else if(key == COLLISION)       //  If collision -> log data and make gear NEutral and Speed = 0
        {
            gear_pos = 'C';
            log_data();
            collision_flag = 1;

            speed = 0;
            idx = 0;

            lcd_putstr("0  ",1,13);
        }
    }
    lcd_putch(gear[idx], 1, 10);


	//	Disp Gear in UART
    static unsigned int delay = 0;

    if(delay++ > 10)
    {
        puts("GEAR : ");
        putch(gear[idx]);
        puts("\r\n");

        delay = 0;
    }

    return idx;
}

static void log_data(void)
{
    static uint8_t idx = 0;

    //  10 bytes of data is stored so we take multiples of 10 as address
    curr_eeprom_addr = idx * 10;

    //  Buffer which contains the data to be logged int the format [HOUR(HH) MINUTE(MM) SECOND(SS) GEAR(G) SPEED(SPD)]

    char log_buf[11];
    int k = 0;

    //  Store time in log buffer without colon(:)
    for(int i=0;i<8;i++)
    {
        if(i != 2 && i != 5)
        {
            log_buf[k++] = time[i];
        }
    }

    log_buf[k++] = gear_pos;    //  Store gear in log buffer

    // Store Speed in log buffer
    log_buf[k++] = (char)(speed / 100) + '0';
    log_buf[k++] = ((speed / 10) % 10) + '0';
    log_buf[k++] = (speed % 10) + '0';

    log_buf[k] = '\0';

    //  Store the log buffer in EEPROM
    for(int i=0;i<k;i++)
    {
        i2c_eeprom_write(curr_eeprom_addr, log_buf[i]);
        curr_eeprom_addr = (curr_eeprom_addr + 1) % TOTAL_BYTES;
    }

    log_count++;    //  Increment the log count
    idx++;

    //  If log count exceeds Max log count -> rollover to 0 and log count -> Max log count
    if(idx > MAX_LOG_COUNT)
    {
        idx = 0;
    }

    if(log_count > MAX_LOG_COUNT)
    {
        log_count = 10;
    }
}

void disp_dashboard_info(void)
{
    lcd_putstr("TIME", 0, 2);
    lcd_putstr("SPD", 0, 13);
    lcd_putch('G', 0, 10);

    while(1)
    {
        //  Get time, speed and gear position
        display_time();

        disp_speed();

        if(get_gear_pos() == TOGGLE_DISP)
        {
            return;
        }
    }
}