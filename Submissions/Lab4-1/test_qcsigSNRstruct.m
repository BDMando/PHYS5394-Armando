clear; close all; clc;

addpath('../DETEST');
addpath('../SIGNALS');
addpath('../NOISE');

nSamples = 2048;
sampFreq = 1024;
dataX = (0:nSamples-1) / sampFreq;

% Quadratic-chirp parameters and noise PSD
noisePSD = @(f) ...
    (f >= 100 & f <= 300) .* (f - 100) .* (300 - f) / 10000 + 1;

dataLen = nSamples / sampFreq;
kNyq = floor(nSamples/2) + 1;
posFreq = (0:kNyq-1) / dataLen;
psdPosFreq = noisePSD(posFreq);

P = struct('a1', 10, ...
    'a2', 3, ...
    'a3', 3, ...
    'sampFreq', sampFreq, ...
    'psdPosFreq', psdPosFreq);

H = @(x) qcsigSNRstruct(dataX, x, P);

snrValues = [10, 12, 15];

figure;
for k = 1:numel(snrValues)
    targetSNR = snrValues(k);
    sigVec = H(targetSNR);

    subplot(3,1,k);
    plot(dataX, sigVec);
    xlabel('Time (s)');
    ylabel('Amplitude');
    title(sprintf('Quadratic chirp with SNR = %g', targetSNR));
    grid on;
end