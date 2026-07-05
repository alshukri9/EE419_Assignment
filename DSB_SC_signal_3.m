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

t = 0:dt:1;

s = 1.3*cos(108*pi*t)+1.3*cos(92*pi*t)+1.25*cos(118*pi*t)+1.25*cos(82*pi*t);

plot(t, s)

title('DSB-SC SIGNAL');
xlabel('time (ms)');
ylabel('amplitude (V)');
grid on;


