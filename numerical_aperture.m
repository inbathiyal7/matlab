clc;
clear all;
close all;

n1 = 1.48; del = 0.01; a = 25e-6; lamda = 850e-9;
n2 = n1*(1-del);
critical_angle = asind(n2/n1);
NA = sqrt(n1^2-n2^2);
accep = asind(NA);
V = 2*pi*a*NA/lamda;
M = (V^2)/2;

if (V < 2.405)
    modeType = 'single-mode';
else
    modeType = 'multimode';
end

p_clad = 100/V;

disp(['n2=',num2str(n2)]);
disp(['Critical angle=', num2str(critical_angle)]);
disp(['NA=',num2str(NA)]);
disp(['Acceptance angle =',num2str(accep)]);
disp(['V-number=', num2str(V)]);
disp(['Estimated modes=', num2str(M)]);
disp(['Mode type=',modeType]);
disp(['p_clad =',num2str(p_clad),'%']);
