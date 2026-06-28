#include "i2c_eeprom.h"

void i2c_eeprom_write(unsigned char addr,uint8_t data)
{
    i2c_start();
    i2c_write(EEPROM_WRITE_ADDR);
    i2c_write(addr);
    i2c_write(data);
    i2c_stop();

    __delay_ms(10);
}

void i2c_eeprom_page_write(unsigned char addr, uint8_t *data, uint8_t len)
{
    i2c_start();
    i2c_write(EEPROM_WRITE_ADDR);
    i2c_write(addr);

    for(int i=0;i<len;i++)
    {
        i2c_write(data[i]);
    }
    i2c_stop();
    __delay_ms(25);

}

void i2c_eeprom_page_read(unsigned char addr, char *data, uint8_t *len)
{
    i2c_start();
    i2c_write(EEPROM_WRITE_ADDR);
    i2c_write(addr);

    i2c_repeated_start();
    i2c_write(EEPROM_READ_ADDR);

    for(int i=0;i<9;i++)
    {
        data[i] = i2c_read(1);
    }
    data[9] = i2c_read(0);

    i2c_stop();

    *len = 10;
}


unsigned char i2c_eeprom_read(unsigned char addr)
{
    unsigned char ch;

    i2c_start();

    i2c_write(EEPROM_WRITE_ADDR);
    i2c_write(addr);

    i2c_repeated_start();
    i2c_write(EEPROM_READ_ADDR);

    ch = i2c_read(0);

    i2c_stop();

    return ch;
}