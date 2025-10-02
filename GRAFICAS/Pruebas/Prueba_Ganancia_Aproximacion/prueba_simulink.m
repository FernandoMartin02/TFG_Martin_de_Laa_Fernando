%% -------- parámetros del proceso ----------
K      = 0.7;          % ganancia
tau    = 0.25;         % constante de tiempo [s]
theta  = 0.05;         % retardo muerto [s]

Tsub   = 1.5;          % tiempo de subida deseado [s]
Ts     = 0.01;         % paso de simulación

%% -------- ajuste SIMC --------------------
lambda = max(Tsub/2.2 , 3*theta);        % recomendación SIMC
Kp     =  tau / ( K * (lambda + theta) );
Ki     =  1   / (       lambda + theta ); % continuo
fprintf('Kp = %.3f | Ki = %.3f (Ki_discreto = %.3f)\n', ...
        Kp, Ki, Ki*Ts);

%% -------- modelo -------------------------
model = 'SIMC_PI_test';
new_system(model); open_system(model);

% -- bloques fuente / sumador
add_block('simulink/Sources/Step', [model '/SP'], ...
          'Time','0','After','1');
add_block('simulink/Math Operations/Sum',[model '/Sum'],'Inputs','+-');

% -- planta (sin retardo)
add_block('simulink/Continuous/Transfer Fcn', [model '/Plant'], ...
          'Numerator', mat2str(K), ...
          'Denominator', mat2str([tau 1]));

% -- retardo muerto
add_block('simulink/Continuous/Transport Delay', [model '/Delay'], ...
          'DelayTime', num2str(theta));

% -- PI (discreto)
add_block('simulink/Discrete/Discrete PID Controller', [model '/PI'], ...
          'SampleTime', num2str(Ts), ...
          'P', num2str(Kp), ...
          'I', num2str(Ki*Ts), ...      % “I” del bloque = Ki_discreto
          'D', '0', ...
          'Filter', 'off', ...
          'InitialConditionForIntegral','0');

% -- scope
add_block('simulink/Sinks/Scope',[model '/Scope']);

% -- conexiones
add_line(model,'SP/1','Sum/1');
add_line(model,'Delay/1','Sum/2');
add_line(model,'Sum/1','PI/1');
add_line(model,'PI/1','Plant/1');
add_line(model,'Plant/1','Delay/1');
add_line(model,'Delay/1','Scope/1');
add_line(model,'SP/1','Scope/2');

% -- solver
set_param(model,'Solver','FixedStepDiscrete','FixedStep',num2str(Ts));

save_system(model);
sim(model);
