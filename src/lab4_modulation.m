% Adapted from original Lab 4. Personal roll number replaced with demo digits.
clc; clear; close all;
digits = '1234567';
bits = [];
for i = 1:length(digits)
    digit = str2double(digits(i));
    bcd = dec2bin(digit,4) - '0';
    bits = [bits bcd];
end
disp('BCD bit sequence:'); disp(bits);
Tb = 1e-3;
Fs = 100000;
A = 1;
fc = 5000;
f0 = 3000;
f1 = 7000;
N = length(bits);
t = 0:1/Fs:N*Tb-1/Fs;
message = zeros(1,length(t));
ask = zeros(1,length(t));
bpsk = zeros(1,length(t));
fsk = zeros(1,length(t));
for i = 1:N
    start_index = round((i-1)*Tb*Fs) + 1;
    end_index = round(i*Tb*Fs);
    tt = t(start_index:end_index);
    message(start_index:end_index) = bits(i);
    if bits(i) == 1
        ask(start_index:end_index) = A*cos(2*pi*fc*tt);
        phase = 0;
        frequency = f1;
    else
        ask(start_index:end_index) = 0;
        phase = pi;
        frequency = f0;
    end
    bpsk(start_index:end_index) = A*cos(2*pi*fc*tt + phase);
    fsk(start_index:end_index) = A*cos(2*pi*frequency*tt);
end
figure;
subplot(4,1,1); stairs(t,message,'LineWidth',1.5);
grid on; ylim([-0.2 1.2]); xlim([0 N*Tb]);
xlabel('Time (s)'); ylabel('Bit'); title('BCD bit sequence');
subplot(4,1,2); plot(t,ask); grid on; xlim([0 N*Tb]);
xlabel('Time (s)'); ylabel('Amplitude'); title('ASK');
subplot(4,1,3); plot(t,bpsk); grid on; xlim([0 N*Tb]);
xlabel('Time (s)'); ylabel('Amplitude'); title('BPSK');
subplot(4,1,4); plot(t,fsk); grid on; xlim([0 N*Tb]);
xlabel('Time (s)'); ylabel('Amplitude'); title('FSK');
sgtitle('Digital modulation of a synthetic BCD sequence');
