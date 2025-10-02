%% INHALACION

% Paso 1: Cargar el archivo CSV
filename = 'C:\Users\Usuario\Desktop\Uni\TFG\ventilator_server_2.0\csv_output\sensor_data\TEST_RLS_INHALACION.csv'; % Reemplaza con la ruta de tu archivo
data = readtable(filename); % Lee el archivo como una tabla

K_I = data.K;
K_I_mean = data.Kmean;
Tau_I = data.Tau;
Tau_I_mean = data.Taumean;
timestamp = data.timestamp;

figure;

% Subplot para K
subplot(2,1,1);
plot(timestamp, K_I, 'b-', 'LineWidth', 1.5);
hold on;
plot(timestamp, K_I_mean, 'r--', 'LineWidth', 1.5);
xlabel('Time [s]');
ylabel('K');
title('Inhalacion K_I vs K_I_{mean}');
legend('K_I', 'K_I_{mean}');
grid on;

% Subplot para Tau
subplot(2,1,2);
plot(timestamp, Tau_I, 'b-', 'LineWidth', 1.5);
hold on;
plot(timestamp, Tau_I_mean, 'r--', 'LineWidth', 1.5);
xlabel('Time [s]');
ylabel('Tau');
title('Inhalation Tau_I vs Tau_I_{mean}');
legend('Tau_I', 'Tau_I_{mean}');
grid on;

%% EXHALACION

%writetable(data, 'data.csv'); % Guarda los datos en un archivo CSV
filename = 'C:\Users\Usuario\Desktop\Uni\TFG\ventilator_server_2.0\csv_output\sensor_data\TEST_RLS_EXHALACION.csv'; % Reemplaza con la ruta de tu archivo
data2 = readtable(filename);

K_E = data2.K;
K_E_mean = data2.Kmean;
Tau_E = data2.Tau;
Tau_E_mean = data2.Taumean;
timestamp = data2.timestamp;

figure;

% Subplot para K
subplot(2,1,1);
plot(timestamp, K_E, 'b-', 'LineWidth', 1.5);
hold on;
plot(timestamp, K_E_mean, 'r--', 'LineWidth', 1.5);
xlabel('Time [s]');
ylabel('K');
title('Exhalation K_E vs K_E_{mean}');
legend('K_E', 'K_E_{mean}');
grid on;

% Subplot para Tau
subplot(2,1,2);
plot(timestamp, Tau_E, 'b-', 'LineWidth', 1.5);
hold on;
plot(timestamp, Tau_E_mean, 'r--', 'LineWidth', 1.5);
xlabel('Time [s]');
ylabel('Tau');
title('Exhalation Tau_E vs Tau_E_{mean}');
legend('Tau_E', 'Tau_E_{mean}');
grid on;


%% Comprobacion de los modelos:
% Elegimos los valores de K en lugar de los calculados a traves de la media
% ya que son mas estables
K_Inhalacion = mean(K_I);
K_Exhalacion = mean(K_E);
Tau_Inhalacion = mean(Tau_I);
Tau_Exhalacion = mean(Tau_E);

Ts = 0.01;

G_s_Inhalacion = tf(K_Inhalacion, [Tau_Inhalacion 1])
G_s_Exhalacion = tf(K_Exhalacion, [Tau_Exhalacion 1])

% Discretización
G_z_Inhalacion = c2d(G_s_Inhalacion, Ts, 'zoh')
G_z_Exhalacion = c2d(G_s_Exhalacion, Ts, 'zoh')

% Bucle cerrado (H = 1)
T_z_Inhalacion = feedback(G_z_Inhalacion, 1);
T_z_Exhalacion = feedback(G_z_Exhalacion, 1);

% Vector de tiempo
t = 0:Ts:2;

% Escalón de magnitud 100
u = 100 * ones(size(t));

% Respuestas Inhalación
[y_s_inh, t_s_inh] = lsim(G_s_Inhalacion, u, t);
[y_z_inh, t_z_inh] = lsim(G_z_Inhalacion, u, t);
[y_Tz_inh, t_Tz_inh] = lsim(T_z_Inhalacion, u, t);

% Respuestas Exhalación
[y_s_exh, t_s_exh] = lsim(G_s_Exhalacion, u, t);
[y_z_exh, t_z_exh] = lsim(G_z_Exhalacion, u, t);
[y_Tz_exh, t_Tz_exh] = lsim(T_z_Exhalacion, u, t);

% Figura Inhalación
figure;
subplot(3,1,1);
plot(t_s_inh, y_s_inh, 'b', 'LineWidth', 1.5);
grid on; title('Inhalación - Continuo');
xlabel('Tiempo [s]'); ylabel('Amplitud');

subplot(3,1,2);
stairs(t_z_inh, y_z_inh, 'r', 'LineWidth', 1.5);
grid on; title('Inhalación - Discreto');
xlabel('Tiempo [s]'); ylabel('Amplitud');

subplot(3,1,3);
stairs(t_Tz_inh, y_Tz_inh, 'm', 'LineWidth', 1.5);
grid on; title('Inhalación - Discreto Bucle Cerrado');
xlabel('Tiempo [s]'); ylabel('Amplitud');

% Figura Exhalación
figure;
subplot(3,1,1);
plot(t_s_exh, y_s_exh, 'b', 'LineWidth', 1.5);
grid on; title('Exhalación - Continuo');
xlabel('Tiempo [s]'); ylabel('Amplitud');

subplot(3,1,2);
stairs(t_z_exh, y_z_exh, 'r', 'LineWidth', 1.5);
grid on; title('Exhalación - Discreto');
xlabel('Tiempo [s]'); ylabel('Amplitud');

subplot(3,1,3);
stairs(t_Tz_exh, y_Tz_exh, 'm', 'LineWidth', 1.5);
grid on; title('Exhalación - Discreto Bucle Cerrado');
xlabel('Tiempo [s]'); ylabel('Amplitud');



%% Calculo de los posibles controladores y simulacion