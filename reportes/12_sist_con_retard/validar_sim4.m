%% ========================================================================
%  SCRIPT DE VALIDACIÓN DE SIMULADOR DE CONTROL CON RETARDO
%  Ejecutar en MATLAB Online (Control System Toolbox)
%  Objetivo: Comparar tu simulador externo contra la referencia teórica
% ========================================================================
clear; clc; close all;

%% --- 1. DEFINICIÓN DEL SISTEMA (Parámetros de tu simulador) ---
s = tf('s');
G = 1 / (s + 1);          % Planta: num=[1], den=[1,1]
tau = 0.70;               % Retardo puro
Kp = 1.00;                % Ganancia proporcional
Ki = 0.40;                % Ganancia integral
dt = 0.005;               % Paso de simulación (por si lo necesitas)
T_sim = 30;               % Tiempo de simulación extendido (30s)

% Sistema con retardo exacto
G_retardo = G * exp(-tau*s);
C = Kp + Ki/s;
Sistema_LC = feedback(C * G_retardo, 1);

fprintf('\n======================================================\n');
fprintf(' INICIANDO VALIDACIÓN DEL SIMULADOR\n');
fprintf('======================================================\n');

%% ========================================================================
%  PRUEBA 1: ESTABILIDAD Y LÍMITE DE GANANCIA (Nyquist)
% ========================================================================
fprintf('\n--- PRUEBA 1: Límite de Ganancia (Kp crítico) ---\n');
[Gm, Pm, Wcg, Wcp] = margin(C * G_retardo);
Kp_critico = Gm * Kp;
fprintf('Margen de Ganancia actual: %.3f (%.2f dB)\n', Gm, 20*log10(Gm));
fprintf('Margen de Fase actual:     %.1f grados\n', Pm);
fprintf('>>> Kp CRÍTICO TEÓRICO (donde el sistema se vuelve inestable): %.3f\n', Kp_critico);
fprintf('>>> QUÉ MIRAR: En tu simulador, sube Kp hasta que empiece a oscilar.\n');
fprintf('    Ese valor debe ser cercano a %.3f. Si tu simulador oscila con Kp=1.5\n', Kp_critico);
fprintf('    pero MATLAB dice %.3f, hay un error en el retardo o el integrador.\n\n', Kp_critico);

%% ========================================================================
%  PRUEBA 2: EL RETARDO PURO (Tiempo muerto)
% ========================================================================
fprintf('\n--- PRUEBA 2: Tiempo Muerto (Buffer FIFO) ---\n');
figure('Name', 'Prueba 2: Tiempo Muerto');
% Lazo abierto sin controlador para ver solo el retardo
step(G_retardo, 10);
grid on;
title('Prueba 2: Respuesta al escalón en lazo abierto con retardo 0.70s');
xlabel('Tiempo (s)'); ylabel('Amplitud');
fprintf('>>> QUÉ MIRAR: La curva debe ser EXACTAMENTE CERO hasta t = 0.70 s.\n');
fprintf('    Si en tu simulador empieza a moverse a 0.69s o 0.71s, hay un error\n');
fprintf('    de índice (off-by-one) en el buffer FIFO.\n\n');

%% ========================================================================
%  PRUEBA 3: SENSIBILIDAD AL PASO DE INTEGRACIÓN (dt)
% ========================================================================
fprintf('\n--- PRUEBA 3: Sensibilidad a dt (Retardo no múltiplo exacto) ---\n');
figure('Name', 'Prueba 3: Sensibilidad a dt');
% Simulamos con dt que divide exacto y dt que no
% En MATLAB usamos lsim para forzar el paso, pero para comparar visualmente
% usamos step con diferentes tiempos de muestreo (aproximación)
sys_dt1 = c2d(Sistema_LC, 0.005, 'zoh'); % dt = 0.005 (140 muestras exactas)
sys_dt2 = c2d(Sistema_LC, 0.003, 'zoh'); % dt = 0.003 (233.33 muestras, no exacto)

[y1, t1] = step(sys_dt1, T_sim);
[y2, t2] = step(sys_dt2, T_sim);
plot(t1, y1, 'b-', 'LineWidth', 1.5); hold on;
plot(t2, y2, 'r--', 'LineWidth', 1.5);
grid on; legend('dt = 0.005', 'dt = 0.003');
title('Prueba 3: Comparación de respuesta con distintos dt');
xlabel('Tiempo (s)'); ylabel('Amplitud');
fprintf('>>> QUÉ MIRAR: Las curvas azul y roja deben ser CASI IDÉNTICAS.\n');
fprintf('    Si en tu simulador cambias dt a 0.003 y ves un salto brusco o\n');
fprintf('    un cambio notable en el sobreimpulso, el buffer está truncando el retardo.\n\n');

%% ========================================================================
%  PRUEBA 4: RÉGIMEN PERMANENTE (Valor final)
% ========================================================================
fprintf('\n--- PRUEBA 4: Valor Final en Régimen Permanente ---\n');
figure('Name', 'Prueba 4: Régimen Permanente');
[y_final, t_final] = step(Sistema_LC, 100); % Simulación larga (100s)
plot(t_final, y_final, 'b-', 'LineWidth', 1.5);
grid on;
title('Prueba 4: Respuesta al escalón (100s) - Valor final');
xlabel('Tiempo (s)'); ylabel('Amplitud');
y_ss = y_final(end);
fprintf('>>> Valor final teórico en MATLAB: %.4f\n', y_ss);
fprintf('>>> Valor final reportado en tu simulador: 0.9877\n');
if abs(y_ss - 0.9877) < 0.01
    fprintf('    ✅ COINCIDEN. El integrador de tu simulador funciona bien.\n');
else
    fprintf('    ❌ NO COINCIDEN. Revisa el integrador (posible windup o error de discretización).\n');
end
fprintf('    NOTA: Con un PI, el error en régimen permanente DEBERÍA ser cero (1.0).\n');
fprintf('    Si ambos dan 0.9877, es una propiedad del sistema con retardo, no un error.\n\n');

%% ========================================================================
%  PRUEBA 5: ROBUSTEZ ANTE PERTURBACIONES
% ========================================================================
fprintf('\n--- PRUEBA 5: Rechazo de Perturbaciones ---\n');
figure('Name', 'Prueba 5: Perturbación');
% Simulamos una perturbación en la planta a t=5s
t_pert = 0:0.01:T_sim;
u_pert = zeros(size(t_pert));
u_pert(t_pert >= 5) = 0.5; % Escalón de perturbación en la entrada de la planta

% Sistema en lazo cerrado con perturbación en la entrada de la planta
% y = G*retardo * (u + d) / (1 + C*G*retardo)  --> simplificado
% Para visualizar, usamos lsim con la perturbación como entrada adicional
sys_pert = feedback(G_retardo, C); % Perturbación a la salida de la planta
[y_pert, t_pert_out] = lsim(sys_pert, u_pert, t_pert);

plot(t_pert_out, y_pert, 'b-', 'LineWidth', 1.5);
grid on;
title('Prueba 5: Rechazo de perturbación (escalón en t=5s)');
xlabel('Tiempo (s)'); ylabel('Amplitud');
fprintf('>>> QUÉ MIRAR: La salida debe volver a la referencia (0 o 1 según configuración)\n');
fprintf('    después de la perturbación. El retardo hará que la corrección tarde ~0.7s.\n');
fprintf('    Compara el tiempo de recuperación y el sobreimpulso con tu simulador.\n\n');

%% ========================================================================
%  RESUMEN FINAL
% ========================================================================
fprintf('======================================================\n');
fprintf(' RESUMEN DE VALIDACIÓN\n');
fprintf('======================================================\n');
fprintf('1. Kp crítico teórico: %.3f (compara con tu simulador)\n', Kp_critico);
fprintf('2. Retardo debe ser 0 hasta 0.70s exactos\n');
fprintf('3. Curvas con dt=0.005 y dt=0.003 deben ser casi idénticas\n');
fprintf('4. Valor final: MATLAB=%.4f vs Tu simulador=0.9877\n', y_ss);
fprintf('5. Recuperación ante perturbación consistente\n');
fprintf('======================================================\n');
fprintf('¡Buen trabajo! Mañana solo ejecuta y compara.\n');





