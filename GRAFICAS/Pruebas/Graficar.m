% Paso 1: Cargar el archivo CSV
filename = 'C:\Users\Usuario\Desktop\Uni\TFG\ventilator_server_2.0\csv_output\sensor_data\TEST_ESCALON_FLUKE_SIN_APROX.csv'; % Reemplaza con la ruta de tu archivo
data = readtable(filename); % Lee el archivo como una tabla
%writetable(data, 'data.csv'); % Guarda los datos en un archivo CSV
filename = 'C:\Users\Usuario\Desktop\Uni\TFG\ventilator_server_2.0\csv_output\sensor_data\TEST_ESCALON_FLUKE_KC_05.csv'; % Reemplaza con la ruta de tu archivo
data2 = readtable(filename);

%filename = 'C:\Users\Usuario\Desktop\Uni\TFG\ventilator_server_2.0\csv_output\sensor_data\TEST_ESCALON_FLUKE_KC_2.csv'; % Reemplaza con la ruta de tu archivo
%data3 = readtable(filename);

% Paso 2: Verificar los datos cargados
disp(data);

% Paso 3: Extraer columnas específicas para graficar
pressureInput = data.pressureInput; % Columna 'pressureInput'
pressureOutput = data.pressureOutput; % Columna 'pressureOutput' 
pressure_KC_SIN_APROX = (pressureOutput + pressureInput) / 2; 
timestamp = data.timestamp/10000; % Columna 'timestamp'

pressureInput = data2.pressureInput; % Columna 'pressureInput'
pressureOutput = data2.pressureOutput; % Columna 'pressureOutput' 
pressure_KC_2 = (pressureOutput + pressureInput) / 2; 
timestamp2 = data2.timestamp/10000; % Columna 'timestamp'

%pressureInput = data3.pressureInput; % Columna 'pressureInput'
%pressureOutput = data3.pressureOutput; % Columna 'pressureOutput'
%pressure_KC_05 = (pressureOutput + pressureInput) / 2; 
%timestamp3 = data3.timestamp/10000; % Columna 'timestamp'

% Paso 4: Graficar
figure;
% Subgráfico 1: KC SIN APROX
subplot(2,1,1); % Tres filas, una columna, primer gráfico
plot(timestamp, pressure_KC_SIN_APROX, 'r-');
xlabel('Tiempo (s)');
ylabel('Presión (Pa)');
title('KC SIN APROX');
grid on;

% Subgráfico 2: KC 2
subplot(2,1,2); % Tres filas, una columna, segundo gráfico
plot(timestamp2, pressure_KC_05, 'g-');
xlabel('Tiempo (s)');
ylabel('Presión (Pa)');
title('KC 0.5');
grid on;

% Subgráfico 3: KC 0.5
%subplot(3,1,3); % Tres filas, una columna, tercer gráfico
%plot(timestamp3, pressure_KC_05, 'b-');
%xlabel('Tiempo (s)');
%ylabel('Presión (Pa)');
%title('KC 0.5');
%grid on;


%subplot(2,1,1);plot(timestamp, pressureInput, 'DisplayName', 'Pressure Input');
%hold on;
%subplot(2,1,1);plot(timestamp, pressureOutput, 'DisplayName', 'Pressure Output');

%subplot(2,1,1);plot(timestamp, flowInput, 'DisplayName', 'Flow Input');
%hold on;
%subplot(2,1,1);plot(timestamp, flowOutput, 'DisplayName', 'Flow Output');

 % xlabel('Timestamp');
 % ylabel('Pressure');
 % title('Pressure');
 % legend('show');
 % grid on;
% subplot(2,1,2);plot(timestamp, valveInput, 'DisplayName', 'Valve Input');
% subplot(2,1,2);plot(timestamp, valveOutput, 'DisplayName', 'Valve Output');
% hold off;
% 
% 
% % Personalizar la gráfica
% xlabel('Timestamp');
% ylabel('Valve');
% title('Valve Input vs Output');
% legend('show');
% grid on;
% 
% figure;
% hold on;
% plot(timestamp, valveInput, 'DisplayName', 'Valve Input');
% %plot(timestamp, valveOutput, 'DisplayName', 'Valve Output');
% plot(timestamp, pressureInput, 'DisplayName', 'Pressure');
% hold off;
% 
% % Personalizar la gráfica
% xlabel('Timestamp');
% ylabel('Pressure & valve');
% title('Pressure vs Valve');
% legend('show');
% grid on;
% 
% data_inhale = [timestamp', valveInput', pressure']; % Ajusta los nombres de las variables
% writematrix(data_inhale, 'data_inhale.csv'); % Guarda los datos en un archivo CSV
% 
% 
% data_exhale = [timestamp', valveOutput', pressure']; % Ajusta los nombres de las variables
% writematrix(data_exhale, 'data_exhale.csv'); % Guarda los datos en un archivo CSV
