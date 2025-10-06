t_inicio = 0;          
t_final  = 0.01;       
x0 = [0; 0];           

%% Resolución numérica del sistema
opts = odeset('MaxStep', 1e-7);
[t,x]=ode45(@Edo_convertidor,[0 0.01],[0 0],opts); 

%% Gráficas de resultados
figure('Name','Respuesta del convertidor CD-CD', 'NumberTitle','off');

% --- Corriente ---
subplot(2,1,1);
plot(t, x(:,1), 'r', 'LineWidth', 1.2);
xlabel('Tiempo (s)', 'FontWeight', 'bold');
ylabel('Corriente i(t) [A]', 'FontWeight', 'bold');
title('Evolución de la Corriente', 'FontWeight', 'bold');
grid on;

% --- Voltaje ---
subplot(2,1,2);
plot(t, x(:,2), 'b', 'LineWidth', 1.2);
xlabel('Tiempo (s)', 'FontWeight', 'bold');
ylabel('Voltaje v(t) [V]', 'FontWeight', 'bold');
title('Evolución del Voltaje', 'FontWeight', 'bold');
grid on;
