% Original Lab 9 numerical method. Mapping comments corrected.
clc; clear; close all;
N = 1e5;
SNR_dB = -10:5:20;
SER = zeros(size(SNR_dB));

bits_I = randi([0 1], N, 1);
bits_Q = randi([0 1], N, 1);

% Actual mapping: 00 -> (-1,-1), 01 -> (-1,+1),
%                 10 -> (+1,-1), 11 -> (+1,+1).
I = 2*bits_I - 1;
Q = 2*bits_Q - 1;
X = I + 1j*Q;

for k = 1:length(SNR_dB)
    SNR_linear = 10^(SNR_dB(k)/10);
    signal_power = mean(abs(X).^2);
    noise_power = signal_power / SNR_linear;
    noise = sqrt(noise_power/2) * (randn(N,1) + 1j*randn(N,1));
    Y = X + noise;
    I_received = real(Y);
    Q_received = imag(Y);
    I_detected = 2*(I_received >= 0) - 1;
    Q_detected = 2*(Q_received >= 0) - 1;
    X_hat = I_detected + 1j*Q_detected;
    symbol_errors = sum(X ~= X_hat);
    SER(k) = symbol_errors / N;
end

disp('SNR (dB)       SER');
for k = 1:length(SNR_dB)
    fprintf('%6d       %e\n', SNR_dB(k), SER(k));
end
figure;
semilogy(SNR_dB, SER, 'o-', 'LineWidth', 1.5);
grid on;
xlabel('SNR (dB)'); ylabel('Symbol Error Rate (SER)');
title('QPSK Symbol Error Rate over AWGN');
