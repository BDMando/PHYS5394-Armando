clear; close all; clc;

addpath('../DETEST');
addpath('../SIGNALS');
addpath('../NOISE');

%% Load data1
raw = load(fullfile('..', 'DETEST', 'data1.txt'));

if size(raw,2) > 1
    dataY = raw(:,end).';
else
    dataY = raw(:).';
end

%% Sampling and PSD
sampFreq = 1024;
nSamples = numel(dataY);
dataX = (0:nSamples-1) / sampFreq;

posFreq = (0:floor(nSamples/2)) * sampFreq/nSamples;
noisePSD = @(f) ...
    (f >= 100 & f <= 300) .* (f - 100) .* (300 - f) / 10000 + 1;
psdPosFreq = noisePSD(posFreq);

%% Parameters passed to the colored-noise fitness function
inParams = struct();
inParams.dataY = dataY;
inParams.dataX = dataX;
inParams.sampFreq = sampFreq;
inParams.psdPosFreq = psdPosFreq;
inParams.rmin = [8, 1, 1];
inParams.rmax = [12, 5, 5];

%% Test the fitness function at the known coefficients
fitFuncHandle = @(X) crcbqcfitfunc_psd(X, inParams);

knownCoefs = [10, 3, 3];
knownStd = (knownCoefs - inParams.rmin) ./ ...
    (inParams.rmax - inParams.rmin);
knownFitness = fitFuncHandle(knownStd);

fprintf('GLRT at [10, 3, 3]: %.8g\n', -knownFitness);

%% Maximize the GLRT with PSO
rng('default');
psoOut = crcbpso(fitFuncHandle, 3, [], 2);

[bestFitness, bestCoefs] = fitFuncHandle(psoOut.bestLocation);

fprintf('Best coefficients [a1 a2 a3]: %.6f %.6f %.6f\n', bestCoefs);
fprintf('Maximum GLRT: %.8g\n', -bestFitness);

nRuns = 10;
bestGLRT = -Inf;

for run = 1:nRuns
    rng(run);
    S = crcbpso(fitFuncHandle, 3, [], 2);
    thisGLRT = -S.bestFitness;

    if thisGLRT > bestGLRT
        bestGLRT = thisGLRT;
        [~, bestCoefs] = fitFuncHandle(S.bestLocation);
    end

    fprintf('Run %d: GLRT = %.6f\n', run, thisGLRT);
end

fprintf('Best GLRT: %.6f\n', bestGLRT);
fprintf('Best coefficients: %.6f %.6f %.6f\n', bestCoefs);

qBest = crcbgenqcsig(dataX, 1, bestCoefs);
ampHat = innerprodpsd(dataY, qBest, sampFreq, psdPosFreq) / ...
    innerprodpsd(qBest, qBest, sampFreq, psdPosFreq);

figure;
plot(dataX, dataY);
hold on;
plot(dataX, ampHat*qBest, 'LineWidth', 1.3);
xlabel('Time (s)');
ylabel('Amplitude');
legend('Data', 'Best-fit chirp');
title('Colored-noise GLRT fit');
grid on;