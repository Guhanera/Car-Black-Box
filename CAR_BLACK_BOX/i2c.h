#ifndef I2C_H
#define I2C_H

#include <xc.h>

#define _XTAL_FREQ 20000000

void init_i2c(void);

void i2c_start(void);

void i2c_repeated_start(void);

unsigned char i2c_write(unsigned char data);

unsigned char i2c_read(unsigned char ack);

void i2c_stop(void);

#endif