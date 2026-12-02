from machine import Pin, PWM
import time

rojo  = PWM(Pin(23), freq=1000)
verde = PWM(Pin(22), freq=1000)
azul  = PWM(Pin(21), freq=1000)
colores = [("rojo", rojo), ("verde", verde), ("azul", azul)]

def brillo(led, nivel):
    led.duty_u16(int((1 - nivel) * 65535))   # ánodo común

for nombre, led in colores:
    for _, otro in colores:
        brillo(otro, 0)
    print("Encendiendo", nombre)
    brillo(led, 0.2)
    time.sleep(5)

for _, led in colores:
    brillo(led, 0)