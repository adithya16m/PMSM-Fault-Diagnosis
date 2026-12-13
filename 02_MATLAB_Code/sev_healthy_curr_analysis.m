clc;
clear;
close all;

%% STEP 1: Sampling parameters

Fs = 10000;                  % Sampling frequency (Hz)
Ts = 1/Fs;                   % Sampling time (s)
t = 0:Ts:0.1-Ts;             % Time vector


%% STEP 2: Motor electrical parameters

f = 200;                     % Electrical frequency (Hz)
I_peak = 5;                  % Peak current (A)


%% STEP 3: Generate healthy three-phase currents

Ia = I_peak * sin(2*pi*f*t);

Ib = I_peak * sin(2*pi*f*t - 2*pi/3);

Ic = I_peak * sin(2*pi*f*t + 2*pi/3);


%% STEP 4: Calculate RMS current

Ia_rms = rms(Ia);
Ib_rms = rms(Ib);
Ic_rms = rms(Ic);


%% STEP 5: Calculate peak current

Ia_peak = max(abs(Ia));
Ib_peak = max(abs(Ib));
Ic_peak = max(abs(Ic));


%% STEP 6: Calculate mean current

Ia_mean = mean(Ia);
Ib_mean = mean(Ib);
Ic_mean = mean(Ic);


%% STEP 7: Calculate standard deviation

Ia_std = std(Ia);
Ib_std = std(Ib);
Ic_std = std(Ic);


%% STEP 8: Check current balance

I_sum = Ia + Ib + Ic;

maximum_current_sum = max(abs(I_sum));


%% STEP 9: Display results

fprintf('\n');
fprintf('===== HEALTHY THREE-PHASE CURRENT ANALYSIS =====\n');
fprintf('\n');

fprintf('Phase A:\n');
fprintf('RMS   = %.4f A\n', Ia_rms);
fprintf('Peak  = %.4f A\n', Ia_peak);
fprintf('Mean  = %.6f A\n', Ia_mean);
fprintf('Std   = %.4f A\n', Ia_std);

fprintf('\n');

fprintf('Phase B:\n');
fprintf('RMS   = %.4f A\n', Ib_rms);
fprintf('Peak  = %.4f A\n', Ib_peak);
fprintf('Mean  = %.6f A\n', Ib_mean);
fprintf('Std   = %.4f A\n', Ib_std);

fprintf('\n');

fprintf('Phase C:\n');
fprintf('RMS   = %.4f A\n', Ic_rms);
fprintf('Peak  = %.4f A\n', Ic_peak);
fprintf('Mean  = %.6f A\n', Ic_mean);
fprintf('Std   = %.4f A\n', Ic_std);

fprintf('\n');

fprintf('Maximum |Ia + Ib + Ic| = %.12f A\n', ...
    maximum_current_sum);