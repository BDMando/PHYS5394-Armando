% Set up target PSD and generate colored noise
Fs = 1024;
fltrOrdr = 500;

freqVec = 0:0.1:Fs/2;
targetPSD = @(f) (f >= 100 & f <= 300) .* ...
    (f - 100) .* (300 - f) / 10000;
psdVec = targetPSD(freqVec);

% Generate one long realization, then compare its 1x, 2x, and 4x lengths
nSamples = 16384 * [1 2 4];
noiseLong = statgaussnoisegen( ...
    nSamples(3), [freqVec(:), psdVec(:)], fltrOrdr, Fs);

noise1 = noiseLong(1:nSamples(1));
noise2 = noiseLong(1:nSamples(2));
noise4 = noiseLong(1:nSamples(3));

% Plot target PSD and Welch estimates
welchWindow = 256;
welchOverlap = 128;
nfft = 1024;

[P1, f] = pwelch(noise1, welchWindow, welchOverlap, nfft, Fs);
[P2, ~] = pwelch(noise2, welchWindow, welchOverlap, nfft, Fs);
[P4, ~] = pwelch(noise4, welchWindow, welchOverlap, nfft, Fs);

targetOneSided = 2 * targetPSD(f);

figure;
plot(f, targetOneSided, 'w', 'LineWidth', 2, ...
    'DisplayName', 'Target one-sided PSD');
hold on;
plot(f, P1, 'DisplayName', '16,384 samples');
plot(f, P2, 'DisplayName', '32,768 samples');
plot(f, P4, 'DisplayName', '65,536 samples');
xlabel('Frequency (Hz)');
ylabel('PSD');
title('Colored-noise PSD estimates');
legend('Location', 'best');
grid on;
xlim([0 Fs/2]);

whiteNoise = randn(1, nSamples(1));
nShow = round(0.1 * Fs);
timeShow = (0:nShow-1) / Fs;

figure;

subplot(2,1,1);
plot(timeShow, whiteNoise(1:nShow) / std(whiteNoise));
xlabel('Time (s)');
ylabel('Standardized amplitude');
title('White Gaussian noise');
grid on;

subplot(2,1,2);
plot(timeShow, noise1(1:nShow) / std(noise1));
xlabel('Time (s)');
ylabel('Standardized amplitude');
title('Colored Gaussian noise');
grid on;

mu = mean(noise4);
sigma = std(noise4);
xPDF = linspace(min(noise4), max(noise4), 400);
normalPDF = exp(-0.5 * ((xPDF-mu)/sigma).^2) / ...
    (sigma * sqrt(2*pi));

figure;
histogram(noise4, 60, 'Normalization', 'pdf');
hold on;
plot(xPDF, normalPDF, 'r', 'LineWidth', 2);
xlabel('Noise amplitude');
ylabel('Probability density');
title('Colored-noise histogram and fitted normal PDF');
legend('Noise histogram', 'Normal PDF');
grid on;