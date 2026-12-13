clc;
clear;
close all;

%% STEP 1: Sampling parameters

Fs = 10000;
Ts = 1/Fs;

t = 0:Ts:0.1-Ts;


%% STEP 2: Electrical parameters

f = 200;
I_peak = 5;


%% STEP 3: Generate healthy Phase-A current

Ia = I_peak * sin(2*pi*f*t);


%% STEP 4: Calculate FFT

N = length(Ia);

X = fft(Ia);


%% STEP 5: Create frequency axis

f_axis = (0:N-1)*(Fs/N);


%% STEP 6: Calculate FFT magnitude

X_mag = abs(X)/N;


%% STEP 7: Plot FFT

figure;

plot(f_axis,X_mag,'LineWidth',1.2);

xlabel('Frequency (Hz)');
ylabel('Magnitude');

title('FFT of Healthy Phase-A Current');

xlim([0 1000]);

grid on;


%% STEP 8: Find dominant frequency

[peak_value,peak_index] = max(X_mag);

dominant_frequency = f_axis(peak_index);

fprintf('\n');
fprintf('===== FFT ANALYSIS =====\n');
fprintf('\n');

fprintf('Sampling frequency = %.0f Hz\n',Fs);

fprintf('Number of samples = %d\n',N);

fprintf('Frequency resolution = %.2f Hz\n',Fs/N);

fprintf('Dominant frequency = %.2f Hz\n', ...
    dominant_frequency);

fprintf('FFT peak magnitude = %.4f\n', ...
    peak_value);