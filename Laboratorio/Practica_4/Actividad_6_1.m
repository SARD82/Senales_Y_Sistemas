Ts = 1;
G  = tf(1,[1 3 0]);          % lazo abierto: 1/(s(s+3))
K  = 1;
Gc = tf(K,[1 3 K]);          % lazo cerrado: K/(s^2+3s+K)

Gz  = c2d(G,  Ts)            % lazo abierto, tiempo discreto
Gcz = c2d(Gc, Ts)            % lazo cerrado, tiempo discreto

pole(Gz), abs(pole(Gz))      % polos y su magnitud
pole(Gcz), abs(pole(Gcz))
pzmap(Gz, Gcz), grid on

figure
step(Gz), grid on
title('Respuesta al escalón, lazo abierto en tiempo discreto')
figure
step(Gcz), grid on
title('Respuesta al escalón, lazo cerrado en tiempo discreto')