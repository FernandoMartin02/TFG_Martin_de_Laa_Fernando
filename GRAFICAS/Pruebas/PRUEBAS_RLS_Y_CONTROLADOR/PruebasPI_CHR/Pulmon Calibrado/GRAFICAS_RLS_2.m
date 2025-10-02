%% INHALACION

% Paso 1: Cargar el archivo CSV
filename = 'C:\Users\Usuario\Desktop\Uni\TFG\ventilator_server_2.0\csv_output\breath_data\VALVE_30.csv'; % Reemplaza con la ruta de tu archivo
data = readtable(filename); % Lee el archivo como una tabla


% Extraer columnas
timestamp = data.timestamp/1000;
valveInput = data.ValveInput;
valveOutput = data.ValveOutput;
error = data.ERRORR;
ref = data.Referencia;
Pressure = data.Pressure/1000;
mode = data.respiratoryMode;
K = data.K;
Tau = data.Tau;
KKalman = data.KKalman;
TauKalman = data.TauKalman;

% Colores definidos manualmente
colors = lines(6);  % Paleta de colores

% Gráfica 1 - Salidas de válvulas y error + modo
figure;
plot(timestamp, valveInput, '-', 'LineWidth', 1.5, 'Color', colors(1,:));
hold on;
plot(timestamp, valveOutput, '-', 'LineWidth', 1.5, 'Color', colors(2,:));
plot(timestamp, Pressure, '-', 'LineWidth', 1.5, 'Color', colors(5,:));
ylabel('Valve Input / Output / Pressure ');

xlabel('Timestamp');
title('Válvulas, Error y Modo');
legend('Valve Input', 'Valve Output', 'Pressure');
grid on;

% Gráfica 2 - Modo, Ganancias y Error
figure;
plot(timestamp, K, '-', 'LineWidth', 1.5, 'Color', colors(1,:));
hold on;
plot(timestamp, Tau, '-', 'LineWidth', 1.5, 'Color', colors(2,:));
plot(timestamp, KKalman, '-', 'LineWidth', 1.5, 'Color', colors(3,:));
plot(timestamp, TauKalman, '-', 'LineWidth', 1.5, 'Color', colors(4,:));
plot(timestamp, Pressure, '-', 'LineWidth', 1.5, 'Color', colors(5,:));


xlabel('Timestamp');
legend('K', 'Tau', 'KKalman', 'TauKalman', 'Pressure');
grid on;
%%
% Paleta de colores
colors = lines(6);

% Figura con dos subgráficas
figure;

% Subplot 1: Válvulas y presión
subplot(2,1,1);
plot(timestamp, valveInput, '-', 'LineWidth', 1.5, 'Color', colors(1,:));
hold on;
plot(timestamp, valveOutput, '-', 'LineWidth', 1.5, 'Color', colors(2,:));
plot(timestamp, Pressure, '-', 'LineWidth', 1.5, 'Color', colors(5,:));
ylabel('Valve Input / Output / Pressure');
title('Válvulas, Presión');
legend('Valve Input', 'Valve Output', 'Pressure');
grid on;

% Subplot 2: Parámetros del modelo
subplot(2,1,2);
plot(timestamp, K, '-', 'LineWidth', 1.5, 'Color', colors(1,:));
hold on;
plot(timestamp, Tau, '-', 'LineWidth', 1.5, 'Color', colors(2,:));
plot(timestamp, KKalman, '-', 'LineWidth', 1.5, 'Color', colors(3,:));
plot(timestamp, TauKalman, '-', 'LineWidth', 1.5, 'Color', colors(4,:));
plot(timestamp, Pressure, '-', 'LineWidth', 1.5, 'Color', colors(5,:));
xlabel('Timestamp');
ylabel('Modelo / Presión');
title('Ganancias y Constantes de Tiempo');
legend('K', 'Tau', 'KKalman', 'TauKalman', 'Pressure');
grid on;
