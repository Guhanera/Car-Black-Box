#ifndef SCI_H
#define SCI_H

#include <xc.h>
#include "lcd.h"

#define RX_PIN					TRISC7
#define TX_PIN					TRISC6

void init_uart(void);
void putch(unsigned char byte);
int puts(const char *s);

#endif