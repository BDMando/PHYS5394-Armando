# Feedback: Lab Topic 2_1

- Lab specification: `LABS/Lab Topic 2_1.pdf`
- Submission folder: `PHYS5394-Armando`
- Review date: 2026-12-03
- Review method: Static inspection only; student and instructor code were not executed.

## Overview

The submission includes `pseudorng.m` for the random-number experiment and a two-page handwritten scan with work on the expectation/variance identities, Gaussian sums, and covariance under independence. The code directly covers the requested sample counts and seed comparison. The main limitations are that the written scan is somewhat difficult to read in places and no online source for the pseudorandom-number reading task is identified.

## Submission identification and files reviewed

Reviewed `Submissions/Lab2_1/pseudorng.m` and `Submissions/Lab2_1/Scan_20261027_091218.pdf`. The code uses `rand`, `randn`, histograms, and repeated `rng` seeds. The scan is handwritten and headed “Lab 2-1”; its two pages contain the mathematical derivations. The PDF has no searchable text layer and was reviewed as rendered page images.

## Instructor reference material

None needed. The lab specifies mathematical tasks and standard MATLAB random-number functions, not a course-code template.

## Lab objectives and requirements

| Requirement | Status | Code evidence and feedback |
|---|---|---|
| Derive expectation linearity, the constant-shift and scaling rules, variance scaling, and the variance of a sum (PDF sections “Simple identities Pt. 1”) | Not applicable (written derivation submitted) | `Submissions/Lab2_1/Scan_20261027_091218.pdf`, page 1, works through these identities and expands the variance of a sum. The steps are visible, although some handwritten notation is hard to distinguish; a cleaner scan or typed equations would help readers check the argument. |
| Generate 10,000 values each from `rand` and `randn`, plot histograms, then reset `rng` before two 5,000-value `randn` sets and compare them (PDF section “Pseudo-random numbers”) | Addressed in code | `Submissions/Lab2_1/pseudorng.m` creates the two 10,000-value samples, plots both histograms, resets the seed before both 5,000-value draws, and compares the sets with `isequal`. Add a reference to the requested online PRNG reading. |
| Show that the sum of two independent Gaussian variables is Gaussian using convolution (PDF section “Sum of Gaussian random variables”) | Not applicable (written derivation submitted) | `Submissions/Lab2_1/Scan_20261027_091218.pdf`, page 1, sets up a convolution and uses Gaussian/Fourier-transform expressions to reach a Gaussian sum. Some intermediate handwritten algebra is difficult to read, so a clearer copy would make the argument easier to follow. |
| Prove independent random variables have zero covariance using the joint PDF (PDF section “Simple identities Pt. 1,” covariance) | Not applicable (written derivation submitted) | `Submissions/Lab2_1/Scan_20261027_091218.pdf`, page 2, factors the joint density into marginal densities and separates the centered expectations, concluding zero covariance. The core factorization is visible in the scan. |

## Code correctness and suggested improvements

No obvious syntax or semantic errors were identified in `pseudorng.m` through static inspection. This does not establish runtime or numerical correctness. The written derivations were inspected visually and not independently reproduced.

## Documentation feedback

### What works well

The MATLAB script labels the two distributions, gives the histograms axis labels, and prints a direct comparison of the repeated sequences. The scan separates the main derivations with headings.

### Suggested improvements

Add a short citation for the PRNG background reading. Improve the scan contrast or typeset the derivations, especially the Gaussian convolution steps, to make the notation easier to inspect.

## Recommended next steps

1. Add the online PRNG reference requested in the handout.
2. Provide a higher-contrast scan or typed version of the written derivations.

## Review limitations

Student and instructor code were not executed. The handwritten two-page PDF was visually inspected because it has no searchable text; parts of the notation are difficult to read. Runtime behavior and numerical outputs were not verified.