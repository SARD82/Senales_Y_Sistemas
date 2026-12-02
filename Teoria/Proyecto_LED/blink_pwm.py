from machine import Pin, PWM
import time

led = PWM(Pin(2), freq=1000)

for _ in range(3):
    for d in range(0, 65536, 1024):
        led.duty_u16(d)
        time.sleep(0.01)
    for d in range(65535, -1, -1024):
        led.duty_u16(d)
        time.sleep(0.01)

led.duty_u16(0)