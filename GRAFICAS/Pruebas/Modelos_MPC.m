% s = tf('s');
% 
% % Función de transferencia para inhalación
% G_inhale = (0.5) / (0.63*s + 1) * exp(-0.01 * s);
% 
% % Función de transferencia para exhalación
% G_exhale = (0.5) / (2.5*s + 1) * exp(-0.01 * s);
% 
% Ts = 0.01;  % Período de muestreo de 10 ms
% plant_inhale = c2d(G_inhale, Ts, 'tustin');
% plant_exhale = c2d(G_exhale, Ts, 'tustin');
% 
% 
% % Crear el objeto MPC para Inhalación
% mpc_controller_Inhale = mpc(plant_inhale);
% 
% % Definir horizontes
% mpc_controller_Inhale.PredictionHorizon = 20;
% mpc_controller_Inhale.ControlHorizon = 5;
% 
% % Definir restricciones en la variable manipulada (MV - Válvula)
% mpc_controller_Inhale.MV.Min = 0;
% mpc_controller_Inhale.MV.Max = 100;
% 
% % Definir restricciones en la variable de salida (OV - Presión)
% mpc_controller_Inhale.OV.Min = 10;   % Presión mínima permitida
% mpc_controller_Inhale.OV.Max = 30; % Presión máxima permitida
% 
% % Eliminar perturbaciones medidas
% mpc_controller_Inhale.Model.Disturbance = [];
% 
% mpc_controller_Inhale.Weights.OV = 10; % Aumentar el peso de la salida
% mpc_controller_Inhale.Weights.MV = 0.01; 
% 
% mpc_controller_Exhale = mpc(plant_exhale);
% 
% % Definir horizontes
% mpc_controller_Exhale.PredictionHorizon = 20;
% mpc_controller_Exhale.ControlHorizon = 5;
% 
% % Definir restricciones (ejemplo: presión entre 0 y 40)
% mpc_controller_Exhale.MV.Min = 0;
% mpc_controller_Exhale.MV.Max = 100;
% 
% % Definir restricciones en la variable de salida (OV - Presión)
% mpc_controller_Exhale.OV.Min = 10;   % Presión mínima permitida
% mpc_controller_Exhale.OV.Max = 30; % Presión máxima permitida
% 
% mpc_controller_Exhale.Model.Disturbance = [];
% 
% mpc_controller_Exhale.Weights.OV = 10; % Aumentar el peso de la salida
% mpc_controller_Exhale.Weights.MV = 0.1; 

% Parámetros
Ts = 0.01; % Tiempo de muestreo en segundos (debe coincidir con el del bloque Adaptive MPC)

% Modelo continuo de prueba (solo para definir estructura)
A = -1;
B = 1;
C = 1;
D = 0;
sys_c = ss(A, B, C, D);   % modelo continuo

% Convertir a sistema discreto
sys_d = c2d(sys_c, Ts);   % <- ¡esto es clave!

% Crear objeto MPC usando el modelo discreto
mpcobj = mpc(sys_d, Ts);

% Ajustes mínimos necesarios
mpcobj.PredictionHorizon = 10;
mpcobj.ControlHorizon = 2;

% Asignar al workspace con el nombre esperado por el bloque
assignin('base', 'mpcobj', mpcobj);
