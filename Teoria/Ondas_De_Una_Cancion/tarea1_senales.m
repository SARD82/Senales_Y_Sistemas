% Paso 1: Cargar Canción y verificar/convertir a mono
% Cargar el archivo
disp('=====================================')
disp('Paso 1')
[x1, Fs1] = audioread('The Legend of Zelda Ocarina of Time   Title Theme   近藤浩治 [Koji Kondo].mp3');

% Ver las dimensiones
numCanales = size(x1, 2);

if numCanales == 1
    disp('La señal ya está en mono ✅');
else
    disp('La señal está en estéreo, hay que convertirla ❌');
end

% Conversión estéreo a mono
if size(x1,2) == 2
    x1_mono = mean(x1, 2); % promedia canal izq. y der.
else
    x1_mono = x1; % ya era mono, se queda igual
end

% Verificar conversión
disp('Tamaño de la conversión')
disp(size(x1_mono))

% Escuchar la grabación
sound(x1_mono, Fs1);
pause(85) % le damos tiempo antes de reproducir la siguiente, ajusta según dure tu clip (85)

disp('=====================================')

%% Paso 2: Cargar mensaje y verificar/convertir a mono
disp('=====================================')
disp('Paso 2')
[m, Fs2] = audioread('Audio_Compa.mp3');

% Ver cuántos canales tiene
numCanales2 = size(m, 2);
if numCanales2 == 1
    disp('El mensaje ya está en mono ✅');
else
    disp('El mensaje está en estéreo, hay que convertirlo ❌');
end

% Conversión estéreo a mono (si aplica)
if size(m,2) == 2
    m_mono = mean(m, 2);
else
    m_mono = m;
end

% Verificar conversión
disp('Tamaño del mensaje convertido:')
disp(size(m_mono))

% Escuchar el mensaje
sound(m_mono, Fs2);
pause(10) % le damos tiempo antes de reproducir la siguiente, ajusta según dure tu clip (10)

disp('=====================================')

%% Paso 3: Escalamiento en amplitud (0 < beta < 1)
disp('=====================================')
disp('Paso 3')

beta = 0.5; % puedes elegir cualquier valor entre 0 y 1

% Aplicado a la canción
y1_amplitud = beta * x1_mono;

% Aplicado al mensaje
y2_amplitud = beta * m_mono;

disp(['Beta usado: ', num2str(beta)])

disp('Escuchando canción escalada en amplitud...')
sound(y1_amplitud, Fs1);
pause(85) % le damos tiempo antes de reproducir la siguiente, ajusta según dure tu clip (85)

disp('Escuchando mensaje escalado en amplitud...')
sound(y2_amplitud, Fs2);
pause(10) % le damos tiempo antes de reproducir la siguiente, ajusta según dure tu clip (10)

disp('=====================================')

%% Paso 4: Multiplicar por señal senoidal de f = 100 Hz
disp('=====================================')
disp('Paso 4')

f_c = 100; % frecuencia de la senoidal en Hz

% --- Vector de tiempo para la canción ---
N1 = length(y1_amplitud);      % número de muestras de la canción
t1 = (0:N1-1)' / Fs1;          % vector de tiempo en segundos (columna, igual que tu señal)
s1 = cos(2*pi*f_c*t1);         % señal senoidal de 100 Hz para la canción

z1 = y1_amplitud .* s1;        % multiplicación elemento por elemento (¡ojo con el punto!)

% --- Vector de tiempo para el mensaje ---
N2 = length(y2_amplitud);
t2 = (0:N2-1)' / Fs2;
s2 = cos(2*pi*f_c*t2);

z2 = y2_amplitud .* s2;

disp('Canción modulada con senoidal de 100 Hz, escuchando...')
sound(z1, Fs1);
pause(85) % le damos tiempo antes de reproducir la siguiente, ajusta según dure tu clip (85)

disp('Mensaje modulado con senoidal de 100 Hz, escuchando...')
sound(z2, Fs2);
pause(10) % le damos tiempo antes de reproducir la siguiente, ajusta según dure tu clip (10)

disp('=====================================')

%% Paso 5: Escalamiento en t (a>1) y desplazamiento en t
disp('=====================================')
disp('Paso 5')

a = 2;      % factor de escalamiento en tiempo, a > 1 (ej. 2 = el doble de rápido)
t0 = 1;     % desplazamiento en segundos (ej. 1 segundo de retraso)

% ---------- Función local para aplicar z(a(t - t0)) ----------
% (definimos esto como bloque de código reutilizable para canción y mensaje)

% --- Aplicado a la canción (z1) ---
z1_esc = resample(z1, 1, a);          % comprime z1 por factor 'a' -> z1(a*t)
muestras_shift1 = round(t0 * Fs1);     % cuántas muestras representan t0 segundos
w1 = [zeros(muestras_shift1,1); z1_esc]; % desplaza agregando ceros al inicio

% --- Aplicado al mensaje (z2) ---
z2_esc = resample(z2, 1, a);
muestras_shift2 = round(t0 * Fs2);
w2 = [zeros(muestras_shift2,1); z2_esc];

disp('Canción con escalamiento y desplazamiento en t, escuchando...')
sound(w1, Fs1);
pause(45) % le damos tiempo antes de reproducir la siguiente, ajusta según dure tu clip (45)

disp('Mensaje con escalamiento y desplazamiento en t, escuchando...')
sound(w2, Fs2);
pause(5) % le damos tiempo antes de reproducir la siguiente, ajusta según dure tu clip (5)

disp('=====================================')

%% Paso 6: Mezclar canción (sin modificar) + mensaje transformado (oculto)
disp('=====================================')
disp('Combinando canción y mensaje oculto')

Fs_final = Fs1; % usamos la Fs de la canción como referencia común

% Si el mensaje procesado (w2) tiene distinta Fs que la canción, hay que igualarlas
if Fs2 ~= Fs1
    w2_resampled = resample(w2, Fs1, Fs2);
else
    w2_resampled = w2;
end

% Igualar longitudes (la más corta se rellena con ceros al final)
N_final = max(length(x1_mono), length(w2_resampled));
cancion_pad = [x1_mono; zeros(N_final - length(x1_mono), 1)];
mensaje_pad = [w2_resampled; zeros(N_final - length(w2_resampled), 1)];

% Mezcla: suma directa (superposición de señales)
senal_oculta = cancion_pad + mensaje_pad;

% Normalizar para evitar "clipping" (que se pase de [-1,1])
senal_oculta = senal_oculta / max(abs(senal_oculta));

% Guardar y escuchar
audiowrite('senal_con_mensaje_oculto.wav', senal_oculta, Fs_final);
disp('Reproduciendo señal combinada (mensaje oculto)...')
sound(senal_oculta, Fs_final);

disp('=====================================')

%% Guardar todos los audios resultantes
disp('=====================================')
disp('Guardando audios')

% ----- Canción -----
audiowrite('paso1_cancion_mono.wav', x1_mono, Fs1);
audiowrite('paso3_cancion_amplitud.wav', y1_amplitud, Fs1);
audiowrite('paso4_cancion_modulada.wav', z1, Fs1);
audiowrite('paso5_cancion_escalada_desplazada.wav', w1, Fs1);

% ----- Mensaje -----
audiowrite('paso2_mensaje_mono.wav', m_mono, Fs2);
audiowrite('paso3_mensaje_amplitud.wav', y2_amplitud, Fs2);
audiowrite('paso4_mensaje_modulado.wav', z2, Fs2);
audiowrite('paso5_mensaje_escalada_desplazada.wav', w2, Fs2);

disp('Todos los audios se guardaron en la carpeta actual ✅')

disp('=====================================')

%% Graficar todas las etapas - CANCIÓN
disp('=====================================')
disp('Graficando canción')

figure('Name','Canción - Todas las etapas');

subplot(4,1,1);
t_x1 = (0:length(x1_mono)-1)/Fs1;
plot(t_x1, x1_mono);
title('Paso 1: Canción original (mono)');
xlabel('t [s]'); ylabel('Amplitud');

subplot(4,1,2);
t_y1 = (0:length(y1_amplitud)-1)/Fs1;
plot(t_y1, y1_amplitud);
title(['Paso 3: Escalamiento en amplitud (\beta = ', num2str(beta), ')']);
xlabel('t [s]'); ylabel('Amplitud');

subplot(4,1,3);
t_z1 = (0:length(z1)-1)/Fs1;
plot(t_z1, z1);
title(['Paso 4: Modulada con senoidal (f_c = ', num2str(f_c), ' Hz)']);
xlabel('t [s]'); ylabel('Amplitud');

subplot(4,1,4);
t_w1 = (0:length(w1)-1)/Fs1;
plot(t_w1, w1);
title(['Paso 5: Escalamiento (a=', num2str(a), ') y desplazamiento (t_0=', num2str(t0), 's)']);
xlabel('t [s]'); ylabel('Amplitud');

sgtitle('Canción: transformaciones aplicadas en cada paso');

disp('=====================================')

%% Graficar todas las etapas - MENSAJE
disp('=====================================')
disp('Graficando mensaje')

figure('Name','Mensaje - Todas las etapas');

subplot(4,1,1);
t_m = (0:length(m_mono)-1)/Fs2;
plot(t_m, m_mono);
title('Paso 2: Mensaje original (mono)');
xlabel('t [s]'); ylabel('Amplitud');

subplot(4,1,2);
t_y2 = (0:length(y2_amplitud)-1)/Fs2;
plot(t_y2, y2_amplitud);
title(['Paso 3: Escalamiento en amplitud (\beta = ', num2str(beta), ')']);
xlabel('t [s]'); ylabel('Amplitud');

subplot(4,1,3);
t_z2 = (0:length(z2)-1)/Fs2;
plot(t_z2, z2);
title(['Paso 4: Modulada con senoidal (f_c = ', num2str(f_c), ' Hz)']);
xlabel('t [s]'); ylabel('Amplitud');

subplot(4,1,4);
t_w2 = (0:length(w2)-1)/Fs2;
plot(t_w2, w2);
title(['Paso 5: Escalamiento (a=', num2str(a), ') y desplazamiento (t_0=', num2str(t0), 's)']);
xlabel('t [s]'); ylabel('Amplitud');

sgtitle('Mensaje: transformaciones aplicadas en cada paso');

disp('=====================================')