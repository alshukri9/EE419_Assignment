id = 32053;

w = 3;
z = 5;
y = 0;

fma = 2 + w*0.2;
sma = 1 + z*0.3;

fmf = 1 + w; %4
smf = 4 + z; %9

cwf = 50 + y; % 50

dt = 1/1000;

t = 0:dt:2;

m = fma*cos(2*pi*fmf*t) + sma*cos(2*pi*smf*t);

plot(t, m);
title('The message');
xlabel('time (ms)');
ylabel('amplitude (V)');
grid on;


