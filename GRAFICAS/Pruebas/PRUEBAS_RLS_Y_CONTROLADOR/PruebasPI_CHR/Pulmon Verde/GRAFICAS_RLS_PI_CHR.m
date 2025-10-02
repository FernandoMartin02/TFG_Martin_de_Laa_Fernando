%% INHALACION

% Paso 1: Cargar el archivo CSV
filename = 'C:\Users\Usuario\Desktop\Uni\TFG\Graficas\Pruebas\PRUEBAS_RLS_Y_CONTROLADOR\PruebasPI_CHR\Pulmon Verde\PRUEBA_RLS_RAMPA_03_SIN_RETRASO_3.csv'; % Reemplaza con la ruta de tu archivo
data = readtable(filename); % Lee el archivo como una tabla


% Extraer columnas
timestamp = data.timestamp/1000;
valveInput = data.ValveInput;
valveOutput = data.ValveOutput;
error = data.ERRORR;
ref = data.Referencia;
Pressure = data.Pressure/1000;
mode = data.respiratoryMode;
kp_insp = data.KPINSPIRATION;
ki_insp = data.KIINSPIRATION;
kp_exp = data.KPEXPIRATION;
ki_exp = data.KIEXPIRATION;

% Colores definidos manualmente
colors = lines(6);  % Paleta de colores

% Gráfica 1 - Salidas de válvulas y error + modo
figure;
yyaxis left
plot(timestamp, valveInput, '-', 'LineWidth', 1.5, 'Color', colors(1,:));
hold on;
plot(timestamp, valveOutput, '-', 'LineWidth', 1.5, 'Color', colors(2,:));
plot(timestamp, error, '-', 'LineWidth', 1.5, 'Color', colors(5,:));
ylabel('Valve Input / Output / Error ');

yyaxis right
plot(timestamp, mode, '--k', 'LineWidth', 1.5);
ylabel('Respiratory Mode');

xlabel('Timestamp');
title('Válvulas, Error y Modo');
legend('Valve Input', 'Valve Output', 'Error', 'Referencia', 'Mode');
grid on;

% Gráfica 2 - Modo, Ganancias y Error
figure;
yyaxis left
plot(timestamp, kp_insp, '-', 'LineWidth', 1.5, 'Color', colors(1,:));
hold on;
plot(timestamp, ki_insp, '-', 'LineWidth', 1.5, 'Color', colors(2,:));
plot(timestamp, kp_exp, '-', 'LineWidth', 1.5, 'Color', colors(3,:));
plot(timestamp, ki_exp, '-', 'LineWidth', 1.5, 'Color', colors(4,:));
plot(timestamp, error, '-', 'LineWidth', 1.5, 'Color', colors(5,:));
ylabel('Gains / Error');

yyaxis right
plot(timestamp, mode, '--k', 'LineWidth', 1.5);
ylabel('Respiratory Mode');

xlabel('Timestamp');
title('Modo, Ganancias y Error');
legend('Kp Insp', 'Ki Insp', 'Kp Exp', 'Ki Exp', 'Error', 'Mode');
grid on;

% Grafica 3 - Modo, Presion, Ref y Error

figure;
yyaxis left
plot(timestamp, Pressure, '-', 'LineWidth', 1.5, 'Color', colors(1,:));
hold on;
plot(timestamp, ref, '-', 'LineWidth', 1.5, 'Color', colors(2,:));
plot(timestamp, error, '-', 'LineWidth', 1.5, 'Color', colors(5,:));
ylabel('Pressure/ Ref / Error');

yyaxis right
plot(timestamp, mode, '--k', 'LineWidth', 1.5);
ylabel('Respiratory Mode');

xlabel('Timestamp');
title('Modo, Pressure, Ref y Error');
legend('Presion', 'Referencia', 'Error', 'Mode');
grid on;