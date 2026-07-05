id = 32053;

w = 3;
z = 5;
y = 0;

fma = 2 + w*0.2;
sma = 1 + z*0.3;

fmf = 1 + w; %4
smf = 4 + z; %9

cwf = 50 + y; % 50

RN = 18;
% sampling frequency
fs = 0.7*RN;

dt = 0:1/fs:2;
t = 0:0.001:2;

m = fma*cos(2*pi*fmf*dt) + sma*cos(2*pi*smf*dt);
m_original = fma*cos(2*pi*fmf*t) + sma*cos(2*pi*smf*t);

plot(dt, m)
hold on;
plot(t, m_original);
grid

title('Under Sampling')
xlabel("time (ms)")
ylabel("amplitude (V)")