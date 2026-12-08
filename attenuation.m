clc;
clear all;
close all;

pin = 1;
alpha = 0.2;
L = 0:100;
pout = pin*10.^(-(alpha.*L)/10);
loss = alpha.*L;

figure;
plot(L,pout,'b','LineWidth',2);
xlabel('Fiber Length (km)');
ylabel('Output Power');
title('Output Power vs Fiber Length');
grid on;

figure;
plot(L, loss, 'r', 'LineWidth', 2);
grid on;
xlabel('Fiber Length (km)');
ylabel('Optical Power Loss (dB)');
title('Optical Power Loss vs Fiber Length');
