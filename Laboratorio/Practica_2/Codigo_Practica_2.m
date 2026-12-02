%%
% Sección 1.
clear; close all; clc

%%
% Sección 2.
    % Parámetros Básicos.

fs = 8192;                  % Frecuencia de muestreo [Hz].
n = 0:1000;                 % Vector de muestras.
spa = zeros(1, 1000);       % Espacio entre tonos.

fL = [697 770 852 941];     % Frecuencias bajas.
fH = [1209 1336 1477];      % Frecuencias altas.

%%
% Sección 3.
    % Generación de los tonos DTMF.

% Función anónima para generar cada tono.
tono = @(f1,f2) sin(2*pi*f1*n/fs) + sin(2*pi*f2*n/fs);

% Dígitos del teclado telefónico.
d1 = tono(fL(1),fH(1));
d2 = tono(fL(1),fH(2));
d3 = tono(fL(1),fH(3));

d4 = tono(fL(2),fH(1));
d5 = tono(fL(2),fH(2));
d6 = tono(fL(2),fH(3));

d7 = tono(fL(3),fH(1));
d8 = tono(fL(3),fH(2));
d9 = tono(fL(3),fH(3));

d0 = tono(fL(4),fH(2));

%%
% Sección 4.
    % Reproducción de un tono individual.

% Ejemplo: escuchar el tono correspondiente al dígito 1.
sound(d1,fs)

%%
% Sección 5.
    % Secuencia completa de los dígitos 0 a 9.

tel = [d0 spa d1 spa d2 spa d3 spa d4 spa d5 spa ...
    d6 spa d7 spa d8 spa d9 spa];

sound(tel,fs)
%sound(tel,8192)
%fs = 22050
%sound(tel,fs)
%fs = 1500
%sound(tel,fs)

%%
% Sección 6.
    % Gráfica aproximada en el tiempo continuo de tres dígitos.

t = n/fs;

figure
plot(t,d1,'LineWidth', 1.2)
grid on
xlabel('Tiempo [s]')
ylabel('Amplitud')
title('Tono DTMF del dígito 1')

%%
% Sección 7.

figure
plot(t,d5,'LineWidth', 1.2)
grid on
xlabel('Tiempo [s]')
ylabel('Amplitud')
title('Tono DTMF del dígito 5')

%%
% Sección 8.

figure
plot(t,d9,'LineWidth', 1.2)
grid on
xlabel('Tiempo [s]')
ylabel('Amplitud')
title('Tono DTMF del dígito 9')

%%
% Sección 9.
    % Gráfica de la señal completa tel.

t_tel = (0:length(tel)-1)/fs;

figure
plot(t_tel,tel,'LineWidth', 1.2)
grid on
xlabel('Tiempo [s]')
ylabel('Amplitud')
title('Secuencia completa de tonos DTMF: tel')

%%
% Sección 10.
    % Comparación con diferente número de muestras.

n1 = 0:1000;
n2 = 0:2^12;

d1_n1 = sin(2*pi*fL(1)*n1/fs) + sin(2*pi*fH(1)*n1/fs);
d1_n2 = sin(2*pi*fL(1)*n2/fs) + sin(2*pi*fH(1)*n2/fs);

t1 = n1/fs;
sound(d1_n1,fs)
pause(3)

t2 = n2/fs;
sound(d1_n2,fs)
pause(3)

figure
plot(t1,d1_n1,'LineWidth', 1.2)
hold on
plot(t2,d1_n2,'LineWidth', 1.2)
grid on
xlabel('Tiempo [s]')
ylabel('Amplitud')
title('Efecto del número de muestras en el tono DTMF 1')
legend('n = 0:1000','n = 0:2^{11}')