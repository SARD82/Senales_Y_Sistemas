from machine import Pin
import time
led = Pin(2, Pin.OUT)
for i in range(10):
    led.value(not led.value())
    time.sleep(0.5)