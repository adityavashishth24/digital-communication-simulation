% New AI-assisted portfolio extension: normalized coherent BPSK/QPSK.
% Both schemes use unit energy per bit. No external toolbox is required.
clear; clc; close all;
root = fileparts(mfilename('fullpath'));
rng(42,'twister');
Nbits = 200000; % even; equal number of transmitted bits per scheme
Nsym = Nbits/2;
ebn0_db = (-6:2:12)';
g = 10.^(ebn0_db/10);
Berr = zeros(size(g)); Qerr = Berr; Serr = Berr;
for k = 1:numel(g)
    sigma = sqrt(1/(2*g(k)));
    b = randi([0 1],Nbits,1);
    y = 2*b-1 + sigma*randn(Nbits,1);
    Berr(k) = nnz((y>=0) ~= b);
    bi = randi([0 1],Nsym,1);
    bq = randi([0 1],Nsym,1);
    x = (2*bi-1) + 1j*(2*bq-1);
    yq = x + sigma*(randn(Nsym,1)+1j*randn(Nsym,1));
    ei = (real(yq)>=0) ~= bi;
    eq = (imag(yq)>=0) ~= bq;
    Qerr(k) = nnz(ei)+nnz(eq);
    Serr(k) = nnz(ei|eq);
end
ber_b = Berr/Nbits;
ber_q = Qerr/Nbits;
ser_q = Serr/Nsym;
ber_theory = 0.5*erfc(sqrt(g));
ser_theory = 2*ber_theory - ber_theory.^2;
% One-sided 95% binomial upper bound if zero errors are observed.
upper_bit = nan(size(g)); upper_sym = upper_bit; upper_qbit = upper_bit;
upper_bit(Berr==0) = -expm1(log(0.05)/Nbits);
upper_qbit(Qerr==0) = -expm1(log(0.05)/Nbits);
upper_sym(Serr==0) = -expm1(log(0.05)/Nsym);
T = table(ebn0_db,repmat(Nbits,numel(g),1),repmat(Nsym,numel(g),1), ...
    Berr,Qerr,Serr,ber_b,ber_q,ser_q,ber_theory,ser_theory, ...
    upper_bit,upper_qbit,upper_sym,'VariableNames', ...
    {'EbN0_dB','BitsPerScheme','QPSKSymbols','BPSKBitErrors','QPSKBitErrors', ...
    'QPSKSymbolErrors','BPSK_BER','QPSK_BER','QPSK_SER','Theory_BER', ...
    'Theory_QPSK_SER','BPSK_ZeroErrorUpper95','QPSK_BER_ZeroErrorUpper95', ...
    'QPSK_SER_ZeroErrorUpper95'});
disp(T);
outdir = fullfile(root,'results');
if ~exist(outdir,'dir'), mkdir(outdir); end
writetable(T,fullfile(outdir,'ebn0_comparison.csv'));
% Omit zero measurements from logarithmic plots; show bounds instead.
bb = ber_b; bb(bb==0)=NaN;
bq = ber_q; bq(bq==0)=NaN;
sq = ser_q; sq(sq==0)=NaN;
figure;
subplot(2,1,1);
semilogy(ebn0_db,ber_theory,'k-',ebn0_db,bb,'o',ebn0_db,bq,'s', ...
    ebn0_db,upper_bit,'v',ebn0_db,upper_qbit,'^','LineWidth',1.2);
grid on; xlabel('Eb/N0 (dB)'); ylabel('BER');
legend('Theory','BPSK','QPSK','BPSK zero-error upper bound', ...
    'QPSK zero-error upper bound','Location','best');
subplot(2,1,2);
semilogy(ebn0_db,ser_theory,'k-',ebn0_db,sq,'o',ebn0_db,upper_sym,'v', ...
    'LineWidth',1.2);
grid on; xlabel('Eb/N0 (dB)'); ylabel('QPSK SER');
legend('Theory','Simulation','Zero-error upper bound','Location','best');
saveas(gcf,fullfile(outdir,'ebn0_comparison.png'));
