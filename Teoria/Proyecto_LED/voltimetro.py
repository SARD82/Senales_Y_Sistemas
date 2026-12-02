from machine import Pin, ADC
import time

# Los tres colores en "encendido" (ánodo común: pin en bajo = prende)
for p in (23, 22, 21):
    Pin(p, Pin.OUT).value(0)

punta = ADC(Pin(32))
punta.atten(ADC.ATTN_11DB)   # permite medir de 0 a ~3.3 V

while True:
    print("Voltaje:", round(punta.read_uv() / 1_000_000, 2), "V")
    time.sleep(0.5)