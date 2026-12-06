addpath('../DETEST');
addpath('../SIGNALS');
addpath('../NOISE');

targetSNR = 10;

% parameters
nSamples = 2048;
sampFreq = 1024;
timeVec = (0:nSamples-1) / sampFreq;

% Generate the assigned quadratic chirp
a1 = 10;
a2 = 3;
a3 = 3;
A = 1;

sigVec = crcbgenqcsig(timeVec, A, [a1, a2, a3]);

% Load the initial LIGO ASD curve
% Column 1: frequency (Hz)
% Column 2: amplitude spectral density (ASD)
iLIGO = load(fullfile('..', 'NOISE', 'iLIGOSensitivity.txt'));

fASD = iLIGO(:,1);
ASD = iLIGO(:,2);

% Construct the positive DFT frequency vector
dataLen = nSamples / sampFreq;
kNyq = floor(nSamples/2) + 1;
posFreq = (0:kNyq-1) / dataLen;

% Interpolate
fClipped = min(max(posFreq, 50), 700);

ASDposFreq = exp(interp1(log(fASD), log(ASD), ...
                         log(fClipped), 'linear'));

psdPosFreq = ASDposFreq.^2 / 2;

% Plot 
figure;
loglog(posFreq(2:end), 2*psdPosFreq(2:end), 'LineWidth', 1.2);
xlabel('Frequency (Hz)');
ylabel('One-sided PSD');
title('Initial LIGO design PSD at the DFT frequencies');
grid on;
xlim([1, sampFreq/2]);

% Normalize
normSigSqrd = innerprodpsd( ...
    sigVec, sigVec, sampFreq, psdPosFreq);

sigVec = targetSNR * sigVec / sqrt(normSigSqrd);

rng('default');

nH0Data = 1000;
llrH0 = zeros(1, nH0Data);

for lp = 1:nH0Data
    noiseVec = statgaussnoisegen( ...
        nSamples, [posFreq(:), psdPosFreq(:)], 100, sampFreq);

    llrH0(lp) = innerprodpsd( ...
        noiseVec, sigVec, sampFreq, psdPosFreq);
end

nH1Data = 1000;
llrH1 = zeros(1, nH1Data);

for lp = 1:nH1Data
    noiseVec = statgaussnoisegen( ...
        nSamples, [posFreq(:), psdPosFreq(:)], 100, sampFreq);

    dataVec = noiseVec + sigVec;

    llrH1(lp) = innerprodpsd( ...
        dataVec, sigVec, sampFreq, psdPosFreq);

    if lp == 1
        noiseExample = noiseVec;
        dataExample = dataVec;
    end
end

estSNR = (mean(llrH1) - mean(llrH0)) / std(llrH0);

fprintf('Target SNR: %.2f\n', targetSNR);
fprintf('Estimated SNR: %.4f\n', estSNR);

% Plot 
figure;
histogram(llrH0);
hold on;
histogram(llrH1);
xlabel('LLR');
ylabel('Counts');
title(['Estimated SNR = ', num2str(estSNR)]);
legend('H_0: noise only', 'H_1: signal + noise');
grid on;

figure;
plot(timeVec, dataExample, 'b');
hold on;
plot(timeVec, sigVec, 'r', 'LineWidth', 1.2);
xlabel('Time (s)');
ylabel('Amplitude');
title('Signal and one signal-plus-noise realization');
legend('Signal + noise', 'Signal');
grid on;