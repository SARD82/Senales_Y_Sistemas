Gs = tf([1],[1 3 0]);     % s(s+3) = s^2 + 3s
roots([1 3 0])            % polos: 0 y -3
pzmap(Gs), grid on