clc;
clear;
close all;

%% Sampling parameters

Fs = 10000;
Ts = 1/Fs;
t = 0:Ts:0.1-Ts;


%% Electrical parameters

f = 200;
I_peak = 5;


%% Three-phase currents

Ia = I_peak * sin(2*pi*f*t);

Ib = I_peak * sin(2*pi*f*t - 2*pi/3);

Ic = I_peak * sin(2*pi*f*t + 2*pi/3);


%% Calculate phase difference

phase_B = (2*pi/3)*(180/pi);

fprintf('Phase difference = %.2f degrees\n',phase_B);


%% Calculate electrical period

Te = 1/f;

phase_time_difference = Te/3;

fprintf('Electrical period = %.6f s\n',Te);

fprintf('120-degree time difference = %.6f s\n', ...
    phase_time_difference);


%% Plot one electrical cycle

figure;

plot(t,Ia,'LineWidth',1.2);
hold on;

plot(t,Ib,'LineWidth',1.2);
plot(t,Ic,'LineWidth',1.2);

hold off;

xlim([0 0.005]);

xlabel('Time (s)');
ylabel('Current (A)');

title('Three-Phase Current — One Electrical Cycle');

legend('I_a','I_b','I_c');

grid on;


%% Check current balance

I_sum = Ia + Ib + Ic;

maximum_sum = max(abs(I_sum));

fprintf('Maximum |Ia + Ib + Ic| = %.12f A\n',maximum_sum);