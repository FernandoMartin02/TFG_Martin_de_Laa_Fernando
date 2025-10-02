% Cargar datos desde un archivo Excel
datos = readmatrix('Prueba_Volumen.xlsx');

% Separar columnas
tiempo = datos(:,1) * 10000;
valores = datos(:,2) * 1000;

% Graficar los datos
plot(tiempo, valores);
xlabel('Tiempo (s)');
ylabel('Valor');
title('Datos del Fluke VT900A en MATLAB');
grid on;
