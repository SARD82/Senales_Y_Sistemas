from machine import Pin, PWM
import time, math

# ===== ÚNICA CONSTANTE A CAMBIAR =====
ZETA = 0.3      # < 1 subamortiguado | = 1 crítico | > 1 sobreamortiguado
# =====================================

WN = 2 * math.pi * 0.5      # frecuencia natural (~0.5 Hz, visible)
T  = 0.01                   # periodo de muestreo: 10 ms
N  = 600                    # muestras por escalón (6 s)
Y_BAJO, Y_ALTO = 0.35, 0.75 # niveles de brillo (diseñados para no apagarse)
CICLOS = 3                  # cuántas veces sube y baja

# Rojo controlado; verde y azul apagados (ánodo común: pin en alto = apagado)
led = PWM(Pin(23), freq=1000)
Pin(22, Pin.OUT).value(1)
Pin(21, Pin.OUT).value(1)

def brillo(nivel):                          # 0.0 apagado, 1.0 máximo
    nivel = max(0.0, min(1.0, nivel))
    led.duty_u16(int((1 - nivel) * 65535))  # invertido por ánodo común

# Coeficientes de la ecuación en diferencias
a = 2 * ZETA * WN * T
b = (WN * T) ** 2
D = 1 + a + b

y1 = y2 = Y_BAJO            # condiciones iniciales: y[n-1], y[n-2]

for ciclo in range(CICLOS):
    for u in (Y_ALTO, Y_BAJO):          # escalón de subida y de bajada
        for n in range(N):
            y = ((2 + a) * y1 - y2 + b * u) / D   # ecuación en diferencias
            brillo(y)                              # nuevo valor de PWM
            y2, y1 = y1, y                         # recorre las muestras
            time.sleep(T)

brillo(0)