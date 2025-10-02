%% INHALACION

% Paso 1: Cargar el archivo CSV
filename = 'C:\Users\Usuario\Desktop\Uni\TFG\ventilator_server_2.0\csv_output\breath_data\PruebaRLS_AUTO_STOP2.csv'; % Reemplaza con la ruta de tu archivo
data = readtable(filename); % Lee el archivo como una tabla


% Extraer columnas
timestamp = data.timestamp/1000;
valveInput = data.ValveInput;
valveOutput = data.ValveOutput;
Error = data.Error;
ref = data.Referencia;
Pressure = data.Presion/1000;
Phat = data.Presionpredicha/10;
mode = data.respiratoryMode;
KKalman = data.KKalman;
Pinit = data.Pinit;
Kestimada = data.Kestimada;
Tauestimada = data.Tauestimada;

% Colores definidos manualmente
colors = lines(6);  % Paleta de colores

% Gráfica 1 - Valvulas y error
figure;
yyaxis left
plot(timestamp, valveInput, '-', 'LineWidth', 1.5, 'Color', colors(1,:));
hold on;
plot(timestamp, valveOutput, '-', 'LineWidth', 1.5, 'Color', colors(2,:));
plot(timestamp, Error, '-', 'LineWidth', 1.5, 'Color', colors(5,:));
plot(timestamp, ref, '-', 'LineWidth', 1.5, 'Color', colors(3,:));
ylabel('Valve Input / Output / Error / Referencia ');

yyaxis right
plot(timestamp, mode, '--k', 'LineWidth', 1.5);
ylabel('Respiratory Mode');

xlabel('Timestamp');
title('Válvulas, Error y Modo');
legend('Valve Input', 'Valve Output', 'Error', 'Referencia', 'Mode');
grid on;

% Gráfica 2 - Presiones y errores
figure;
yyaxis left
plot(timestamp, Error, '-', 'LineWidth', 1.5, 'Color', colors(1,:));
hold on;
plot(timestamp, Pressure, '-', 'LineWidth', 1.5, 'Color', colors(2,:));
plot(timestamp, Phat, '-', 'LineWidth', 1.5, 'Color', colors(5,:));
plot(timestamp, ref, '-', 'LineWidth', 1.5, 'Color', colors(3,:));
ylabel('Error / Pressure / Ppredicted / Referencia');

yyaxis right
plot(timestamp, mode, '--k', 'LineWidth', 1.5);
ylabel('Respiratory Mode');

xlabel('Timestamp');
title('Presiones y errores');
legend('Error', 'Presion', 'Ppredicted', 'Referencia', 'Mode');
grid on;

% Gráfica 3 - Kalman inhalacion
figure;
yyaxis left
plot(timestamp, KKalman, '-', 'LineWidth', 1.5, 'Color', colors(1,:));
hold on;
plot(timestamp, Pinit, '-', 'LineWidth', 1.5, 'Color', colors(2,:));
plot(timestamp, Phat, '-', 'LineWidth', 1.5, 'Color', colors(3,:));
plot(timestamp, Pressure, '-', 'LineWidth', 1.5, 'Color', colors(4,:));
plot(timestamp, valveInput, '-', 'LineWidth', 1.5, 'Color', colors(5,:));
ylabel('Kkalman / Pinit / Phat / Pressure / ValveInput');

yyaxis right
plot(timestamp, mode, '--k', 'LineWidth', 1.5);
ylabel('Respiratory Mode');

xlabel('Timestamp');
title('Kalman Inhalacion');
legend('KKalman', 'Pinit', 'Phat', 'Pressure', 'ValveInput', 'Mode');
grid on;

% Grafica 4 - Estimaciones

figure;
yyaxis left
plot(timestamp, Kestimada, '-', 'LineWidth', 1.5, 'Color', colors(1,:));
hold on;
plot(timestamp, Tauestimada, '-', 'LineWidth', 1.5, 'Color', colors(2,:));
plot(timestamp, KKalman, '-', 'LineWidth', 1.5, 'Color', colors(5,:));
plot(timestamp, Phat, '-', 'LineWidth', 1.5, 'Color', colors(6,:));
ylabel('Kest/ Tauest / KKalman / Phat');

yyaxis right
plot(timestamp, mode, '--k', 'LineWidth', 1.5);
ylabel('Estimaciones');

xlabel('Timestamp');
title('Estimaciones');
legend('Kestimada', 'TauEstimada', 'KKalman', 'Phat');
grid on;