# Feedback: Lab Topic 2_2

- Lab specification: `LABS/Lab Topic 2_2.pdf`
- Submission folder: `PHYS5394-Armando`
- Review date: 2026-12-03
- Review method: Static inspection only; student and instructor code were not executed.

## Overview

No corresponding Lab Topic 2_2 code or report was located in the reviewed files. The recursive listing of `Submissions/` contains Lab 1_1, Lab 1_2, and Lab 2_1 materials, but no colored-noise generation, whitening of the supplied data, or initial-LIGO simulation files. This is a statement about the reviewed folder contents, not a conclusion about whether work exists elsewhere.

## Submission identification and files reviewed

The folder was searched recursively, including `Submissions/` and its nested project directories, for MATLAB/Python source, live scripts, notebooks, documentation, and reports. The located Lab 2_1 files do not correspond to the noise-generation and whitening tasks in Lab Topic 2_2. No matching Lab 2_2 source or report was identified.

## Instructor reference material

The lab's referenced examples are `DATASCIENCE_COURSE/NOISE/colGaussNoiseDemo.m` and `DATASCIENCE_COURSE/NOISE/statgaussnoisegen.m`. They were reviewed to identify the expected colored-noise workflow, but no corresponding Armando implementation was located.

## Lab objectives and requirements

| Requirement | Status | Code evidence and feedback |
|---|---|---|
| Generate colored Gaussian noise, estimate/compare PSDs at different record lengths, inspect the time series, and check the histogram (PDF section “Colored Gaussian Noise”) | Not found in reviewed files | No corresponding noise-generation or Welch PSD script was located in the recursive search. Add or identify the relevant Lab 2_2 files to make this task reviewable. |
| Estimate noise PSD from signal-free `testData.txt`, whiten the data, and compare time series and spectrograms (PDF section “Tasks”) | Not found in reviewed files | No corresponding whitening script using the supplied data was located. |
| Simulate initial-LIGO noise from the sensitivity curve and compare its estimated PSD with the target (PDF section “Simulating LIGO noise”) | Not found in reviewed files | No corresponding sensitivity-curve simulation code was located. |

## Code correctness and suggested improvements

No corresponding Lab 2_2 implementation was located, so code correctness could not be assessed. Add or identify the three task scripts and any report or supporting data in this folder for review.

## Documentation feedback

No Lab 2_2 documentation was located. A short README identifying the entry point for each part, required data files, and generated plots would make the submission easier to navigate.

## Recommended next steps

1. Add or identify code for colored-noise generation and PSD comparison.
2. Add or identify the supplied-data whitening and initial-LIGO simulation work.
3. Include a short guide to scripts and required data files.

## Review limitations

The review was limited to files found recursively in `PHYS5394-Armando`, including the listed contents of `Submissions/`. No corresponding Lab 2_2 code was located in the reviewed files. Student and instructor code were not executed.