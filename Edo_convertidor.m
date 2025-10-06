function dx = Edo_convertidor(t, x)

    %% Parámetros del sistema
    L = 2e-3;       % Inductancia (H)
    R = 10;         % Resistencia de carga (ohmios)
    C = 10e-6;      % Capacitancia (F)
    U = 32;         % Voltaje de entrada (V)
    f_pwm = 100e3;  % Frecuencia PWM (Hz)
    T_pwm = 1 / f_pwm;  % Período PWM (s)
    duty_cycle = 0.4;   % Ciclo de trabajo (fracción)

    %% Señal de control PWM
    d = @(t) (mod(t, T_pwm) < duty_cycle * T_pwm);

    %% Ecuaciones diferenciales del sistema
    dx = zeros(2, 1);
    
    dx(1) = -(1 / L) * x(2) + (U / L) * d(t);

    dx(2) = (1 / C) * x(1) - (1 / (R * C)) * x(2);

end