from machine import Pin, PWM
import time, math

# ============ CONSTANTES A CAMBIAR ============
ZETA   = 0.5            # < 1 subamortiguado | = 1 crítico | > 1 sobreamortiguado
METODO = "diferencias"  # "diferencial" o "diferencias": cuál controla el LED
# ==============================================

WN = 2 * math.pi * 0.4      # frecuencia natural (~0.4 Hz)
T  = 0.01                   # periodo de muestreo: 10 ms
N  = 250                    # 2s por escalón 
Y_BAJO, Y_ALTO = 0.3, 0.7
CICLOS = 3
GAMMA = 2.2
IMPRIMIR_CADA = 10

azul = PWM(Pin(21), freq=1000)
Pin(23, Pin.OUT).value(1)                   # rojo apagado (ánodo común)
Pin(22, Pin.OUT).value(1)                   # verde apagado (ánodo común)

def brillo(nivel):
    nivel = max(0.0, min(1.0, nivel))
    duty = nivel ** GAMMA                   # corrección de percepción
    azul.duty_u16(int((1 - duty) * 65535))  # invertido por ánodo común

# ---------- 1) ECUACIÓN DIFERENCIAL ----------
# y'' + 2*zeta*wn*y' + wn^2*y = wn^2*u
def derivadas(y, v, u):
    dy = v
    dv = WN**2 * (u - y) - 2 * ZETA * WN * v
    return dy, dv

# ---------- 2) ECUACIÓN EN DIFERENCIAS ----------
# y[n] = ((2 + a)*y[n-1] - y[n-2] + b*u[n]) / (1 + a + b)
a = 2 * ZETA * WN * T
b = (WN * T) ** 2
D = 1 + a + b

def diferencias(y1, y2, u):
    return ((2 + a) * y1 - y2 + b * u) / D

# ---------- Entrada según el tipo de sistema ----------
if ZETA >= 1:
    entradas = [Y_ALTO]                     # un solo escalón, sin regresar
    tipo_sistema = "sobreamortiguado" if ZETA > 1 else "críticamente amortiguado"
else:
    entradas = [Y_ALTO, Y_BAJO] * CICLOS    # sube y baja varias veces
    tipo_sistema = "subamortiguado"

print("Sistema", tipo_sistema, "| zeta =", ZETA, "| método:", METODO)

# Condiciones iniciales (iguales para ambas ecuaciones)
y_c, v_c = Y_BAJO, 0.0          # diferencial: brillo y velocidad
y1 = y2 = Y_BAJO                # diferencias: y[n-1], y[n-2]

try:
    brillo(Y_BAJO)              # nivel inicial antes del escalón
    time.sleep(2)

    print("n\tdiferencial\tdiferencias")
    k = 0
    for u in entradas:
        extremo = None
        for n in range(N):
            # 1) Ecuación diferencial, integrada con Euler semi-implícito
            dy, dv = derivadas(y_c, v_c, u)
            v_c = v_c + T * dv
            y_c = y_c + T * v_c

            # 2) Ecuación en diferencias
            y_d = diferencias(y1, y2, u)
            y2, y1 = y1, y_d

            y = y_c if METODO == "diferencial" else y_d
            brillo(y)

            if extremo is None:
                extremo = y
            elif u == Y_ALTO:
                extremo = max(extremo, y)
            else:
                extremo = min(extremo, y)

            if k % IMPRIMIR_CADA == 0:
                print("{}\t{:.4f}\t{:.4f}".format(k, y_c, y_d))
            k += 1
            time.sleep(T)

        tipo = "máximo" if u == Y_ALTO else "mínimo"
        print(">>> Escalón a {}: {} alcanzado = {:.4f}".format(u, tipo, extremo))

    print("Fin. El LED se queda en su valor final (Ctrl + C para apagar).")
    while True:
        time.sleep(1)

except KeyboardInterrupt:
    brillo(0)