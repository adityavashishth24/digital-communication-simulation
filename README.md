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

The script tests 200,000 bits for each scheme at ten Eb/N0 values from -6 to 12 dB, corresponding to 100,000 QPSK symbols per setting. It records actual error counts as well as BER/SER, and displays a one-sided 95% binomial upper bound when zero errors are observed. The new comparison is a proposed evaluation implemented in code, not a completed MATLAB experiment; its results must be generated locally before claiming measured performance.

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
    └── historical_observations.md
```

## Limitations and future work

- The error-rate models assume coherent detection with perfect timing and phase synchronization, independent Gaussian noise and no fading or multipath.
- The Lab 6 QPSK passband script in the original archive contains plotting code but lacks the complete signal-generation section; it is excluded rather than represented as reproducible.
- LabVIEW binary files are not included because their functionality and hardware configuration have not been verified.
- Higher SNR regimes require more trials or alternative estimators to resolve very rare errors.
- Future extensions could compare fading channels, synchronization errors and pulse shaping.

## Academic provenance

This repository originated from Digital Communication laboratory coursework completed with AI assistance. Lab 4 was adapted to replace the student's identifying input with synthetic digits and consolidate the modulation loops. Lab 7 retains the original method with an equivalent erfc expression replacing qfunc. Lab 9 retains the original algorithm with corrected mapping comments. The normalized Eb/N0 comparison and repository documentation were prepared with AI assistance. The archived code and result plots were inspected, but the uploaded MATLAB scripts have not yet been executed during portfolio preparation. Instructor-provided materials and original figures are not redistributed; confirm publication permissions before making this repository public.
