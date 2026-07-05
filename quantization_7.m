% Clear workspace and figures
clear; clc; close all;

% Parameters from the assignment
B = 9000;  % Bandwidth in Hz (9 kHz)
A1 = 2.6;
A2 = 2.5;
f1 = 4000; % Hz
f2 = 9000; % Hz

% Message signal m(t) using an anonymous function
m_t = @(t) A1 * cos(2 * pi * f1 * t) + A2 * cos(2 * pi * f2 * t);

% 1.1 State Nyquist sampling rate (RN = 2B)
RN = 2 * B;
fprintf('Nyquist Sampling Rate (RN): %.0f Hz\n', RN);

% Sampling parameters
fs1 = 1.2 * RN;  % Over-sampling
fs2 = 0.7 * RN;  % Under-sampling

% Time vector for continuous signal (for plotting reference)
T_max = 2 / f1; % Duration to clearly display at least two full cycles
t_continuous = linspace(0, T_max, 1000);
m_continuous = m_t(t_continuous);

% 1.2 Programmatically sample m(t)
% Case I (Over-sampling) - using 1/fs1 step size
t_sampled1 = 0:(1 / fs1):T_max;
m_sampled1 = m_t(t_sampled1);

% Case II (Under-sampling)
t_sampled2 = 0:(1 / fs2):T_max;
m_sampled2 = m_t(t_sampled2);

% 1.3 Plot sampled discrete sequences
fig1 = figure('Position', [100, 100, 1000, 700]);

% Subplot 1: Over-sampling
subplot(2, 1, 1);
plot(t_continuous * 1000, m_continuous, 'b-', 'LineWidth', 1.5); hold on;
stem(t_sampled1 * 1000, m_sampled1, 'r', 'filled');
title('Signal Sampling: Over-sampling (Case I)');
xlabel('Time (ms)');
ylabel('Amplitude (V)');
legend('Continuous m(t)', sprintf('Over-sampled (fs1=%.1f kHz)', fs1/1000));
grid on;

% Subplot 2: Under-sampling
subplot(2, 1, 2);
plot(t_continuous * 1000, m_continuous, 'b-', 'LineWidth', 1.5); hold on;
stem(t_sampled2 * 1000, m_sampled2, 'g', 'filled');
title('Signal Sampling: Under-sampling (Case II - Aliasing)');
xlabel('Time (ms)');
ylabel('Amplitude (V)');
legend('Continuous m(t)', sprintf('Under-sampled (fs2=%.1f kHz)', fs2/1000));
grid on;

% Save the sampling plot
saveas(fig1, 'sampling_plots.png');
fprintf('Sampling plots saved to sampling_plots.png\n');


% 2. Quantization and Encoding
L = 16;  % Number of quantization levels

% Determine quantization step size (mid-rise quantizer)
max_val = max(max(m_sampled1), abs(min(m_sampled1)));
min_val = -max_val;

quant_step = (max_val - min_val) / L;

% Quantize the over-sampled signal (Case I)
m_quantized = round(m_sampled1 / quant_step) * quant_step;

% Map to quantization levels (0 to L-1 for encoding)
% MATLAB uses 1-based indexing naturally, but we match Python's 0-based index requirements
quant_indices = round((m_sampled1 - min_val) / quant_step);
quant_indices(quant_indices < 0) = 0;
quant_indices(quant_indices >= L) = L - 1;

% 2.2 Calculate theoretical and empirical SQNR
n = log2(L);
theoretical_sqnr_db = 6.02 * n + 1.76;
fprintf('Theoretical SQNR: %.2f dB\n', theoretical_sqnr_db);

% Empirical SQNR
signal_power = mean(m_sampled1.^2);
quantization_error = m_sampled1 - m_quantized;
noise_power = mean(quantization_error.^2);
empirical_sqnr_db = 10 * log10(signal_power / noise_power);
fprintf('Empirical SQNR: %.2f dB\n', empirical_sqnr_db);

% 2.3 Extract first 10 quantized samples and map to 4-bit binary codewords
% Make sure we don't grab more than what's available if the vector is short
num_samples = min(10, length(quant_indices));
first_10_indices = quant_indices(1:num_samples);

fprintf('\nFirst 10 Quantized Sample Indices and 4-bit Codewords:\n');
codewords = cell(1, num_samples);
for i = 1:num_samples
    % dec2bin converts to binary string, '4' forces a 4-bit width
    binary_code = dec2bin(first_10_indices(i), 4);
    codewords{i} = binary_code;
    fprintf('Sample %d: Index=%d, Codeword=%s\n', i, first_10_indices(i), binary_code);
end

% 2.4 Plot resulting digital waveform using Polar NRZ line coding
% Flatten the codewords array into a single string of bits
all_bits = [codewords{:}];
nrz_signal = zeros(1, length(all_bits));

for i = 1:length(all_bits)
    if all_bits(i) == '1'
        nrz_signal(i) = 1;
    else
        nrz_signal(i) = -1;
    end
end

fig2 = figure('Position', [100, 100, 800, 350]);
% 'stairs' mimics Python's 'plt.step(..., where='post')'
stairs(0:(length(nrz_signal)-1), nrz_signal, 'LineWidth', 1.5);
title('Polar Non-Return-to-Zero (NRZ) Line Coding for First 10 Codewords');
xlabel('Bit Index');
ylabel('Amplitude');
ylim([-1.5, 1.5]);
grid on;

% Save the NRZ plot
saveas(fig2, 'nrz_plot.png');
fprintf('NRZ plot saved to nrz_plot.png\n');


% Save results to a text file
fileID = fopen('part3_results.txt', 'w');
fprintf(fileID, 'Nyquist Sampling Rate (RN): %.0f Hz\n', RN);
fprintf(fileID, 'Theoretical SQNR: %.2f dB\n', theoretical_sqnr_db);
fprintf(fileID, 'Empirical SQNR: %.2f dB\n', empirical_sqnr_db);
fprintf(fileID, '\nFirst 10 Quantized Sample Indices and 4-bit Codewords:\n');
for i = 1:num_samples
    binary_code = dec2bin(first_10_indices(i), 4);
    fprintf(fileID, 'Sample %d: Index=%d, Codeword=%s\n', i, first_10_indices(i), binary_code);
end
fclose(fileID);
fprintf('Results saved to part3_results.txt\n');