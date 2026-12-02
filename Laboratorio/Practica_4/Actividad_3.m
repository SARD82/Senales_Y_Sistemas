close all
Hs  = tf([5],[1 1 5]);
Ts  = 1;                        % repetir con Ts = 0.0001
Hz  = c2d(Hs, Ts)               % retenedor de orden cero (zoh)
Hz2 = c2d(Hs, Ts, 'foh')        % retenedor de primer orden (foh)

figure
step(Hs), hold on
step(Hz2)