clc;
clear;
close all;

%% STEP 1: Sampling parameters

Fs = 10000;                 % Sampling frequency (Hz)
Ts = 1/Fs;                  % Sampling time (s)
t = 0:Ts:0.1-Ts;            % Time vector (0 to 0.1 s)


%% STEP 2: Motor electrical parameters

f = 200;                    % Electrical frequency (Hz)
I_peak = 5;                 % Peak phase current (A)


%% STEP 3: Generate the three-phase currents

% Phase A: 0 degree
Ia = I_peak * sin(2*pi*f*t);

% Phase B: -120 degree
Ib = I_peak * sin(2*pi*f*t - 2*pi/3);

% Phase C: +120 degree
Ic = I_peak * sin(2*pi*f*t + 2*pi/3);


%% STEP 4: Plot all three phase currents

figure;

plot(t,Ia,'LineWidth',1.2);
hold on;

plot(t,Ib,'LineWidth',1.2);
plot(t,Ic,'LineWidth',1.2);

hold off;

xlabel('Time (s)');
ylabel('Current (A)');
title('Healthy Three-Phase PMSM Current');

legend('I_a','I_b','I_c');

grid on;


%% STEP 5: Calculate RMS current of each phase

Ia_rms = rms(Ia);
Ib_rms = rms(Ib);
Ic_rms = rms(Ic);


%% STEP 6: Display RMS values

fprintf('Ia RMS = %.3f A\n',Ia_rms);
fprintf('Ib RMS = %.3f A\n',Ib_rms);
fprintf('Ic RMS = %.3f A\n',Ic_rms);


%% STEP 7: Check three-phase current balance

I_sum = Ia + Ib + Ic;

maximum_current_sum = max(abs(I_sum));

fprintf('Maximum current sum = %.10f A\n',maximum_current_sum);


%% STEP 8: Display peak currents

Ia_peak = max(abs(Ia));
Ib_peak = max(abs(Ib));
Ic_peak = max(abs(Ic));

fprintf('Ia Peak = %.3f A\n',Ia_peak);
fprintf('Ib Peak = %.3f A\n',Ib_peak);
fprintf('Ic Peak = %.3f A\n',Ic_peak);