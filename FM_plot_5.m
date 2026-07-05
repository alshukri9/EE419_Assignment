fs_mod = 400000;
dt_mod = 1/fs_mod;
t_mod = 0:dt_mod:0.002;

m_t = 2.6*cos(2*pi*4000*t_mod) + 2.5*cos(2*pi*9000*t_mod);
c_t = cos(2*pi*50000*t_mod);

s_dsb = m_t .* c_t;

kf = 2*pi*1000;

int_m = cumtrapz(t_mod, m_t); 
s_fm = cos(2*pi*50000*t_mod + kf*int_m);


%figure;
%subplot(2,1,1);
%plot(t_mod*1000, s_dsb, 'b');
%grid on; title('DSB-SC Modulated Signal'); xlabel('Time (ms)'); ylabel('Amplitude (V)');

%subplot(2,1,2);
plot(t_mod*1000, s_fm, 'r');
grid on; title('Frequency Modulated (FM) Signal'); xlabel('Time (ms)'); ylabel('Amplitude (V)');