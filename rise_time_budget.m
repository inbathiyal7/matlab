clc;
clear;
close all;

% Fiber parameters
n1 = 1.5;
delta = 0.01;
c = 3e8;
D = 0.05;
sigma_lambda = 1;
tx = 0.5;
tr = 0.7;

% Fiber length
L = 7;

% Fiber length range
l = 0:0.1:7;

% Modal rise time (ns)
tmod = (n1 * delta * l * 1e3) / c * 1e9;

% Material dispersion rise time (ns)
tm = D * l * sigma_lambda * 1e-3;

% System rise time
ts = sqrt(tx.^2 + tm.^2 + tmod.^2 + tr.^2);

figure;
plot(l,ts,'LineWidth',2);
grid on;

xlabel('Fiber Length (km)');
ylabel('System Rise Time (ns)');
title('System Rise Time vs Fiber Length');

% Maximum rise time requirement for 70 MHz bandwidth: tr = 0.7/B
B = 70e6;
limit = (0.7/B)*1e9;   % in ns

fprintf('Maximum Rise Time Limit = %.2f ns\n',limit);

% Check acceptance
if ts(end) < limit
    disp('System is acceptable');
else
    disp('System is not acceptable');
end

fprintf('Acceptance range = %.2f to %.2f ns\n', ...
    min(ts),max(ts));
