# Feedback: Lab Topic 1_2

- Lab specification: `LABS/Lab Topic 1_2.pdf`
- Submission folder: `PHYS5394-Armando`
- Review date: 2026-12-03
- Review method: Static inspection only; student and instructor code were not executed.

## Overview

The Lab 1_2 folder contains code for sampling comparisons, FIR filtering, and spectrograms. The filtering section uses the specified MATLAB `fir1` method and the given three-tone parameters. The main gap is that the Nyquist and spectrogram scripts list seven signals, leaving out the quadratic chirp required by the assignment.

## Submission identification and files reviewed

The matching work is in `Submissions/Lab1-2/`: `nyquisttest.m`, `filtertest.m`, `spectrogramtest.m`, and `allsignalstest.m`. The related generators are in `Submissions/Lab1-1/Functions/`. The `signals` tables in the Lab 1_2 scripts identify the signal set used for the sampling and spectrogram sections.

## Instructor reference material

- `DATASCIENCE_COURSE/DSP/LowPassFilterDemo.m`: FIR design and application example.
- `DATASCIENCE_COURSE/DSP/SpecgrmQCDemo.m`: MATLAB spectrogram example.
- `DATASCIENCE_COURSE/SIGNALS/testcrcbgenqcsig.m`: reference quadratic-chirp generator and FFT conventions.

## Lab objectives and requirements

| Requirement | Status | Code evidence and feedback |
|---|---|---|
| Estimate each signal's maximum instantaneous frequency and compare all signals at Nyquist, 2x Nyquist, and 10x Nyquist (Part 1: “Application of Nyquist theorem”) | Partially addressed | `nyquisttest.m` uses the requested rate factors and plots time and Fourier representations, but its signal list has seven entries and omits the quadratic chirp. Add the quadratic-chirp generator and its maximum-frequency calculation to complete the set. |
| Use the specified 2048 samples at 1024 Hz, design three filters with `fir1`, and show input/output periodograms (Part 2: “Filtering”) | Addressed in code | `filtertest.m` uses the specified data size and sampling rate, builds the three tones, applies low-, band-, and high-pass `fir1` filters, and plots the input plus each output periodogram. It also handles the generator's norm scaling when setting the requested amplitudes. |
| Plot spectrograms for the signals at appropriate sampling rates (Part 3: “Time frequency analysis”) | Partially addressed | `spectrogramtest.m` uses MATLAB `spectrogram`, but its signal list has seven entries and omits the quadratic chirp. Add the missing signal and its spectrogram. |

## Code correctness and suggested improvements

- **Location:** `Submissions/Lab1-2/nyquisttest.m` and `Submissions/Lab1-2/spectrogramtest.m`. **Observation:** Both signal lists contain seven entries; the quadratic chirp is absent. **Likely consequence:** The requested sampling comparison and time-frequency plot are incomplete for the assigned signal set. **Suggested improvement:** Add the quadratic-chirp function, parameters, maximum instantaneous frequency, and corresponding plots. This is clear from inspection.

No other obvious syntax or semantic errors were identified in the reviewed filtering code through static inspection. This does not establish runtime or numerical correctness.

## Documentation feedback

### What works well

The scripts explain the rate factors, filter purpose, and spectrogram settings. The filtering code comments also explain how the signals are scaled to the requested amplitudes.

### Suggested improvements

The root `README.md` only identifies the course folder. Add a brief Lab 1_2 overview with the script entry points, the seven-versus-eight signal coverage correction, and the expected figures.

## Recommended next steps

1. Add the quadratic chirp to the Nyquist comparison and spectrogram signal lists.
2. Add a short README section describing how the Lab 1_2 scripts are organized.

## Review limitations

Student and instructor code were not executed. Runtime behavior, generated plots, and numerical outputs were not independently verified. The assessment is based on static inspection of the identified files.