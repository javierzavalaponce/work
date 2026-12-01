% 1. Definir la variable de Laplace
s = tf('s');

% 2. Definir la planta G(s) = 1 / (s + 1)
% El denominador en tu simulador es [1, 1], que equivale a s + 1
G = 1 / (s + 1);

% 3. Definir el retardo puro exacto (τ = 0.70 s)
% Se usa la función exp(-tau*s) para el retardo
tau = 0.70;
G_retardo = G * exp(-tau*s);

% 4. Definir el controlador PI
% Kp = 1.00, Ki = 0.40
Kp = 1.00;
Ki = 0.40;
C = Kp + Ki/s;

% 5. Calcular el lazo cerrado
% La función feedback conecta la planta y el controlador en lazo cerrado unitario
Sistema_LC = feedback(C * G_retardo, 1);

% 6. Simular y graficar la respuesta al escalón
figure;
step(Sistema_LC);
grid on;
title('Respuesta al Escalón - MATLAB (Retardo Exacto)');
xlabel('Tiempo (s)');
ylabel('Amplitud');



