% Original Lab 7 numerical method; qfunc replaced by equivalent erfc.
clear; clc; close all;

N = 10^4;
SNR_dB = -10:5:20;
SNR_linear = 10.^(SNR_dB / 10);

BER_exp = zeros(1, length(SNR_dB));
BER_th = zeros(1, length(SNR_dB));

for i = 1:length(SNR_dB)
    a = sqrt(SNR_linear(i));
    bits = randi([0 1], 1, N);
    x = zeros(1, N);
    x(bits == 1) = a;
    x(bits == 0) = -a;
    n = randn(1, N);
    y = x + n;
    x_hat = zeros(1, N);
    x_hat(y >= 0) = a;
    x_hat(y < 0) = -a;
    error_count = sum(x_hat ~= x);
    BER_exp(i) = error_count / N;
    BER_th(i) = 0.5 * erfc(sqrt(SNR_linear(i))/sqrt(2));
    if SNR_dB(i) == 0
        y_0dB = y;
        x_0dB = x;
    end
end

figure;
semilogy(SNR_dB, BER_exp, 'bo-', 'LineWidth', 1.5);
hold on;
semilogy(SNR_dB, BER_th, 'r*-', 'LineWidth', 1.5);
grid on;
xlabel('SNR (dB)'); ylabel('BER');
legend('Experimental', 'Theoretical');

figure;
scatter(y_0dB(x_0dB > 0), zeros(1, sum(x_0dB > 0)), 'b.');
hold on;
scatter(y_0dB(x_0dB < 0), zeros(1, sum(x_0dB < 0)), 'r.');
grid on;
xlabel('Amplitude'); ylabel('Quadrature');
legend('+a transmitted', '-a transmitted'); ylim([-1 1]);
