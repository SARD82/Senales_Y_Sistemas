from machine import Pin, PWM

PWM(Pin(21)).deinit()            # quita el PWM del pin azul
for p in (21, 22, 23):
    Pin(p, Pin.OUT, value=1)     # alto = apagado (ánodo común)
print("LED apagado")