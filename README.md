# Digital Communication Simulation over AWGN Channels

Coursework-based MATLAB experiments on digital modulation, coherent detection and error-rate evaluation, with a reproducible comparison of binary and quadrature phase-shift keying.

**Course:** Digital Communication Laboratory, IIIT Guwahati  
**Original experiments:** September–October 2026

## Objectives

- Generate ASK, BPSK and FSK waveforms from a binary-coded decimal (BCD) sequence.
- Simulate antipodal binary signalling and QPSK over additive white Gaussian noise (AWGN).
- Estimate bit error rate (BER) and symbol error rate (SER) using Monte Carlo trials.
- Compare measured error rates with analytical predictions using consistent energy-per-bit normalization.

## Original experiments

| Experiment | Method | Configuration |
| --- | --- | --- |
| Lab 4 | ASK (on-off keying), BPSK, FSK | 100 kHz sampling, 1 ms bit duration; ASK/BPSK carrier 5 kHz, FSK tones 3 and 7 kHz |
| Lab 7 | Binary BER with zero-threshold detection | 10,000 bits per SNR, seven SNR levels from -10 to 20 dB |
| Lab 9 | QPSK SER with independent I/Q sign detection | 100,000 symbols per SNR, seven SNR levels from -10 to 20 dB |

The Lab 7 simulation uses real noise of unit variance and binary amplitudes of ±sqrt(SNR). Its theoretical BER is Q(sqrt(SNR)), with SNR defined as signal power divided by real noise variance. Lab 9 uses complex Gaussian noise and defines SNR as average symbol energy divided by total complex noise power (Es/N0 in the discrete coherent signal-space model). These conventions are not identical to Eb/N0 and should not be treated as a direct normalized comparison.

## Historical results

The archived Lab 7 plot shows empirical BER tracking the theoretical curve over the visible low-to-moderate SNR region. Lab 9's archived QPSK SER plot provides the following approximate readings:

| Original Lab 9 SNR (dB) | Approximate SER |
| ---: | ---: |
| -10 | 0.60 |
| -5 | 0.49 |
| 0 | 0.29 |
| 5 | 0.074 |
| 10 | 0.0016 |

These values are estimates read from the saved graph, not exact console output. The original code also tests 15 and 20 dB, but empirical points are not visible at these levels on the saved logarithmic plots. Zero observed errors in a finite run would not establish zero true error probability. See [historical observations](results/historical_observations.md).

## Portfolio extension: a common Eb/N0 comparison

The additional script `run_ebn0_comparison.m` uses unit energy per bit, equal bit counts for the two schemes, and coherent sign detection. For gamma = Eb/N0, the analytical reference curves are:

- BPSK and Gray-labelled QPSK BER: Q(sqrt(2 gamma)) = 0.5 erfc(sqrt(gamma)).
- QPSK SER: 2p - p², where p is the theoretical BER for either independent quadrature.

The script tests 200,000 bits for each scheme at ten Eb/N0 values from -6 to 12 dB, corresponding to 100,000 QPSK symbols per setting. It records actual error counts as well as BER/SER, and displays a one-sided 95% binomial upper bound when zero errors are observed. The author subsequently executed this AI-assisted portfolio extension locally in MATLAB. The measured results are documented below.

## Verified local MATLAB results (December 2026)

The author executed the normalized comparison locally in MATLAB and uploaded the resulting numerical data and figure. The experiment used 4,000,000 total simulated bit transmissions (2,000,000 per modulation scheme), including 1,000,000 QPSK symbol transmissions, across ten Eb/N0 conditions.

| Eb/N0 (dB) | BPSK BER | QPSK BER | Theoretical BER | QPSK SER | Theoretical QPSK SER |
| ---: | ---: | ---: | ---: | ---: | ---: |
| -6 | 0.23852 | 0.23772 | 0.23923 | 0.41916 | 0.42123 |
| -4 | 0.18551 | 0.18543 | 0.18611 | 0.33706 | 0.33759 |
| -2 | 0.12955 | 0.13048 | 0.13064 | 0.24364 | 0.24422 |
| 0 | 0.078185 | 0.077475 | 0.078650 | 0.14893 | 0.15111 |
| 2 | 0.037220 | 0.037210 | 0.037506 | 0.073230 | 0.073606 |
| 4 | 0.012505 | 0.012625 | 0.012501 | 0.025080 | 0.024845 |
| 6 | 0.0023000 | 0.0025150 | 0.0023883 | 0.0050200 | 0.0047709 |
| 8 | 0.00017000 | 0.00025500 | 0.00019091 | 0.00051000 | 0.00038178 |
| 10 | 0* | 0* | 0.0000038721 | 0* | 0.0000077442 |
| 12 | 0* | 0* | 9.0060e-9 | 0* | 1.8012e-8 |

*Zero denotes zero observed errors in the finite sample, not a true zero error probability.*

![MATLAB simulation of BPSK and QPSK error rates over AWGN](results/ebn0_comparison.png)

The simulation broadly agrees with the theoretical curves and illustrates the equal theoretical bit-error performance of coherent BPSK and Gray-labelled QPSK at equal Eb/N0. Differences between measured error rates are expected from finite Monte Carlo sampling. At 10 and 12 dB, no bit errors were observed in 200,000 bits per scheme and no symbol errors were observed in 100,000 QPSK symbols per setting.

For zero observed errors in n independent Bernoulli trials, the exact one-sided 95% binomial upper confidence limit is 1 - 0.05^(1/n). The corresponding upper limits are 1.49785e-5 for each BER test and 2.99569e-5 for each QPSK SER test. The plot shows those limits rather than zero on the logarithmic axis. These are individual test confidence limits, not simultaneous bounds across all conditions.

**Artifacts:** [Complete numerical CSV](results/ebn0_comparison.csv) · [MATLAB figure](results/ebn0_comparison.png). The exported figure uses a dark theme, making the black theoretical curves less visible; the CSV provides the underlying numerical values.

## Run the experiments

Open the repository in MATLAB. In the Command Window, run the following scripts individually:

```matlab
run('src/lab4_modulation.m')
run('src/lab7_binary_ber.m')
run('src/lab9_qpsk_ser.m')
run_ebn0_comparison
```

The final script produces `results/ebn0_comparison.csv` and `results/ebn0_comparison.png`. A MATLAB release supporting tables, sgtitle and script execution is sufficient; no Communications Toolbox is required for these included files.

## Repository layout

```text
.
├── README.md
├── run_ebn0_comparison.m
├── src/
│   ├── lab4_modulation.m
│   ├── lab7_binary_ber.m
│   └── lab9_qpsk_ser.m
└── results/
    ├── historical_observations.md
    ├── ebn0_comparison.csv
    └── ebn0_comparison.png
```

## Limitations and future work

- The error-rate models assume coherent detection with perfect timing and phase synchronization, independent Gaussian noise and no fading or multipath.
- The Lab 6 QPSK passband script in the original archive contains plotting code but lacks the complete signal-generation section; it is excluded rather than represented as reproducible.
- LabVIEW binary files are not included because their functionality and hardware configuration have not been verified.
- Higher SNR regimes require more trials or alternative estimators to resolve very rare errors.
- Future extensions could compare fading channels, synchronization errors and pulse shaping.

## Academic provenance

This repository originated from Digital Communication laboratory coursework completed with AI assistance. Lab 4 was adapted to replace the student's identifying input with synthetic digits and consolidate the modulation loops. Lab 7 retains the original method with an equivalent erfc expression replacing qfunc. Lab 9 retains the original algorithm with corrected mapping comments. The normalized Eb/N0 comparison and repository documentation were prepared with AI assistance. The archived code and result plots were inspected. The author subsequently executed the normalized comparison locally in MATLAB and uploaded its CSV and figure; the new comparison's results are verified against those artifacts. The adapted original lab scripts are not separately verified by this run. Instructor-provided materials and original figures are not redistributed; confirm publication permissions before making this repository public.
