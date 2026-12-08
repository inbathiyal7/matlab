clc;
clear;
close all;

% Bending radius
R = 0.5:0.5:2.5;

% Calculate percentage of modes remaining
Mode_Ratio = 100 .* exp(-0.5 ./ R);

% Display results
disp('Radius (cm)    Mode Ratio (%)');
disp([R' Mode_Ratio']);

% Plot graph
figure;
plot(R, Mode_Ratio, 'b-o', 'LineWidth', 2, 'MarkerSize', 7);
grid on;
xlabel('Radius of Curvature (cm)');
ylabel('Percentage of Modes Remaining (%)');
title('Bending Loss in Graded Index Multimode Fiber');
