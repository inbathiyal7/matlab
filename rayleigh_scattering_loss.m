clc;
clear;
close all;

n = 1.460;
Tf = 1400;
beta = 6.8e-12;
p = 0.285;
k = 1.38e-23;

lambda = linspace(0.5,5,500)*1e-6;

alpha = (8*pi^3*n^8*p^2*beta*k*Tf)./(3*lambda.^4);

% Normalize to the value at the shortest wavelength
alpha = alpha/alpha(1);

plot(lambda*1e6,alpha,'LineWidth',2);
grid on;

xlabel('Wavelength (\mum)');
ylabel('Rayleigh Scattering Loss');
title('Rayleigh Scattering Loss');
