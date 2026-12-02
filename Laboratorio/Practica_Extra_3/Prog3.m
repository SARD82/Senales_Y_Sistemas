% Actividad 3.3c - Simulación del circuito analógico
[xLR,Fs] = audioread('x2ton_44000.wav');
x = mean(xLR,2);
T = 1/Fs;  Lx = length(x);  t = (0:Lx-1)*T;

a  = 2*pi*1000;
Hc = tf(a^2, [1 sqrt(2)*a a^2]);      % sistema analógico Hc(s)

y_analog = lsim(Hc, x, t);            % salida del circuito (simulada)

ak = [217 -390.3 177.35];             % mismos valores que en Prog2
bk = [1 2 1];
y_dig = f_recN2(ak, bk, x);           % salida del sistema discreto IIR

t1 = 0;  t2 = 6/1000;                 % primeros 6 ms
figure
subplot(2,1,1)
plot(t, x), xlim([t1 t2]), ylim([-1 1]), grid on
title('Canal 1: entrada x_r(t)'), ylabel('Voltaje [V]')
subplot(2,1,2)
plot(t, y_analog, t, y_dig, '--'), xlim([t1 t2]), ylim([-1 1]), grid on
title('Canal 2: salida del circuito simulado y(t) vs. y_r(t) del sistema discreto')
legend('y(t) analógico (simulado)','y_r(t) discreto IIR')
xlabel('Tiempo [s]'), ylabel('Voltaje [V]')

fprintf('Error maximo analogico vs discreto: %.4f\n', max(abs(y_analog(:) - y_dig(:))));