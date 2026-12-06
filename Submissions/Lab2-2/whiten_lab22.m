

% data
data = load('testData.txt');
t = data(:,1);
x = data(:,2);

dt = median(diff(t));
Fs = round(1/dt);

fprintf('Sampling frequency: %d Hz\n', Fs);
fprintf('Data duration: %.2f s\n', t(end));

noise = detrend(x(t < 5));

win = hamming(1024);
noverlap = 512;
nfft = 2048;

[Pnoise, f] = pwelch(noise, win, noverlap, nfft, Fs);

figure;
semilogy(f, Pnoise);
xlabel('Frequency (Hz)');
ylabel('PSD');
title('Noise PSD estimated from data before 5 seconds');
grid on;

% whitening filter
Psmoothed = 10.^smoothdata(log10(Pnoise), 'movmean', 9);

filterOrder = 512;
fDesign = linspace(0, Fs/2, 513);
PDesign = interp1(f, Psmoothed, fDesign, 'linear');

% Limit the filter 
Pfloor = max(PDesign) * 1e-3;
PDesign = max(PDesign, Pfloor);

gain = 1 ./ sqrt(PDesign);
gain = gain / median(gain);

b = fir2(filterOrder, fDesign/(Fs/2), gain);

% Whiten the data and compensate for the filter delay
y = filter(b, 1, x);
delay = filterOrder/2;

% Shift the filtered signal 
xwhite = [y(delay+1:end); NaN(delay,1)];

% Plot 
figure;

subplot(2,1,1);
plot(t, x);
xlabel('Time (s)');
ylabel('Data');
title('Original data');
grid on;
xlim([0 t(end)]);

subplot(2,1,2);
plot(t, xwhite);
xlabel('Time (s)');
ylabel('Whitened data');
title('Whitened data');
grid on;
xlim([0 t(end)]);

% Compare 
noiseWhite = xwhite(t < 5);
[Pwhite, fwhite] = pwelch(noiseWhite, win, noverlap, nfft, Fs);

figure;
semilogy(f, Pnoise, 'DisplayName', 'Before whitening');
hold on;
semilogy(fwhite, Pwhite, 'DisplayName', 'After whitening');
xlabel('Frequency (Hz)');
ylabel('PSD');
title('Noise PSD before and after whitening');
legend;
grid on;

% Compare spectrograms
xwhiteForSpec = xwhite(1:end-delay);

[~, F1, T1, P1] = spectrogram(x, hamming(512), 384, 1024, Fs);
[~, F2, T2, P2] = spectrogram( ...
    xwhiteForSpec, hamming(512), 384, 1024, Fs);

P1dB = 10*log10(P1);
P2dB = 10*log10(P2);

figure;

subplot(2,1,1);
imagesc(T1, F1, P1dB);
axis xy;
ylim([0 100]);
caxis([-50 -20]);
colorbar;
title('Original data spectrogram');
ylabel('Frequency (Hz)');

subplot(2,1,2);
imagesc(T2, F2, P2dB);
axis xy;
ylim([0 100]);
caxis([-50 -20]);
colorbar;
title('Whitened data spectrogram');
xlabel('Time (s)');
ylabel('Frequency (Hz)');