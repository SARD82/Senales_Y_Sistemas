K  = 1;                      % luego K = -1
Gc = tf([K],[1 3 K])
roots([1 3 K])               % polos de lazo cerrado
pzmap(Gc), grid on

figure
step(Gc), grid on
title(['Respuesta al escalón, lazo cerrado, K = ' num2str(K)])