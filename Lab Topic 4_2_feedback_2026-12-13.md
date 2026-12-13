# Feedback: Lab Topic 4_2

- Lab specification — `LABS/Lab Topic 4_2.pdf`
- Submission folder — `PHYS5394-Armando`
- Review date — 2026-12-13
- Review method — Static inspection only. Student and instructor code were not executed.

## Overview

The submission implements the colored-noise objective and reconstructs the chirp using the amplitude fitted at each PSO solution. The submitted sweep and overlay show a sharp minimum near the injected first coefficient and close agreement between the true and estimated signals, respectively. The most useful next changes are to make the scripts portable and add the independent comparison with the earlier GLRT.

## Submission identification and files reviewed

`Submissions/Lab4-2` contains `crcbqcfitfunc_glrtqcsig4pso.m`, `crcbqcpso.m`, `test_glrtqcsig4pso.m`, `fitness_vs_a1.m`, and two figures. I also reviewed the relevant helpers in `Submissions/DETEST`, `Submissions/NOISE`, `Submissions/SIGNALS`, and `Submissions/CODES/MatlabCodes`, plus the earlier GLRT in `Submissions/Lab3-1/glrtqcsig.m`. No December 13 instructor edit or `SDM` marker was found in this lab's scripts.

## Instructor reference material

- `DATASCIENCE_COURSE/DETEST/GLRTcalc.m` and `DATASCIENCE_COURSE/DETEST/innerprodpsd.m` establish the PSD-weighted statistic. The handout gives the PSO interface and waveform reconstruction steps.
- `DATASCIENCE_COURSE/NOISE/statgaussnoisegen.m` shows how the filter shapes the simulated noise.

## Lab objectives and requirements

| Requirement | Status | Code evidence and feedback |
|---|---|---|
| PSD-weighted fitness, physical coordinates, and chirp waveform (PDF pp. 5–8) | Addressed in code | `Submissions/Lab4-2/crcbqcfitfunc_glrtqcsig4pso.m:15–45` returns the negative squared response divided by the template's PSD norm squared, along with the coefficients and fitted waveform. |
| Independent comparison with the earlier GLRT (PDF p. 8) | Not found in reviewed files | The sweep exercises the objective. Add a separate same-input comparison with `Submissions/Lab3-1/glrtqcsig.m`. |
| SNR-10 colored-noise fitness sweep (PDF p. 9) | Partially addressed | `Submissions/Lab4-2/fitness_vs_a1.m` builds standardized coordinates and plots the requested slice. Its inputs come from a separate script, which also launches the full search. |
| Seeded PSO and best-fit reconstruction (PDF pp. 3, 10–17) | Addressed in code | `Submissions/Lab4-2/crcbqcpso.m:36–65` seeds each parallel run, records the per-run waveform and diagnostics, and selects the lowest fitness. |
| Prescribed data, eight 1,000-iteration runs, and waveform overlay (PDF pp. 19–22) | Addressed in code | `Submissions/Lab4-2/test_glrtqcsig4pso.m:9–67` sets the required values and plots the three traces. The current path setup is machine-specific. |

## Code correctness and suggested improvements

- `Submissions/Lab4-2/test_glrtqcsig4pso.m:2–6` computes `scriptDir` and then uses absolute Windows paths. This can leave the required helpers unavailable in another checkout. Derive the `addpath` arguments from `scriptDir` and ensure MATLAB resolves `crcbqcpso` to the Lab4-2 implementation. There is a separate function of the same name in the course-code folder.
- `Submissions/Lab4-2/fitness_vs_a1.m:1–10` assumes `I` and `trueCoefs` already exist. Put the shared data setup in a callable helper or document the required script order. A shared setup would allow the scan to run without performing eight searches first.
- `Submissions/Lab4-2/crcbqcfitfunc_glrtqcsig4pso.m:19,37` allocates and fills the waveform array on every optimizer evaluation, even when only fitness is requested. As an efficiency improvement, construct it only when the caller requests the third output.

## Documentation feedback

### What works well

The driver labels the noise, injected signal, and best estimate. The fitness function describes the standardized candidate rows and the optional outputs.

### Suggested improvements

Add a short run guide naming the full driver and sweep entry points, the helper paths, and the sweep's input dependency. Document that `S` contains amplitude-fitted signals and that `-fitVal` is the positive statistic used for comparison with the earlier GLRT.

## Recommended next steps

1. Make the paths relative to the submission and document the entry points.
2. Add a same-input GLRT check at the injected coefficients and at another trial point. Compare `-fitVal` with the earlier GLRT to a numerical tolerance.
3. Make the sweep independently callable and label the injected value on its plot.

## Review limitations

Figures were inspected as submitted artifacts. No student or instructor code was executed, and runtime and numerical results were not verified.
