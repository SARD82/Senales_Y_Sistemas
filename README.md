# Señales Y Sistemas

[English version](./README.en.md) | **Español**

<table>
  <tr>
    <td align="left" width="33%">
      <img height="200" src="https://imgur.com/rWisYF9.png" alt="UNAM logo rojo">
    </td>
    <td align="center" width="33%">
      <img height="200" src="https://imgur.com/aMA0OpO.png" alt="SARD logo">
    </td>
    <td align="right" width="33%">
      <img height="200" src="https://imgur.com/6ygRxl2.png" alt="FI logo rojo"> 
    </td>
  </tr>
</table>

Actividades de la materia **Señales Y Sistemas** de la Facultad de Ingeniería, UNAM.

## 📘 Aquí Podrás Encontrar:

- 🧪 **Prácticas de laboratorio** en MATLAB y Simulink.
- 📞 **Generación de tonos DTMF** (teclado telefónico).
- ⚡ **Respuesta al escalón** de sistemas eléctricos, mecánicos y térmicos.
- 🔁 **Discretización** de sistemas continuos y análisis de estabilidad (polos y ceros).
- 🎚️ **Filtro digital IIR** con ecuaciones en diferencias, comparado con su equivalente analógico.
- 🎵 **Proyecto de audio:** operaciones con señales para ocultar un mensaje dentro de una canción y recuperarlo.
- 💡 **Proyecto con ESP32:** un LED RGB que muestra la respuesta de un sistema de segundo orden.

## 🛠️ Tecnologías y conceptos aplicados

- **MATLAB** — `tf`, `step`, `lsim`, `c2d`, `pzmap`, `ilaplace`, `audioread`.
- **Simulink** — Modelado de un sistema mecánico rotacional.
- **MicroPython en ESP32** — PWM y ADC para controlar el LED y medir voltaje.
- **Sistemas LTI** en tiempo continuo y discreto.
- **Transformada de Laplace** y funciones de transferencia.
- **Retenedores de orden cero (ZOH) y de primer orden (FOH).**
- **Sistemas de segundo orden:** subamortiguado, críticamente amortiguado y sobreamortiguado.
- **Ecuaciones diferenciales y ecuaciones en diferencias.**
- **Operaciones con señales:** escalamiento en amplitud y en tiempo, desplazamiento y modulación.

## 📂 Estructura del Repositorio

```
├── Laboratorio/
│   ├── Practica_2/             # Generación de tonos DTMF.
│   ├── Practica_3/             # Circuito RLC, spinner en Simulink y sistema térmico.
│   ├── Practica_4/             # Laplace, discretización (ZOH/FOH), polos y estabilidad.
│   └── Practica_Extra_3/       # Filtro IIR recursivo vs. circuito analógico.
├── Teoria/
│   ├── Ondas_De_Una_Cancion/   # Ocultar y recuperar un mensaje dentro de una canción.
│   └── Proyecto_LED/           # Sistema de segundo orden visualizado con un LED (ESP32).
│       ├── Imagenes/           # Capturas del código.
│       └── Videos/             # Respuesta subamortiguada, crítica y sobreamortiguada.
├── LICENSE                     # Licencia MIT.
├── README.md                   # Documentación en español (este archivo).
└── README.en.md                # Documentación en inglés.
```

> Los audios del proyecto *Ondas de una canción* no se incluyen porque la canción original tiene derechos de autor y los archivos `.wav` pesan mucho. Los scripts y las gráficas sí están disponibles.

## 👥 Créditos

Desarrollado por **Santiago Durán Rendón**.

**Facultad de Ingeniería, UNAM** – Ingeniería en Computación.

## 📄 Licencia

Este repositorio fue realizado con fines educativos. Puedes reutilizar el código siempre y cuando cites la fuente y no lo uses con fines comerciales sin permiso.

Este proyecto está bajo la licencia MIT. Consulta el archivo [LICENSE](./LICENSE) para más detalles.

---
