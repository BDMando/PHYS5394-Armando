# Feedback: Lab Topic 2_2

- Lab specification: `LABS/Lab Topic 2_2.pdf`
- Submission folder: `PHYS5394-Armando`
- Review date: 2026-12-07 (updated after new submission)
- Review method: Static inspection only; student and instructor code were not executed.

## Overview

Update note: When this feedback file was first created (2026-12-03), no corresponding Lab Topic 2_2 code was found in the repository. A later commit (2026-12-06, message “Update”) added a `Submissions/Lab2-2/` folder containing Lab Topic 2_2 scripts and data, so this feedback has been updated accordingly.

The Lab Topic 2_2 work is now present and reviewable. Three scripts appear to address the three main tasks:

- `Submissions/Lab2-2/colornoise.m` (colored Gaussian noise generation + PSD/time-series/PDF checks)
- `Submissions/Lab2-2/whiten_lab22.m` (PSD estimation from the provided data + whitening + spectrogram comparisons)
- `Submissions/Lab2-2/ligosim.m` (initial-LIGO noise simulation from the sensitivity curve + PSD comparison)

## Submission identification and files reviewed

The folder was searched recursively, including `Submissions/` and its nested project directories. The Lab Topic 2_2 work appears under:

- `Submissions/Lab2-2/colornoise.m`
- `Submissions/Lab2-2/whiten_lab22.m`
- `Submissions/Lab2-2/ligosim.m`

The following supporting/reference files were also present in the same folder:

- `Submissions/Lab2-2/testData.txt`
- `Submissions/Lab2-2/iLIGOSensitivity.txt`
- `Submissions/Lab2-2/colGaussNoiseDemo.m`
- `Submissions/Lab2-2/statgaussnoisegen.m`

## Instructor reference material

The lab's referenced examples are `DATASCIENCE_COURSE/NOISE/colGaussNoiseDemo.m` and `DATASCIENCE_COURSE/NOISE/statgaussnoisegen.m`.

In this updated submission, both `Submissions/Lab2-2/colGaussNoiseDemo.m` and `Submissions/Lab2-2/statgaussnoisegen.m` are present and appear to be direct copies of the course reference implementations. That’s totally fine as a starting point/reference, but your original work for the three required tasks seems to be in `colornoise.m`, `whiten_lab22.m`, and `ligosim.m`.

## Lab objectives and requirements

| Requirement | Status | Code evidence and feedback |
|---|---|---|
| Generate colored Gaussian noise, estimate/compare PSDs at different record lengths, inspect the time series, and check the histogram (PDF section “Colored Gaussian Noise”) | Located | `Submissions/Lab2-2/colornoise.m` defines a target PSD, generates colored noise via `statgaussnoisegen`, compares Welch PSD estimates for multiple record lengths, plots standardized time-series snippets, and plots a histogram with a fitted normal PDF overlay. |
| Estimate noise PSD from signal-free `testData.txt`, whiten the data, and compare time series and spectrograms (PDF section “Tasks”) | Located | `Submissions/Lab2-2/whiten_lab22.m` loads `testData.txt`, estimates the noise PSD from the segment with `t < 5`, designs an FIR whitening filter (via `fir2`) using a smoothed PSD estimate, and compares (i) time series, (ii) PSD before/after whitening, and (iii) spectrograms before/after whitening. |
| Simulate initial-LIGO noise from the sensitivity curve and compare its estimated PSD with the target (PDF section “Simulating LIGO noise”) | Located | `Submissions/Lab2-2/ligosim.m` loads `iLIGOSensitivity.txt`, interpolates the ASD on a grid, converts to a target two-sided PSD, generates noise using `statgaussnoisegen`, and compares the estimated PSD (via `pwelch`) against the target curve. |

## Code correctness and suggested improvements

The overall structure looks aligned with the lab requirements, and the scripts are clear enough to follow via static inspection. A few suggestions to strengthen the submission and make it easier to assess:

1. Add a brief header (or a short `README.md` in `Submissions/Lab2-2/`) stating which script corresponds to each PDF section and what plots to expect.
2. In `whiten_lab22.m`, consider trimming the filtered output to remove the FIR delay rather than padding with `NaN` (padding can complicate downstream plotting/spectrograms if not handled carefully).
3. Consider setting `rng('default')` (or similar) at the top of scripts that generate random noise so results are reproducible during review.
4. If you have generated figures/results for each part, exporting a small PDF report or saving key plots to files (with consistent names) would make the deliverable more “complete” and faster to review.

## Documentation feedback

No Lab 2_2 README/report was located alongside the code. A short README identifying the entry point for each part, required data files, and generated plots would make the submission easier to navigate.

## Recommended next steps

1. Add a short `Submissions/Lab2-2/README.md` mapping each lab requirement to the script you want graded.
2. (Optional but helpful) Save/export a few representative figures for each part.
3. If you used course reference code files, add a one-line note in the README indicating that they are copied reference utilities.

## Review limitations

The review was limited to files found recursively in `PHYS5394-Armando`. Student and instructor code were not executed.
