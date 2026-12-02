Hs = tf([5],[1 1 5]);
Ts = 0.0001; 
Hz = c2d(Hs, Ts)             % continuo a discreto
step(Hs, '-', Hz, '-')