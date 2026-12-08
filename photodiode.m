clc;
clear all;
close all;

lambda = [600 650 700 750 800 850 900 950 1000];
alpha = [4.1e3 2.9e3 2.0e3 1.4e3 0.97e3 630 370 190 70];
W = [1 5 10 20 50];

% Convert mm into cm
W_cm = W * 1e-1;

% Quantum Efficiency Plot
figure;
hold on;
for i = 1:length(W_cm)
    eta = 1 - exp(-alpha .* W_cm(i));
    plot(lambda, eta, 'LineWidth', 2);
end
xlabel('Wavelength (nm)');
ylabel('Quantum Efficiency');
title('Quantum Efficiency vs Wavelength');
legend('1 mm', '5 mm', '10 mm', '20 mm', '50 mm');
grid on;
hold off;

% Responsivity Calculation
eta_5 = 1 - exp(-alpha .* W_cm(5));
R = (eta_5 .* lambda) / 1.24;

% Responsivity Plot
figure;
plot(lambda, R, 'r-o', 'LineWidth', 2);
xlabel('Wavelength (nm)');
ylabel('Responsivity (A/W)');
title('Responsivity vs Wavelength');
grid on;
