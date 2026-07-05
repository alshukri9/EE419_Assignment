id = 32053;

w = 3;
z = 5;
y = 0;

fma = 2 + w*0.2;
sma = 1 + z*0.3;

fmf = 1 + w; %4
smf = 4 + z; %9

cwf = 50 + y; % 50


fs = 200;
dt = 1/fs; 

t = -1000:dt:1000-dt;
N = length(t);

s = 1.3*cos(108*pi*t)+1.3*cos(92*pi*t)+1.25*cos(118*pi*t)+1.25*cos(82*pi*t);

ft = fftshift(fft(s));
Y = abs(ft)/ N;

f = linspace(-fs/2, fs/2, N); 
plot(f, Y)

title('DSB-SC Frequency Spectrum');
xlabel('frequency spectrum (kHz)');
ylabel('amplitude (V)');
grid on;


