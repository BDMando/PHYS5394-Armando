# Feedback for Lab Topic 3_1

- Lab specification `LABS/Lab Topic 3_1.pdf`
- Submission folder `PHYS5394-Armando`
- Original review date 2026-12-07
- Updated 2026-12-09
- Review method was static inspection.

## Overview

You provided code for the ROC and all four task sets. The requested uniform-noise likelihood-ratio derivation PDF and written comparison with the Gaussian case were not located.

## Submission identification and files reviewed

The five files in `Submissions/Lab3-1/` match the assignment by their calculations and inputs. The ROC entry point is `roc_wun.m`. The SNR entry points are `snr1.m` and `snr2.m`. The three-record significance script is `estimategrltsig.m`, which calls `glrtqcsig.m`. The three input records in `Submissions/DETEST/` each contain 2,048 samples. The scan under `Submissions/Lab2-1/` contains the earlier probability exercises.

## Instructor reference material

`DATASCIENCE_COURSE/DETEST/roc_demo.mlx` provides the Gaussian ROC baseline. `DATASCIENCE_COURSE/DETEST/SNRcalc.m` and `DATASCIENCE_COURSE/NOISE/statgaussnoisegen.m` establish the original SNR and noise-generation workflow. `DATASCIENCE_COURSE/DETEST/GLRTcalc.m`, `DATASCIENCE_COURSE/DETEST/normsig4psd.m`, and `DATASCIENCE_COURSE/DETEST/innerprodpsd.m` provide the GLRT and PSD conventions.

## Lab objectives and requirements

| Requirement | Status | Evidence and feedback |
|---|---|---|
| Work through the Gaussian demo (PDF p. 2) | Cannot determine from static inspection | The template is present in `Submissions/DETEST/`. Whether it was run is unverified. |
| Uniform-noise LR and ROC for two DC amplitudes (PDF p. 2) | Addressed in code | `Submissions/Lab3-1/roc_wun.m:1–57,71–81` uses uniform noise on [−0.5, 0.5], evaluates the LR on both hypotheses, and overlays the theoretical LR ROC for both amplitudes. The implementation is an ordinary MATLAB script. The requested live-script format is absent. |
| Analytic LR derivation in a PDF and comparison with white Gaussian noise (PDF p. 2) | Not found in reviewed files | The support checks and overlap calculation in `Submissions/Lab3-1/roc_wun.m:35–54,71–81` provide a starting point for the written derivation and comparison. |
| Set 1. Normalize a prior signal, retain the noise model, and produce the three requested views (PDF pp. 1, 5) | Addressed in code | `Submissions/Lab3-1/snr1.m:12–66,78–122` uses a quadratic chirp, retains the reference PSD and simulation, estimates the LR SNR, and plots the time series, both periodograms, and the data spectrogram. |
| Set 2. Use the initial LIGO PSD on the DFT grid and estimate LR SNR (PDF p. 6) | Addressed in code | `Submissions/Lab3-1/snr2.m:12–39,50–90` uses log-log interpolation of the tabulated ASD, converts it to a two-sided PSD, and prints the estimated and target SNR. |
| Set 2. Interpret the agreement with the target SNR (PDF p. 6) | Not found in reviewed files | Include the estimate from your run and explain whether it is close to the target. |
| Set 3. Implement the quadratic-chirp GLRT for unknown amplitude (PDF p. 7) | Addressed in code | `Submissions/Lab3-1/glrtqcsig.m:1–12` uses a unit PSD-norm template and squares the weighted inner product. |
| Set 4. Compute three observed GLRTs and estimate noise-only tail probabilities as the trial count grows (PDF pp. 8–9) | Partially addressed | `Submissions/Lab3-1/estimategrltsig.m:5–69` uses the specified sampling rate, chirp coefficients, and PSD, and prints estimates for all three thresholds at increasing trial counts. It uses a plus-one adjustment and ends at a fixed upper limit. Stability is unverified. |
| Set 4. Inspect run time with MATLAB’s profiler (PDF p. 9) | Cannot determine from static inspection | `Submissions/Lab3-1/estimategrltsig.m:40–57` caches the filter and template. Profiling results were not located. |

## Code correctness and suggested improvements

- `Submissions/Lab3-1/estimategrltsig.m:59–67` reports `(k+1)/(M+1)`, where `k` counts null statistics at least as large as the observed value. The plus-one adjustment is a defensible Monte Carlo convention. Report `k/M` as specified in the lab or label the adjusted estimate explicitly. Use the checkpoint results to show whether each tail estimate stabilizes and extend the simulation if it has yet to do so.
- `Submissions/Lab3-1/roc_wun.m:50–57` plots the LR line and chance diagonal in white. Choose colors that are readable on a white figure background.

## Documentation feedback

The two SNR scripts make the workflow easy to follow, and the Set 2 comments identify the ASD columns. Add a short entry-point list mapping the submitted filenames to the PDF tasks. Specify that the relative paths assume MATLAB is launched from `Submissions/Lab3-1/`, and document the inputs when calling `glrtqcsig.m` directly.

## Recommended next steps

1. Add the ROC derivation PDF and explain how the uniform support changes the test from the Gaussian sample-mean detector.
2. Record the Set 2 SNR comparison and the Set 4 significance estimates across trial counts.

## Review limitations

This review covers the local files and available local Git history. Student and instructor code were not executed. Numerical outputs, profiling, and Monte Carlo stability remain unverified.
