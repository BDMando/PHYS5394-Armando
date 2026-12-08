addpath('../DETEST');
addpath('../SIGNALS');
addpath('../NOISE');

nSamples = 2048;
sampFreq = 1024;
timeVec = (0:nSamples-1) / sampFreq;

% Quadratic-chirp parameters
a1 = 10;
a2 = 3;
a3 = 3;
targetSNR = 10;

% PSD 
noisePSD = @(f) ...
    (f >= 100 & f <= 300) .* (f - 100) .* (300 - f) / 10000 + 1;

dataLen = nSamples / sampFreq;
kNyq = floor(nSamples/2) + 1;
posFreq = (0:kNyq-1) / dataLen;
psdPosFreq = noisePSD(posFreq);

P = struct('a1', a1, ...
    'a2', a2, ...
    'a3', a3, ...
    'sampFreq', sampFreq, ...
    'psdPosFreq', psdPosFreq);

% Old method
oldSig = crcbgenqcsig(timeVec, 1, [a1, a2, a3]);
oldNormSqrd = innerprodpsd( ...
    oldSig, oldSig, sampFreq, psdPosFreq);
oldSig = targetSNR * oldSig / sqrt(oldNormSqrd);

% New struct-based function
newSig = qcsigSNRstruct(timeVec, targetSNR, P);

fprintf('Maximum difference between old and new signals: %.3g\n', ...
    max(abs(oldSig - newSig)));

% Signal time series
figure;
plot(timeVec, newSig);
xlabel('Time (s)');
ylabel('Signal amplitude');
title('SNR-normalized quadratic chirp');
grid on;

% Positive-frequency periodogram
[Pxx, f] = periodogram(newSig, [], nSamples, sampFreq);
positive = f > 0;

figure;
plot(f(positive), 10*log10(max(Pxx(positive), realmin)));
xlabel('Frequency (Hz)');
ylabel('Periodogram (dB/Hz)');
title('Quadratic-chirp periodogram');
grid on;