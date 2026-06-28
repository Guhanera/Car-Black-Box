#ifndef I2C_EEPROM_H
#define I2C_EEPROM_H

#include <stdint.h>
#include "i2c.h"

#define _XTAL_FREQ 20000000

#define EEPROM_READ_ADDR   0XA1
#define EEPROM_WRITE_ADDR  0XA0

void i2c_eeprom_write(unsigned char addr,uint8_t data);
void i2c_eeprom_page_write(unsigned char addr, uint8_t *data, uint8_t len);

unsigned char i2c_eeprom_read(unsigned char addr);
void i2c_eeprom_page_read(unsigned char addr, char *data, uint8_t *len);

#endif