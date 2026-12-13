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


%% STEP 3: Generate healthy Phase-A current

Ia = I_peak * sin(2*pi*f*t);


%% STEP 4: Number of samples

N = length(Ia);


%% STEP 5: Calculate FFT

Y = fft(Ia);


%% STEP 6: Calculate two-sided magnitude

P2 = abs(Y/N);


%% STEP 7: Convert to single-sided spectrum

P1 = P2(1:N/2+1);


%% STEP 8: Account for negative-frequency components

P1(2:end-1) = 2*P1(2:end-1);


%% STEP 9: Create frequency axis

f_axis = Fs*(0:N/2)/N;


%% STEP 10: Plot single-sided FFT

figure;

plot(f_axis,P1,'LineWidth',1.2);

xlabel('Frequency (Hz)');
ylabel('Magnitude');

title('Single-Sided FFT of Healthy Phase-A Current');

xlim([0 1000]);

grid on;


%% STEP 11: Find dominant frequency

[peak_value,peak_index] = max(P1);

dominant_frequency = f_axis(peak_index);


%% STEP 12: Display results

fprintf('\n');
fprintf('===== SINGLE-SIDED FFT ANALYSIS =====\n');
fprintf('\n');

fprintf('Sampling frequency = %.0f Hz\n',Fs);

fprintf('Number of samples = %d\n',N);

fprintf('Frequency resolution = %.2f Hz\n',Fs/N);

fprintf('Dominant frequency = %.2f Hz\n', ...
    dominant_frequency);

fprintf('Single-sided peak magnitude = %.4f A\n', ...
    peak_value);