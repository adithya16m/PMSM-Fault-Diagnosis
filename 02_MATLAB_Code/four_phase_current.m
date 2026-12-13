clc;
clear;
close all;
%% Step 1: Define the sampling parameters
Fs = 10000;              % Sampling frequency (Hz)
Ts = 1/Fs;               % Sampling time (seconds)
t = 0:Ts:0.1-Ts;         % Time vector (0 to 0.1 seconds)
%% Step 2: Define the electrical parameters
f = 200;                 % Electrical frequency (Hz)
I_peak = 5;              % Peak phase current (A)
%% Step 3: Generate Phase-A current
Ia = I_peak * sin(2*pi*f*t);
%% Step 4: Plot Phase-A current
figure;
plot(t, Ia, 'LineWidth', 1.2);
xlabel('Time (s)');
ylabel('Current (A)');
title('Phase-A Current');
grid on;
%% Step 5: Calculate peak current
peak_current = max(abs(Ia));
fprintf('Peak current = %.2f A\n', peak_current);
%% Step 6: Calculate RMS current
rms_current = rms(Ia);
fprintf('RMS current = %.2f A\n', rms_current);