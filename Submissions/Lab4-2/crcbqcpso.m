function O = crcbqcpso(I, P, N)
% Run independent PSO searches for the colored-noise QC GLRT.
% I contains the data, PSD, sample rate, and parameter limits.
% P contains CRCBPSO options. N is the number of independent runs.

if nargin < 2 || isempty(P)
    P = [];
end
if nargin < 3 || isempty(N)
    N = 1;
end
if ~isscalar(N) || N < 1 || N ~= floor(N)
    error('N must be a positive integer.');
end

required = {'dataY','dataX','sampFreq','psdPosFreq','rmin','rmax'};
for k = 1:numel(required)
    if ~isfield(I, required{k})
        error('Input I is missing the required field "%s".', required{k});
    end
end

I.dataY = I.dataY(:).';
I.dataX = I.dataX(:).';
if ~isfield(I, 'dataXSq')
    I.dataXSq = I.dataX.^2;
end
if ~isfield(I, 'dataXCb')
    I.dataXCb = I.dataX.^3;
end
I.dataXSq = I.dataXSq(:).';
I.dataXCb = I.dataXCb(:).';
I.rmin = reshape(I.rmin, 1, 3);
I.rmax = reshape(I.rmax, 1, 3);

fitness = @(X) crcbqcfitfunc_glrtqcsig4pso(X, I);
runOutput = cell(N, 1);

parfor irun = 1:N
    rng(irun, 'twister');
    psoOut = crcbpso(fitness, 3, P, 2);
    [fit, coefs, estSig] = fitness(psoOut.bestLocation);

    if isfield(psoOut, 'totalFuncEvals')
        nEvals = psoOut.totalFuncEvals;
    else
        nEvals = NaN;
    end

    runOutput{irun} = struct( ...
        'fitVal', fit, ...
        'qcCoefs', coefs, ...
        'estSig', estSig, ...
        'totalFuncEvals', nEvals);
end

allRunsOutput = [runOutput{:}];
[bestFitness, bestRun] = min([allRunsOutput.fitVal]);

O = struct();
O.allRunsOutput = allRunsOutput;
O.bestRun = bestRun;
O.bestFitness = bestFitness;
O.bestSig = allRunsOutput(bestRun).estSig;
O.bestQcCoefs = allRunsOutput(bestRun).qcCoefs;
end