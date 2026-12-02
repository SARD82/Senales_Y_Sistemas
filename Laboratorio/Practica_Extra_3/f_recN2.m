%y = f_recN2(a,b,x)  resuelve de forma recursiva la EDL
%    a0y[n]+a1y[n-1]+a2y[n-2] = b0x[n]+b1x[n-1]+b2x[n-2]
%Recibe a = [ a0  a1  a2 ], b = [ b0  b1  b2 ],   
%Recibe x[n] de longitud Lx y devuelve y[n] de longitud Lx     

function y = f_recN2(a,b,x)    
   xn_1 = 0;  % x[n] casual
   xn_2 = 0;  % x[n] casual
   yn_1 = 0;  % sistema LTI causal => CIs=0
   yn_2 = 0;  % sistema LTI causal => CIs=0
   Lx = length(x);    % Longitud de la secuencia x[n] 
   y = zeros(Lx,1);   % para los PRIMEROS Lx VALORES de y[n]    

   for n = 1 : 1 : Lx
      y(n)=b(1)*x(n)+b(2)*xn_1+b(3)*xn_2-a(2)*yn_1-a(3)*yn_2;
      y(n) = (1/a(1))*y(n); % división entre coeficiente a0
        
      yn_2 = yn_1;
      yn_1 = y(n);
      xn_2 = xn_1;
      xn_1 = x(n);
   end
end

    





