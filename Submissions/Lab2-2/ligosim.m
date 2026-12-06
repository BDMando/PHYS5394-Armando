sensitivity = load('iLIGOSensitivity.txt');

% Column 1: frequency (Hz)
% Column 2: amplitude spectral density (ASD)

fSens = sensitivity(:,1);
asdSens = sensitivity(:,2);

% parameters
Fs = 2048;                  % Nyquist frequency = 1024 Hz
nSamples = 2^18;            % 128 seconds of simulated noise
filterOrder = 1000;

% Build the target curve from 0 Hz to Nyquist
fGrid = linspace(0, Fs/2, 4097)';

fClipped = min(max(fGrid, 50), 700);

asdGrid = exp(interp1(log(fSens), log(asdSens), ...
    log(fClipped), 'linear'));

psdTwoSided = asdGrid.^2 / 2;
psdVals = [fGrid, psdTwoSided];

% Generate the simulated LIGO noise
noise = statgaussnoisegen(nSamples, psdVals, filterOrder, Fs);
noise = noise(:);

time = (0:nSamples-1)' / Fs;

% Estimate 
[psdEstimate, fEstimate] = pwelch( ...
    noise, hamming(8192), 4096, 16384, Fs);

% Convert 
targetASD = exp(interp1(log(fSens), log(asdSens), ...
    log(min(max(fEstimate, 50), 700)), 'linear'));
targetPSD = targetASD.^2;

% Plot 
figure;
valid = fEstimate > 0;

loglog(fEstimate(valid), psdEstimate(valid), ...
    'DisplayName', 'Estimated PSD');
hold on;
loglog(fEstimate(valid), targetPSD(valid), ...
    'LineWidth', 1.5, 'DisplayName', 'Target PSD');

xlabel('Frequency (Hz)');
ylabel('PSD (strain^2/Hz)');
title('Simulated initial LIGO noise: target and estimated PSD');
legend('Location', 'best');
grid on;
xlim([10 Fs/2]);

% Plot the first 5 seconds 
figure;
plot(time(1:5*Fs), noise(1:5*Fs));
xlabel('Time (s)');
ylabel('Strain');
title('First 5 seconds of simulated LIGO noise');
grid on;