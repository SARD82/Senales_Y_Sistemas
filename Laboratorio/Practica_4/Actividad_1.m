syms s
ilaplace(5/(s^3 + s^2 + 5*s))      % solución analítica

t = 0:0.01:10;
y = 1 - exp(-t/2).*(cos(sqrt(19)*t/2) + (sqrt(19)/19)*sin(sqrt(19)*t/2));
plot(t, y), grid on
xlabel('Tiempo [s]'), ylabel('V_c(t) [V]')