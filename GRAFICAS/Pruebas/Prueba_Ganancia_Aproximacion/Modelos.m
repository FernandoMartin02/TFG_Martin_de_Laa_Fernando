%% MODELO SIN APROXIMACION
K_sa = (23.2-11.3)/70;
Tau_sa = 3.54674-3.5416;
G_ssa=tf(K_sa, [Tau_sa 1]);
Ts = 0.01;
G_zsa = c2d(G_ssa, Ts, 'zoh');
G_zsa2 = c2d(G_ssa, Ts, 'tustin');

%% MODELO CON APROXIMACION

K_ca = (21.1-16.2)/35;
Tau_ca = 3.28463-3.2809;
G_sca=tf(K_ca, [Tau_ca 1]);
G_zca = c2d(G_sca, Ts, 'zoh');
G_zca2 = c2d(G_sca, Ts, 'tustin');

% Bucle cerrado (retroalimentación unitaria H = 1)
T_zsa = feedback(G_zsa, 1);
T_zca = feedback(G_zca, 1);

% Crear vector de tiempo
t = 0:Ts:1;

% Respuestas bucle abierto
[y_zsa, ~] = step(G_zsa, t);
[y_zca, ~] = step(G_zca, t);

% Respuestas bucle cerrado
[y_Tzsa, ~] = step(T_zsa, t);
[y_Tzca, ~] = step(T_zca, t);

% Subplot
figure;

% Subplot superior: bucle abierto
subplot(2,1,1);
stairs(t, y_zsa, 'b', 'LineWidth', 1.5); hold on;
stairs(t, y_zca, 'r', 'LineWidth', 1.5);
grid on;
title('Bucle Abierto: G_{zsa} vs G_{zca}');
xlabel('Tiempo [s]');
ylabel('Amplitud');
legend('G_{zsa}', 'G_{zca}');
hold off;

% Subplot inferior: bucle cerrado
subplot(2,1,2);
stairs(t, y_Tzsa, 'b', 'LineWidth', 1.5); hold on;
stairs(t, y_Tzca, 'r', 'LineWidth', 1.5);
grid on;
title('Bucle Cerrado (H=1): G_{zsa} vs G_{zca}');
xlabel('Tiempo [s]');
ylabel('Amplitud');
legend('G_{zsa} cerrado', 'G_{zca} cerrado');
hold off;
