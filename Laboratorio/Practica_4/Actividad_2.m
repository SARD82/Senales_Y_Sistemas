Hs = tf([5],[1 1 5]);
Ts = 1;                      % luego se repite con Ts = 0.0001
Hz = c2d(Hs, Ts)             % continuo a discreto
step(Hs, '-', Hz, '-')