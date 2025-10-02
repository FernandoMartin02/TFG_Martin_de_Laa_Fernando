fis_inhalacion = mamfis('Name', 'ControlInhalacion');

% Entradas: Error y Derivada del Error
fis_inhalacion = addInput(fis_inhalacion, [-30 30], 'Name', 'Error');
fis_inhalacion = addInput(fis_inhalacion, [-100 100], 'Name', 'DerivadaError');

% Salida: Control de Presión
fis_inhalacion = addOutput(fis_inhalacion, [0 100], 'Name', 'PresionControl');

% Funciones de pertenencia para el Error (Gaussianas)
fis_inhalacion = addMF(fis_inhalacion, 'Error', 'gaussmf', [5 -30], 'Name', 'Negativo');
fis_inhalacion = addMF(fis_inhalacion, 'Error', 'gaussmf', [8 -10], 'Name', 'NP');
fis_inhalacion = addMF(fis_inhalacion, 'Error', 'gaussmf', [1 0], 'Name', 'Cero');
fis_inhalacion = addMF(fis_inhalacion, 'Error', 'gaussmf', [8 10], 'Name', 'PP');
fis_inhalacion = addMF(fis_inhalacion, 'Error', 'gaussmf', [5 30], 'Name', 'Positivo');

% Funciones de pertenencia para la Derivada del Error (Gaussianas)
fis_inhalacion = addMF(fis_inhalacion, 'DerivadaError', 'gauss2mf', [4 -40 4 -15], 'Name', 'Decreciente');
fis_inhalacion = addMF(fis_inhalacion, 'DerivadaError', 'gaussmf', [5 0], 'Name', 'Estable');
fis_inhalacion = addMF(fis_inhalacion, 'DerivadaError', 'gauss2mf', [4 15 4 40], 'Name', 'Creciente');

% Funciones de pertenencia para la salida PresionControl (Gaussianas)
fis_inhalacion = addMF(fis_inhalacion, 'PresionControl', 'gaussmf', [15 0], 'Name', 'RF');
fis_inhalacion = addMF(fis_inhalacion, 'PresionControl', 'gaussmf', [15 30], 'Name', 'RL');
fis_inhalacion = addMF(fis_inhalacion, 'PresionControl', 'gaussmf', [10 50], 'Name', 'Mantener');
fis_inhalacion = addMF(fis_inhalacion, 'PresionControl', 'gaussmf', [10 65], 'Name', 'AML');
fis_inhalacion = addMF(fis_inhalacion, 'PresionControl', 'gaussmf', [10 80], 'Name', 'AL');
fis_inhalacion = addMF(fis_inhalacion, 'PresionControl', 'gaussmf', [10 100], 'Name', 'AF');


% Reglas Borrosas
rule1 = "If Error is Negativo and DerivadaError is Creciente then PresionControl is RL";
rule2 = "If Error is Negativo and DerivadaError is Decreciente then PresionControl is RF";
rule3 = "If Error is Positivo and DerivadaError is Decreciente then PresionControl is AL";
rule8 = "If Error is PP and DerivadaError is Creciente then PresionControl is AML";
rule9 = "If Error is PP and DerivadaError is Decreciente then PresionControl is AML";
rule4 = "If Error is Positivo and DerivadaError is Creciente then PresionControl is AF";
rule5 = "If Error is Cero and DerivadaError is Estable then PresionControl is Mantener";
rule6 = "If Error is Cero and DerivadaError is Creciente then PresionControl is RL";
rule7 = "If Error is Cero and DerivadaError is Decreciente then PresionControl is AL";


fis_inhalacion = addRule(fis_inhalacion, [rule1, rule2, rule3, rule4, rule5, rule6, rule7, rule8, rule9]);


writeFIS(fis_inhalacion, 'ControlInhalacion.fis');
