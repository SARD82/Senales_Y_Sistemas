from machine import Pin, PWM
import time, math

# ===== ÚNICA CONSTANTE A CAMBIAR =====
ZETA = 1      # < 1 subamortiguado | = 1 crítico | > 1 sobreamortiguado
# =====================================

WN = 2 * math.pi * 0.4      # oscilación más lenta: ~0.4 Hz
T  = 0.01
N  = 1000                   # 10 s por escalón
Y_BAJO, Y_ALTO = 0.3, 0.7   # con ZETA = 0.2: brillo entre ~0.09 y ~0.91
CICLOS = 3
GAMMA = 2.2                 # corrección para la percepción del ojo

K_ROJO = 0.5
K_AZUL = 1.0

rojo = PWM(Pin(23), freq=1000)
azul = PWM(Pin(21), freq=1000)
Pin(22, Pin.OUT).value(1)                   # verde apagado (ánodo común)

def brillo(led, nivel):
    nivel = max(0.0, min(1.0, nivel))
    duty = nivel ** GAMMA                   # brillo percibido -> PWM
    led.duty_u16(int((1 - duty) * 65535))   # invertido por ánodo común

a = 2 * ZETA * WN * T
b = (WN * T) ** 2
D = 1 + a + b

y1 = y2 = Y_BAJO

for ciclo in range(CICLOS):
    for u in (Y_ALTO, Y_BAJO):
        for n in range(N):
            y = ((2 + a) * y1 - y2 + b * u) / D   # ecuación en diferencias
            brillo(rojo, K_ROJO * y)
            brillo(azul, K_AZUL * y)
            y2, y1 = y1, y
            time.sleep(T)

brillo(rojo, 0)
brillo(azul, 0)