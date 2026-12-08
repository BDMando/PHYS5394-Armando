addpath ('../CODES/MatlabCodes')
D = 30;
P = struct();
P.rmin = -100 * ones(1,D);
P.rmax =  100 * ones(1,D);

fitnessHandle = @(X) spherefit(X, P);
S = crcbpso(fitnessHandle, D);

xMinimum = s2rv(S.bestLocation, P);

fprintf('Best fitness found: %.8g\n', S.bestFitness);
fprintf('Known minimum: 0\n');
fprintf('Distance of minimizer from zero: %.8g\n', norm(xMinimum));

%% Compare iteration counts
stepCounts = [50, 200, 500];
fitnessBySteps = zeros(size(stepCounts));

for k = 1:numel(stepCounts)
    opts = struct('maxSteps', stepCounts(k));
    S = crcbpso(fitnessHandle, D, opts);
    fitnessBySteps(k) = S.bestFitness;

    fprintf('maxSteps = %d, best fitness = %.8g\n', ...
        stepCounts(k), S.bestFitness);
end

% Best of 10 independent runs
opts = struct('maxSteps', 500);
M = 10;
bestOfM = inf;

for m = 1:M
    S = crcbpso(fitnessHandle, D, opts);
    bestOfM = min(bestOfM, S.bestFitness);
end

fprintf('Best fitness across %d runs: %.8g\n', M, bestOfM);