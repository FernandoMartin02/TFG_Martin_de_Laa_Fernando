%% INHALACION

% Paso 1: Cargar el archivo CSV
filename = 'C:\Users\Usuario\Desktop\Uni\TFG\ventilator_server_2.0\csv_output\breath_data\PRUEBA_PI_CHR_PULMON _CALIBRADO_alphapi010.csv'; % Reemplaza con la ruta de tu archivo
data = readtable(filename); % Lee el archivo como una tabla


% % Extraer columnas
% timestamp = data.timestamp/1000;
% valveInput = data.ValveInput;
% valveOutput = data.ValveOutput;
% error = data.ERRORR;
% ref = data.Referencia;
% Pressure = data.Pressure/1000;
% mode = data.respiratoryMode;
% kp_insp = data.KPINSPIRATION;
% ki_insp = data.KIINSPIRATION;
% kp_exp = data.KPEXPIRATION;
% ki_exp = data.KIEXPIRATION;


% Colores definidos manualmente
colors = lines(6);  % Paleta de colores

% Gráfica 1 - Salidas de válvulas y error + modo
figure;
yyaxis left
plot(timestamp, valveInput, '-', 'LineWidth', 1.5, 'Color', colors(1,:));
hold on;
plot(timestamp, valveOutput, '-', 'LineWidth', 1.5, 'Color', colors(2,:));
plot(timestamp, error, '-', 'LineWidth', 1.5, 'Color', colors(5,:));
plot(timestamp, ref, '-', 'LineWidth', 1.5, 'Color', colors(3,:));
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

%% 2

% Paso 1: Cargar el archivo CSV
filename = 'C:\Users\Usuario\Desktop\Uni\TFG\ventilator_server_2.0\csv_output\breath_data\2025-09-21T11_53_45.018Z.csv'; % Reemplaza con la ruta de tu archivo
data = readmatrix(filename); % Lee el archivo como una tabla

% Extraer columnas
timestamp           = data(:,12) ./ 1000;
%valveOutput         = data(:,8);
Valorproporcional   = data(:,5);
Valorintegral       = data(:,9);
%Valorderiv          = data(:,7);
%Ypred                  = data(:,5);
ref                 = data(:,4);
Pressure            = data(:,3);
Inspiration         = data(:,1);
k                   = data(:,10)./10;
k2                   = data(:,6)./10;
%kp                  = data(:,8)./10;
%ki                  = data(:,11);
Tau                 = data(:,7);
Tau2                 = data(:,8)./10;
PredPressure        = data(:,2);
valveInput          = data(:,11);%= Valorproporcional + Valorintegral;%= data(:,9);

% Crear figura
figure;

% --- Subplot superior: Presiones, referencias y parámetros
subplot(3,1,1);
plot(timestamp, Pressure, 'b', 'DisplayName', 'Pressure'); hold on;
plot(timestamp, PredPressure, 'r--', 'DisplayName', 'Predicted Pressure');
plot(timestamp, ref, 'g', 'DisplayName', 'Reference');
%plot(timestamp, Ypred, 'm', 'DisplayName', 'Y Predicted');
%plot(timestamp, error, 'k', 'DisplayName', 'Error');
%plot(timestamp, k, 'm', 'DisplayName', 'K');
%plot(timestamp, Tau, 'c', 'DisplayName', 'Tau');
grid on;
title('Presiones, Referencia, Error y Parámetros');
xlabel('Tiempo [s]');
ylabel('Valores');
legend;
hold off;

subplot(3,1,2);
hold on;
%plot(timestamp, kp, 'b', 'DisplayName', 'Kp'); hold on;
%plot(timestamp, ki, 'r--', 'DisplayName', 'Ki');
plot(timestamp, k, 'g', 'DisplayName', 'K');
plot(timestamp, Tau, 'k', 'DisplayName', 'Tau');
plot(timestamp, k2, 'm', 'DisplayName', 'K2');
plot(timestamp, Tau2, 'c', 'DisplayName', 'Tau2');
%plot(timestamp, kd, 'm', 'DisplayName', 'Kd');
grid on;
title('Valores PI');
xlabel('Tiempo [s]');
ylabel('Valores');
legend;
hold off;

% --- Subplot inferior: Válvulas e inspiración
subplot(3,1,3);
plot(timestamp, valveInput, 'b', 'DisplayName', 'Valve Input'); hold on;
%plot(timestamp, valveOutput, 'k', 'DisplayName', 'ValveOutput');
plot(timestamp, Valorproporcional, 'm', 'DisplayName', 'Prop');
plot(timestamp, Valorintegral, 'c', 'DisplayName', 'Integ');
%plot(timestamp, valveOutput, 'r', 'DisplayName', 'Valve Output');
%plot(timestamp, Inspiration, 'g', 'DisplayName', 'Inspiration');
grid on;
title('Válvulas e Inspiración');
xlabel('Tiempo [s]');
ylabel('Valores');
legend;
hold off;

figure;
hold on;
hold on;
plot(timestamp, valveInput, 'g', 'DisplayName', 'ValveInput');
%plot(timestamp, valveOutput, 'k', 'DisplayName', 'ValveOutput');
plot(timestamp, Valorproporcional, 'm', 'DisplayName', 'Prop');
plot(timestamp, Valorintegral, 'c', 'DisplayName', 'Integ');
grid on;
legend;
hold off;



figure;
hold on;
plot(timestamp, Pressure, 'b', 'DisplayName', 'Pressure'); hold on;
plot(timestamp, PredPressure, 'r--', 'DisplayName', 'Predicted Pressure');
plot(timestamp, ref, 'g', 'DisplayName', 'Reference');
%plot(timestamp, Ypred, 'm', 'DisplayName', 'Y Predicted');
%plot(timestamp, error, 'k', 'DisplayName', 'Error');
%plot(timestamp, k, 'm', 'DisplayName', 'K');
%plot(timestamp, Tau, 'c', 'DisplayName', 'Tau');
grid on;
title('Presiones, Referencia, Error y Parámetros');
xlabel('Tiempo [s]');
ylabel('Valores');
legend;
hold off;

figure;
hold on;
% plot(timestamp, kp, 'b', 'DisplayName', 'Kp'); hold on;
% %plot(timestamp, ki, 'r--', 'DisplayName', 'Ki');
plot(timestamp, k, 'g', 'DisplayName', 'K');
plot(timestamp, Tau, 'k', 'DisplayName', 'Tau');
plot(timestamp, k2, 'm', 'DisplayName', 'K2');
plot(timestamp, Tau2, 'c', 'DisplayName', 'Tau2');
grid on;
title('Valores PI');
xlabel('Tiempo [s]');
ylabel('Valores PI');
legend;
hold off;


%% Prueba yBase

% Paso 1: Cargar el archivo CSV
filename = 'C:\Users\Usuario\Desktop\Uni\TFG\ventilator_server_2.0\csv_output\breath_data\2025-08-11T19_29_38.142Z.csv'; % Reemplaza con la ruta de tu archivo
data = readmatrix(filename); % Lee el archivo como una tabla

% Extraer columnas
timestamp           = data(:,12) ./ 1000;
valveInput          = data(:,9);
Y_Ybase         = data(:,8);
Valorproporcional   = data(:,10);
Valorintegral       = data(:,7);
%Valorderiv          = data(:,7);
kd                  = data(:,5);
ref                 = data(:,4);
Pressure            = data(:,3);
Inspiration         = data(:,1);
%k                   = data(:,7);
kp                  = data(:,6);
ki                  = data(:,11);
%Tau                 = data(:,8);
PredPressure        = data(:,2);

% Crear figura
figure;

% --- Subplot superior: Presiones, referencias y parámetros
subplot(3,1,1);
plot(timestamp, Pressure, 'b', 'DisplayName', 'Pressure'); hold on;
plot(timestamp, PredPressure, 'r--', 'DisplayName', 'Predicted Pressure');
plot(timestamp, ref, 'g', 'DisplayName', 'Reference');
%plot(timestamp, error, 'k', 'DisplayName', 'Error');
%plot(timestamp, k, 'm', 'DisplayName', 'K');
%plot(timestamp, Tau, 'c', 'DisplayName', 'Tau');
grid on;
title('Presiones, Referencia, Error y Parámetros');
xlabel('Tiempo [s]');
ylabel('Valores');
legend;
hold off;

subplot(3,1,2);
hold on;
plot(timestamp, Pressure, 'b', 'DisplayName', 'Pressure'); hold on;
plot(timestamp, Y_Ybase , 'r', 'DisplayName', 'Y-Ybase '); hold on;
plot(timestamp, Y_Ybase-Pressure+PredPressure , 'g', 'DisplayName', 'Ypredicted-Ybase '); hold on;
%plot(timestamp, ki, 'r--', 'DisplayName', 'Ki');
%plot(timestamp, k, 'g', 'DisplayName', 'K');
%plot(timestamp, Tau, 'k', 'DisplayName', 'Tau');
%plot(timestamp, kd, 'm', 'DisplayName', 'Kd');
grid on;
title('y_base');
xlabel('Tiempo [s]');
ylabel('Valores');
legend;
hold off;

% --- Subplot inferior: Válvulas e inspiración
subplot(3,1,3);
plot(timestamp, valveInput, 'b', 'DisplayName', 'Valve Input'); hold on;
%plot(timestamp, valveOutput, 'k', 'DisplayName', 'ValveOutput');
plot(timestamp, Valorproporcional, 'm', 'DisplayName', 'Prop');
plot(timestamp, Valorintegral, 'c', 'DisplayName', 'Integ');
%plot(timestamp, valveOutput, 'r', 'DisplayName', 'Valve Output');
%plot(timestamp, Inspiration, 'g', 'DisplayName', 'Inspiration');
grid on;
title('Válvulas e Inspiración');
xlabel('Tiempo [s]');
ylabel('Valores');
legend;
hold off;