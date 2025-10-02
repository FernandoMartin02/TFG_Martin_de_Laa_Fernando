% Paso 1: Cargar el archivo CSV
filename = 'C:\Users\Usuario\Desktop\Uni\TFG\ventilator_server_2.0\csv_output\sensor_data\2024-12-17T13_22_52.202Z.csv'; % Reemplaza con la ruta de tu archivo
data = readtable(filename); % Lee el archivo como una tabla

% Paso 2: Extraer columnas específicas para graficar
pressureInput = data.pressureInput; % Columna 'pressureInput'
pressureOutput = data.pressureOutput; % Columna 'pressureOutput'
pressure = (pressureOutput + pressureInput) / 2; 
valveInput = data.valveInput; % Columna 'pressureInput'
valveOutput = data.valveOutput; % Columna 'pressureOutput'

timestamp = data.timestamp; % Columna 'timestamp'
% Crear un nuevo vector de tiempo uniforme
Ts = 10; % Intervalo de muestreo deseado (ajústalo según tus datos)
tiempo_uniforme = (timestamp(1):Ts:timestamp(end))'; % Vector uniforme

entrada1 = valveInput;
entrada2 = valveOutput;
salida = pressure;


entrada1_uniforme = interp1(timestamp, entrada1, tiempo_uniforme, 'linear');
entrada2_uniforme = interp1(timestamp, entrada2, tiempo_uniforme, 'linear');
salida_uniforme = interp1(timestamp, salida, tiempo_uniforme, 'linear');

% Crear un conjunto de datos de identificación con muestreo uniforme
entradas = [entrada1_uniforme, entrada2_uniforme]; % Entradas concatenadas
datos_uniformes = iddata(salida_uniforme, entradas, Ts); % Objeto iddata

np = 2; % Número de polos
nc = 1; % Número de ceros
sys = tfest(datos_uniformes, np, nc); % Ajustar modelo

sys.InputName = {'Valvula_Entrada', 'Valvula_Salida'};
sys.OutputName = 'Presion_Pulmonar';
sys

compare(datos_uniformes, sys);

G11 = sys(1,1); % Función de transferencia para la válvula de entrada
G12 = sys(1,2); % Función de transferencia para la válvula de salida

save('modelo_MIMO.mat', 'sys');

bode(sys);

%%step(sys);

salida_simulada = lsim(sys, entradas, tiempo_uniforme);
plot(tiempo_uniforme, salida_simulada, 'b', 'LineWidth', 1.5);

