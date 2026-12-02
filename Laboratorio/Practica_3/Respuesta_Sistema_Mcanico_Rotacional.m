%% Actividad 3. Respuesta de un sistema mecánico rotacional (spinner)
x = [0 1 1.1 1.1 5];
y = [0 0 10 0 0];

entrada = [x;y].'
plot(x,y)
J=2
B=2

%% Simulink
plot(out.salida.Time, out.salida.Data), grid on
title('Respuesta del spinner (J = 2, B = 2)')
xlabel('Tiempo [s]')
ylabel('\theta(t) [rad]')