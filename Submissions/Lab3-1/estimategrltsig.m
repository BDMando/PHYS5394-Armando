addpath('../DETEST');
addpath('../SIGNALS');
addpath('../NOISE');

sampFreq = 1024;
paramVec = [10, 3, 3];
dataFolder = fullfile('..', 'DETEST');

% Load the data
dataCell = cell(1,3);
for j = 1:3
    raw = load(fullfile(dataFolder, sprintf('data%d.txt', j)));

    if size(raw,2) > 1
        dataCell{j} = raw(:,end).';
    else
        dataCell{j} = raw(:).';
    end
end

nSamples = numel(dataCell{1});
timeVec = (0:nSamples-1) / sampFreq;
posFreq = (0:floor(nSamples/2)) * (sampFreq/nSamples);

% Use the PSD 
noisePSD = @(f) ...
    (f >= 100 & f <= 300) .* (f - 100) .* (300 - f) / 10000 + 1;
psdPosFreq = noisePSD(posFreq);

% GLRT values 
observedGLRT = zeros(1,3);
for j = 1:3
    observedGLRT(j) = glrtqcsig( ...
        dataCell{j}, timeVec, psdPosFreq, paramVec);
end

disp('Observed GLRT values:');
disp(observedGLRT);

% noise filter 
filterOrder = 100;
b = fir2(filterOrder, posFreq/(sampFreq/2), sqrt(psdPosFreq));

Mmax = 50000;
checkpoints = [1000, 5000, 10000, 25000, 50000];
nullGLRT = zeros(Mmax,1);

sigVec = crcbgenqcsig(timeVec, 1, paramVec);
[templateVec, ~] = normsig4psd(sigVec, sampFreq, psdPosFreq, 1);

for m = 1:Mmax
    whiteNoise = randn(1, nSamples);
    noiseVec = sqrt(sampFreq) * fftfilt(b, whiteNoise);

    llr = innerprodpsd(noiseVec, templateVec, ...
        sampFreq, psdPosFreq);
    nullGLRT(m) = llr^2;

    if any(m == checkpoints)
        significance = (1 + sum(nullGLRT(1:m) >= observedGLRT, 1)) ...
            / (m + 1);

        fprintf('\nM = %d\n', m);
        for j = 1:3
            fprintf('data%d: GLRT = %.6g, significance = %.6g\n', ...
                j, observedGLRT(j), significance(j));
        end
    end
end