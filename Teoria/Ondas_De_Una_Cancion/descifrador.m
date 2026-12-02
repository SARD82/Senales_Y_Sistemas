%% Paso 1: Cargar ambas señales
clear; clc;
[cancion, Fs1] = audioread('Cancion Compañeros.wav');
[mezcla, Fs2] = audioread('Audio Compañeros.wav');
if size(cancion,2)==2, cancion = mean(cancion,2); end
if size(mezcla,2)==2, mezcla = mean(mezcla,2); end

%% Paso 2: Graficar un fragmento de ambas señales superpuestas
% Elegimos un tramo (30 segundos)
ini = 30*Fs1;
dur = round(0.05*Fs1); % 50 milisegundos, para poder ver los ciclos de la onda
t_vis = (0:dur-1)/Fs1;

fig1 = figure;
plot(t_vis, cancion(ini:ini+dur-1), 'b', 'LineWidth', 1.2); hold on;
plot(t_vis, mezcla(ini:ini+dur-1), 'r--', 'LineWidth', 1.2);
legend('Canción original', 'Mezcla');
xlabel('t [s]'); ylabel('Amplitud');
title('Comparación visual: busca el desfase entre picos');
grid on;

% Guardar esta gráfica como imagen
saveas(fig1, 'grafica_comparacion_desfase.png');

%% Paso 3: Desfase visualmente
desfase_segundos = 0.0;  % <-- AJUSTA dependiendo el desfase
desfase_muestras = round(desfase_segundos * Fs1);

% Alinear
if desfase_muestras >= 0
    cancion_alineada = [zeros(desfase_muestras,1); cancion];
else
    cancion_alineada = cancion(abs(desfase_muestras)+1:end);
end

N = min(length(cancion_alineada), length(mezcla));
cancion_alineada = cancion_alineada(1:N);
mezcla_r = mezcla(1:N);

%% Paso 4: Restar e inspeccionar
escala = sqrt(sum(mezcla_r.^2) / sum(cancion_alineada.^2)); % por si la mezcla se normalizó
residuo = mezcla_r - escala*cancion_alineada;

% Graficar el residuo en ese mismo tramo, para comparar visualmente
fig2 = figure;
plot((0:dur-1)/Fs1, residuo(ini:ini+dur-1));
title('Residuo tras la resta (¿se ve como ruido plano o sigue pareciendo música?)');
xlabel('t [s]'); ylabel('Amplitud');
grid on;

% Guardar esta segunda gráfica
saveas(fig2, 'grafica_residuo.png');

% Escuchar
sound(residuo(1:6*Fs1)/max(abs(residuo)), Fs1);

%% Paso 5: Guardar el audio resultante (residuo)
residuo_norm = residuo / max(abs(residuo)); % normalizar para evitar clipping al guardar
audiowrite('residuo_resta.wav', residuo_norm, Fs1);

disp('Archivos guardados: grafica_comparacion_desfase.png, grafica_residuo.png, residuo_resta.wav')