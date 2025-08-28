% %dinamica MRA
% function dx = din_mra(t, x)
% m=1; b=1; k=3; f_t=0;
% dx = zeros(2,1);
% dx(1) = x(2);
% dx(2) = 1/m*(-b*x(2)-k*x(1)+f_t);

function dx = din_mra(t, x)
    % Parámetros 
    m1 = 290;
    b1 = 1000;
    m2 = 59;
    k1 = 16182;
    f = 0;
    k2 = 19000;
    z1 = 0.05*sin(0.5*pi*t);
    z2 = 0.05*sin(20*pi*t);

    x1 = x(1);  x2 = x(2);  x3 = x(3);  x4 = x(4);

    % -------- Dinámica (primer orden) --------
    dx    = zeros(4,1);
    dx(1) = x3;
    dx(2) = x4;
    dx(3) = ( -b1*x3 + b1*x4 - k1*x1 + k1*x2 + f )/m1;
    dx(4) = (  b1*x3 - b1*x4 + k1*x1 - (k1+k2)*x2 - f + k2*z1 )/m2;
end


