# 🚘 Car Black Box

## Overview

The **Car Black Box** is an embedded system designed to monitor and record critical vehicle events. It continuously logs the vehicle's **speed**, **gear position**, and **timestamp** whenever a gear change occurs. In the event of a collision, the system immediately records the collision data, forces the vehicle state to **Neutral**, sets the speed to **0 km/h**, and disables further speed and gear updates until the system is reset.

The project also provides a password-protected menu interface for viewing, managing, and downloading stored logs, making it a compact simulation of an automotive event data recorder.

---

## Features

* Real-time dashboard displaying speed and gear position
* Event logging for every gear change
* Collision detection and logging
* Circular EEPROM storage (maximum 10 logs)
* Password-protected menu system
* RTC-based timestamping using DS1307
* UART-based log download
* EEPROM-based password storage
* Automatic system reset after multiple incorrect password attempts

---

## Hardware Used

* **Microcontroller:** PIC18F4580
* **EEPROM:** 24C04 (I²C)
* **RTC:** DS1307 (I²C)
* **16×2 LCD Display**
* **Potentiometer** (Speed Simulation)
* **Push Buttons**

  * Gear Up
  * Gear Down
  * Collision
  * Navigation Keys
* UART Terminal

---

## Dashboard

The dashboard continuously displays:

* Current Time (RTC)
* Vehicle Speed
* Gear Position

### Speed

* Speed is simulated using a potentiometer.
* ADC is used to convert the analog value into speed.

### Gear Position

Two push buttons are used:

* Gear Up
* Gear Down

Every gear change is logged into EEPROM along with:

* Time
* Speed
* Gear Position

---

## Collision Detection

A dedicated collision button is used to simulate an accident.

When a collision occurs:

* Collision event is logged immediately.
* Gear is automatically changed to **Neutral**.
* Speed becomes **0 km/h**.
* Further speed calculation is disabled.
* Gear changes are ignored until the system is reset.

This ensures that the crash information is preserved without being overwritten by subsequent inputs.

---

## EEPROM Logging

* Logs are stored in the external **24C04 EEPROM**.
* Each log contains:

  * Time
  * Speed
  * Gear Position
* Maximum storage:

  * **10 logs**
* Once the EEPROM becomes full, the system performs **circular buffering (rollover)** by overwriting the oldest log with the newest one.

---

## User Interface

The system consists of two pages:

### 1. Dashboard Page

Displays real-time information:

* Time
* Speed
* Gear Position

---

### 2. Menu Page

The user must enter the correct password to access the menu.

If the password matches, the following options are available:

1. View Logs
2. Clear Logs
3. Download Logs
4. Set Time
5. Change Password

---

## Password Protection

* Password is stored securely in EEPROM.
* Maximum **5 incorrect attempts** are allowed.
* If all attempts are exhausted, the microcontroller automatically **resets** to prevent unauthorized access.

---

## Menu Functions

### View Logs

Displays all stored logs from EEPROM, including:

* Timestamp
* Speed
* Gear Position

---

### Clear Logs

Deletes all stored log entries from EEPROM.

---

### Download Logs

Transfers all stored logs to a PC terminal via **UART** for analysis and backup.

---

### Set Time

Allows the user to update the current date and time stored in the **DS1307 RTC**.

---

### Change Password

Allows the user to change the login password.

The updated password is saved permanently in the **24C04 EEPROM**.

---

## Technologies Used

* Embedded C
* MPLAB X IDE
* XC8 Compiler
* ADC
* I²C Communication
* UART Communication
* EEPROM Interfacing
* RTC (DS1307)
* LCD Interfacing
* Interrupts
* GPIO Programming

---

## Project Workflow

1. Read speed from the potentiometer using ADC.
2. Detect gear changes using push buttons.
3. Store a log entry in EEPROM whenever the gear changes.
4. Continuously display real-time speed and gear on the dashboard.
5. Detect collision events and log them immediately.
6. Protect menu access using a password.
7. Allow the user to view, clear, download logs, set RTC time, and change the password.
8. Maintain only the latest 10 logs using circular EEPROM storage.

---

## Learning Outcomes

* Embedded firmware development using PIC18F4580
* EEPROM (24C04) interfacing over I²C
* RTC (DS1307) interfacing
* ADC-based sensor processing
* UART communication
* Password authentication
* Circular buffer implementation
* Event data logging
* Menu-driven embedded user interface
* Real-time embedded system design
