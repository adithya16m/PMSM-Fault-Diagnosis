clc 
clear;
close all;
Fs=10000;
Ts=1/Fs;
t=0:Ts:0.1-Ts;
N=length(t);
fprintf('Sampling frequency = %.0f Hz\n',Fs);
fprintf('Sampling time = %.6f s\n',Ts);
fprintf('Number of samples = %d\n',N);
figure;
stem(t(1:50),t(1:50));
xlabel('Time (s)');
ylabel('Sample Value');
title('Time Samples');
grid on;