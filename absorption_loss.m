clc;
clear;
close all;

% Wavelength: 0.5 um to 5 um
lambda = linspace(0.5,5,500);

% Approximate intrinsic absorption
UV = 0.01*exp(-((lambda-0.5)/0.15).^2);
IR = 0.02*exp((lambda-2.5).^2);

absorption = UV + IR;

figure;
semilogy(lambda,absorption,'LineWidth',2);
grid on;

xlabel('Wavelength (\mum)');
ylabel('Absorption Loss');
title('Intrinsic Absorption of SiO2-GeO2 Fiber');
