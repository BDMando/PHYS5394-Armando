addpath('../DETEST');
addpath('../SIGNALS');
addpath('../NOISE');

snr = 10;

% parameters
nSamples = 2048;
sampFreq = 1024;
timeVec = (0:(nSamples-1))/sampFreq;

% Generate the signal
a1 = 10;
a2 = 3;
a3 = 3;
A = 1;
sigVec = crcbgenqcsig(timeVec, A, [a1, a2, a3]);

% Noise PSD
noisePSD = @(f) ...
    (f >= 100 & f <= 300) .* (f - 100) .* (300 - f) / 10000 + 1;

dataLen = nSamples / sampFreq;
kNyq = floor(nSamples/2) + 1;
posFreq = (0:(kNyq-1)) * (1/dataLen);
psdPosFreq = noisePSD(posFreq);

figure;
plot(posFreq, psdPosFreq);
axis([0, posFreq(end), 0, max(psdPosFreq)]);
xlabel('Frequency (Hz)');
ylabel('PSD ((data unit)^2/Hz)');
title('Noise PSD');

% Normalize the signal
normSigSqrd = innerprodpsd(sigVec, sigVec, sampFreq, psdPosFreq);
sigVec = snr * sigVec / sqrt(normSigSqrd);

% Estimate the SNR using noise and signal-plus-noise realizations
nH0Data = 1000;
llrH0 = zeros(1, nH0Data);

for lp = 1:nH0Data
    noiseVec = statgaussnoisegen( ...
        nSamples, [posFreq(:), psdPosFreq(:)], 100, sampFreq);
    llrH0(lp) = innerprodpsd(noiseVec, sigVec, sampFreq, psdPosFreq);
end

nH1Data = 1000;
llrH1 = zeros(1, nH1Data);

for lp = 1:nH1Data
    noiseVec = statgaussnoisegen( ...
        nSamples, [posFreq(:), psdPosFreq(:)], 100, sampFreq);
    dataVec = noiseVec + sigVec;
    llrH1(lp) = innerprodpsd(dataVec, sigVec, sampFreq, psdPosFreq);

    % Keep one realization for the requested plots
    if lp == 1
        noiseExample = noiseVec;
        dataExample = dataVec;
    end
end

estSNR = (mean(llrH1) - mean(llrH0)) / std(llrH0);
fprintf('Target SNR: %.2f; estimated SNR: %.2f\n', snr, estSNR);

figure;
histogram(llrH0);
hold on;
histogram(llrH1);
xlabel('LLR');
ylabel('Counts');
legend('H_0', 'H_1');
title(['Estimated SNR = ', num2str(estSNR)]);
grid on;

% Plot 
figure;
plot(timeVec, dataExample, 'b');
hold on;
plot(timeVec, sigVec, 'r', 'LineWidth', 1.2);
xlabel('Time (sec)');
ylabel('Amplitude');
title('Signal and one signal-plus-noise realization');
legend('Signal + noise', 'Signal');
grid on;

[Psignal, fPeriodogram] = periodogram( ...
    sigVec, [], nSamples, sampFreq);
[Pdata, ~] = periodogram( ...
    dataExample, [], nSamples, sampFreq);

figure;
plot(fPeriodogram, 10*log10(max(Psignal, realmin)));
hold on;
plot(fPeriodogram, 10*log10(max(Pdata, realmin)));
xlabel('Frequency (Hz)');
ylabel('Periodogram (dB/Hz)');
title('Periodograms of the signal and data');
legend('Signal', 'Signal + noise');
grid on;
xlim([0, sampFreq/2]);

[~, F, T, P] = spectrogram( ...
    dataExample, hamming(256), 192, 1024, sampFreq);

PdB = 10*log10(max(P, realmin));

% Set color limits 
v = sort(PdB(:));
lo = v(max(1, round(0.05*numel(v))));
hi = v(max(1, round(0.99*numel(v))));

figure;
imagesc(T, F, PdB);
axis xy;
caxis([lo hi]);
colorbar;
xlabel('Time (s)');
ylabel('Frequency (Hz)');
title('Spectrogram of signal-plus-noise data');