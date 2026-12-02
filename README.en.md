# Signals And Systems

**English** | [Versión en español](./README.md)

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

Activities for the **Signals And Systems** course at the Faculty of Engineering, UNAM.

## 📘 What You'll Find Here:

- 🧪 **Lab practices** in MATLAB and Simulink.
- 📞 **DTMF tone generation** (telephone keypad).
- ⚡ **Step response** of electrical, mechanical and thermal systems.
- 🔁 **Discretization** of continuous systems and stability analysis (poles and zeros).
- 🎚️ **IIR digital filter** built from difference equations, compared with its analog equivalent.
- 🎵 **Audio project:** signal operations to hide a message inside a song and recover it.
- 💡 **ESP32 project:** an RGB LED that shows the response of a second-order system.

## 🛠️ Technologies & Applied Concepts

- **MATLAB** — `tf`, `step`, `lsim`, `c2d`, `pzmap`, `ilaplace`, `audioread`.
- **Simulink** — Modeling of a rotational mechanical system.
- **MicroPython on ESP32** — PWM and ADC to drive the LED and measure voltage.
- **LTI systems** in continuous and discrete time.
- **Laplace transform** and transfer functions.
- **Zero-order hold (ZOH) and first-order hold (FOH).**
- **Second-order systems:** underdamped, critically damped and overdamped.
- **Differential equations and difference equations.**
- **Signal operations:** amplitude and time scaling, time shifting and modulation.

## 📂 Repository Structure

```
├── Laboratorio/
│   ├── Practica_2/             # DTMF tone generation.
│   ├── Practica_3/             # RLC circuit, Simulink spinner and thermal system.
│   ├── Practica_4/             # Laplace, discretization (ZOH/FOH), poles and stability.
│   └── Practica_Extra_3/       # Recursive IIR filter vs. analog circuit.
├── Teoria/
│   ├── Ondas_De_Una_Cancion/   # Hiding and recovering a message inside a song.
│   └── Proyecto_LED/           # Second-order system visualized with an LED (ESP32).
│       ├── Imagenes/           # Code screenshots.
│       └── Videos/             # Underdamped, critical and overdamped responses.
├── LICENSE                     # MIT License.
├── README.en.md                # English documentation (this file).
└── README.md                   # Spanish documentation.
```

> The audio files for the *Ondas de una canción* project are not included because the original song is copyrighted and the `.wav` files are very large. The scripts and plots are available.

## 👥 Credits

Developed by **Santiago Durán Rendón**.

**Faculty of Engineering, UNAM** – Computer Engineering.

## 📄 License

This repository was created for educational purposes. You may reuse the code as long as you cite the source and do not use it for commercial purposes without permission.

This project is licensed under the MIT License. See the [LICENSE](./LICENSE) file for more details.

---
