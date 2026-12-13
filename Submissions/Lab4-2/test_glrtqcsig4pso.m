% Locate the course helper folders
scriptDir = fileparts(mfilename('fullpath'));
addpath('C:\Users\Armando\Documents\GitHub\PHYS5394-Armando\Submissions\CODES\MatlabCodes');
addpath('C:\Users\Armando\Documents\GitHub\PHYS5394-Armando\Submissions\NOISE');
addpath('C:\Users\Armando\Documents\GitHub\PHYS5394-Armando\Submissions\SIGNALS');
addpath('C:\Users\Armando\Documents\GitHub\PHYS5394-Armando\Submissions\DETEST')

% Data
nSamples = 512;
sampFreq = 512;
dataX = (0:nSamples-1) / sampFreq;
posFreq = (0:floor(nSamples/2)) * (sampFreq/nSamples);

noisePSD = @(f) (f >= 50 & f <= 100) .* ...
    (f - 50) .* (100 - f) / 625 + 1;
psdPosFreq = noisePSD(posFreq);

trueCoefs = [10, 3, 3];
targetSNR = 5;
rawTrueSig = crcbgenqcsig(dataX, 1, trueCoefs);
trueSigNorm = sqrt(real(innerprodpsd( ...
    rawTrueSig, rawTrueSig, sampFreq, psdPosFreq)));
trueSig = targetSNR * rawTrueSig / trueSigNorm;

rng(2026, 'twister');
noiseVec = statgaussnoisegen(nSamples, ...
    [posFreq(:), psdPosFreq(:)], 100, sampFreq);
noiseVec = noiseVec(:).';
dataY = noiseVec + trueSig;

% PSO inputs
I = struct();
I.dataY = dataY;
I.dataX = dataX;
I.dataXSq = dataX.^2;
I.dataXCb = dataX.^3;
I.sampFreq = sampFreq;
I.psdPosFreq = psdPosFreq;
I.rmin = [1, 1, 1];
I.rmax = [180, 10, 10];
% Run 8 independent PSO searches, each with 1000 iterations
psoParams = struct('maxSteps', 1000);
nRuns = 8;
%SDM: Bad variable name 'O'. Use more descriptive names.
O = crcbqcpso(I, psoParams, nRuns);

fprintf('Best run: %d of %d\n', O.bestRun, nRuns);
fprintf('Best coefficients [a1 a2 a3]: %.6f %.6f %.6f\n', ...
    O.bestQcCoefs);
fprintf('Maximum GLRT: %.8g\n', -O.bestFitness);

for k = 1:nRuns
    fprintf('Run %d: GLRT = %.8g, coefficients = [%.4f %.4f %.4f]\n', ...
        k, -O.allRunsOutput(k).fitVal, O.allRunsOutput(k).qcCoefs);
end

% Plot the data, true signal, and best fitted signal
figure;
plot(dataX, dataY, 'Color', [0.55 0.55 0.55]);
hold on;
plot(dataX, trueSig, 'b', 'LineWidth', 1.4);
plot(dataX, O.bestSig, 'r--', 'LineWidth', 1.4);
xlabel('Time (s)');
ylabel('Amplitude');
legend('Data: signal + colored noise', 'True signal', ...
    'Best PSO estimated signal', 'Location', 'best');
title(sprintf('Quadratic-chirp GLRT with PSO (best GLRT = %.4g)', ...
    -O.bestFitness));
grid on;