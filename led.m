clc;
clear;
close all;

% Given parameters
P0 = 0.30;                 % DC optical output power in mW
f = 20e6:1e6:100e6;        % Frequency from 20 to 100 MHz

% Carrier lifetimes in seconds
tau1 = 5e-9;
tau2 = 2.5e-9;
tau3 = 2.7e-9;

% Calculate optical power response
P1 = P0 ./ sqrt(1 + (2*pi*f*tau1).^2);
P2 = P0 ./ sqrt(1 + (2*pi*f*tau2).^2);
P3 = P0 ./ sqrt(1 + (2*pi*f*tau3).^2);

% Plot optical power response
figure;
plot(f/1e6, P1, 'r', 'LineWidth', 2);
hold on;
plot(f/1e6, P2, 'b', 'LineWidth', 2);
plot(f/1e6, P3, 'g', 'LineWidth', 2);

grid on;
xlabel('Modulation Frequency (MHz)');
ylabel('Optical Output Power (mW)');
title('LED Optical Power Response');
legend('Lifetime = 5 ns', 'Lifetime = 2.5 ns', 'Lifetime = 2.7 ns');
hold off;
