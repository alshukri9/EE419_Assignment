id = 32053;

w = 3;
z = 5;
y = 0;

fma = 2 + w*0.2;
sma = 1 + z*0.3;

fmf = 1 + w; %4
smf = 4 + z; %9

cwf = 50 + y; % 50


fs = 20;
dt = 1/fs; 

t = -50:dt:50-dt;
N = length(t);

m = fma*cos(2*pi*fmf*t) + sma*cos(2*pi*smf*t);

ft = fftshift(fft(m));
Y = abs(ft)/ N;

f = linspace(-fs/2, fs/2, N); 
plot(f, Y)

xlabel('frequency spectrum (kHz)');
ylabel('amplitude (V)');
grid on;


