from machine import Pin, PWM
import time, math

# Constantes generales 
WN_INICIAL = 0.4    # Frecuencia inicial: ~0.4 Hz
T = 0.01
Y_BAJO, Y_ALTO = 0.3, 0.7 
GAMMA = 2.2         # Corrección para que el ojo pueda observar la luz del led

K_ROJO = 0.05
K_AZUL = 1.0

# Configuración de pines PWM para el ESP32
rojo = PWM(Pin(23, Pin.OUT), freq=1000)
azul = PWM(Pin(21, Pin.OUT), freq=1000)
Pin(22, Pin.OUT).value(1)                   # verde apagado (ánodo común)

def brillo(led, nivel): 
    """Convierte el nivel de la ecuación matemática a un ciclo de trabajo (duty)"""
    nivel = max(0.0, min(1.0, nivel))
    duty = nivel ** GAMMA                   # brillo percibido -> PWM
    # duty para ESP32: 0 a 1023 (en lugar de u16)
    led.duty(int((1 - duty) * 1023))  # invertido por ánodo común

def constantes(wn):
    """Recalcula las constantes de la ecuación en diferencias según el WN."""
    a = 2 * ZETA * wn * T
    b = (wn * T) ** 2
    D = 1 + a + b
    return a, b, D

def pulsos(wn, a, b, D):
    """Ejecuta un ciclo de pulsos (alto y bajo) con la frecuencia actual."""
    y1 = y2 = Y_BAJO
    # Se reduce N dinámicamente si WN es mayor para evitar ciclos muy grandes
    N = int(100 * (0.4 / wn)) if wn > 0 else 100

    for u in (Y_ALTO, Y_BAJO):
        for _ in range(N):
            y = ((2 + a) * y1 - y2 + b * u) / D  # ecuación en diferencias
            brillo(rojo, K_ROJO * y)
            brillo(azul, K_AZUL * y)
            y2, y1 = y1, y
            time.sleep(T)

def preconfiguracion():
    """Ejecuta el sistema con valores fijos predeterminados."""
    zeta_base = 0.2 
    wn_base = WN_INICIAL * 2 * math.pi
    a, b, D = constantes(zeta_base, wn_base)
    
    print(f"\n--- Modo Preconfigurado ---")
    print(f"ZETA = {zeta_base} (Subamortiguado)")
    
    try:
        while True:
            pulsos(wn_base, a, b, D)
    except KeyboardInterrupt:
        return

def pruebas():
    """Cambia ZETA en tiempo real."""
    print(f"\n--- Modo de Pruebas ---")
    print("Salir al menú principal (Ctrl+C).")
    
    wn_actual = WN_INICIAL * 2 * math.pi
    zeta_actual = 0.2
    a_actual, b_actual, D_actual = constantes(zeta_actual, wn_actual)

    try:
        while True:
            # Ejecuta un pulso completo
            pulsos(wn_actual, a_actual, b_actual, D_actual)
            
            # Nuevo valor de ZETA
            entrada = input("\nIngresa nuevo valor para ZETA o Enter para mantener: ")
            
            if entrada.strip():
                try:
                    zeta_actual = float(entrada)
                    a_actual, b_actual, D_actual = constantes(zeta_actual, wn_actual)
                    
                    # Clasificación para retroalimentación en consola
                    if zeta_actual < 1:
                        tipo = "Subamortiguado (oscilará)"
                    elif zeta_actual == 1:
                        tipo = "Críticamente amortiguado (rápido sin oscilar)"
                    else:
                        tipo = "Sobreamortiguado (lento sin oscilar)"

                    print(f"ZETA actualizado a: {zeta_actual} -> Sistema {tipo}")
                except ValueError:
                    print("Entrada no válida. Manteniendo ZETA actual.")
    except KeyboardInterrupt:
        return

# Main
try:
    while True:
        print("\n" + "="*30) # impresión de línea para separar secciones
        print("SELECCIONe EL MODO:")
        print("1. Ejecutar preconfiguración (ZETA = 0.2)")
        print("2. Ejecutar modo de pruebas (Cambiar ZETA)")
        print("3. Salir")
        print("="*30)
        
        seleccion = input("Opción (1/2/3): ")
        
        if seleccion == "1":
            preconfiguracion()
        elif seleccion == "2":
            pruebas()
        elif seleccion == "3":
            print("Saliendo del programa...")
            break
        else:
            print("Opción no válida. Intenta de nuevo.")

except KeyboardInterrupt:
    pass
finally:
    # Apaga los LEDs al salir
    brillo(rojo, 0)
    brillo(azul, 0)
    print("\nPrograma finalizado y LEDs apagados.")