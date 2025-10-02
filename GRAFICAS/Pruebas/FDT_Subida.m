% Paso 1: Cargar el archivo CSV
filename = 'C:\Users\Usuario\Desktop\Uni\TFG\ventilator_server_2.0\csv_output\sensor_data\2024-12-17T13_22_52.202Z.csv'; % Reemplaza con la ruta de tu archivo
data = readtable(filename); % Lee el archivo como una tabla
% Definir el rango de timestamp deseado
timestamp_min = 101600;
timestamp_max = 102900;

% Filtrar los datos dentro del rango de timestamp
data_filtrada = data(data.timestamp >= timestamp_min & data.timestamp <= timestamp_max, :);

pressureInput = data_filtrada.pressureInput; % Columna 'pressureInput'
pressureOutput = data_filtrada.pressureOutput; % Columna 'pressureOutput'
pressure = (pressureOutput + pressureInput) / 2; 

figure;
plot(data_filtrada.timestamp, pressure, 'b', 'LineWidth', 1.5); 
legend('Pressure Input', 'Pressure Output');
xlabel('Timestamp'); ylabel('Pressure');
title('Datos Filtrados en el Rango de Timestamp');
grid on;

Ts = 0.01; % Tiempo de muestreo (ajústalo según tus datos)
data = iddata(pressure, data_filtrada.valveInput, Ts); % Crear el objeto de datos en MATLAB

% Ajustar un modelo de primer orden (1 polo, 1 cero)
sys = tfest(data, 1, 1);

% Mostrar la función de transferencia obtenida
sys
compare(data, sys);

G_inhale = (5.426) / (s + 0.4441);
compare(G_inhale, sys);