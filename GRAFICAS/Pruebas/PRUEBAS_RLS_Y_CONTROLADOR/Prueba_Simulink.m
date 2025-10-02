%% PRUEBA SIMULINK
% Crea un nuevo modelo
model = 'PI_Controller_Model';
new_system(model);
open_system(model);

% Parámetros
Ts = 0.01;
num = [0.168];
den = [1 -0.9948];

% Step
add_block('simulink/Sources/Step', [model '/Step'], 'Time', '0', 'Before', '0', 'After', '1');

% Sum
add_block('simulink/Math Operations/Sum', [model '/Sum'], 'Inputs', '+-');

% PID Controller
add_block('simulink/Continuous/PID Controller', [model '/PI Controller']);
set_param([model '/PI Controller'], 'SampleTime', num2str(Ts));

% Discrete Transfer Function (plant)
add_block('simulink/Discrete/Discrete Transfer Fcn', [model '/Plant'], ...
    'Numerator', mat2str(num), 'Denominator', mat2str(den), 'SampleTime', num2str(Ts));

% Scope
add_block('simulink/Sinks/Scope', [model '/Scope']);

% Conexiones
add_line(model, 'Step/1', 'Sum/1');
add_line(model, 'Plant/1', 'Sum/2');
add_line(model, 'Sum/1', 'PI Controller/1');
add_line(model, 'PI Controller/1', 'Plant/1');
add_line(model, 'Plant/1', 'Scope/1');

% Organiza
Simulink.BlockDiagram.arrangeSystem(model);

% Guarda modelo
save_system(model);

disp('✅ Modelo Simulink creado. Abre PI_Controller_Model.slx en MATLAB.');
