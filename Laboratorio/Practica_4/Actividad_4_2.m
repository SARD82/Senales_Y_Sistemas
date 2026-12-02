syms s t
ilaplace(1/(s^2*(s+3)), s, t)     % t/3 + exp(-3*t)/9 - 1/9

figure
step(Gs, 10), grid on
title('Respuesta al escalón, G(s) = 1/(s(s+3))')