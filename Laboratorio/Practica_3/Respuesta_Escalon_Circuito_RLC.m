%% Actividad 2. Respuesta al escalón del circuito RLC
clc; clear; close all

L = 50e-3;  C = 0.22e-6;
Rc = 2*sqrt(L/C);            % resistencia crítica (ξ = 1) = 953.46 ohm
xi = [0 0.5 1 2];            % no amort., sub, crítica, sobre
R  = 2*xi*sqrt(L/C);

t = 0:1e-6:5e-3;             % medio periodo de la cuadrada de 100 Hz
figure; hold on
for k = 1:4
    H = tf(1, [L*C  R(k)*C  1]);     % Vc(s)/V1(s)
    plot(t, step(H,t), 'LineWidth', 1.5)
end
grid on
title('Respuesta al escalón del circuito RLC')
xlabel('Tiempo [s]'), ylabel('V_c(t) / V_1')
legend('\xi = 0','\xi = 0.5','\xi = 1','\xi = 2')