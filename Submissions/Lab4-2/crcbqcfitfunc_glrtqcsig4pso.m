function [fitVal, varargout] = crcbqcfitfunc_glrtqcsig4pso(X, P)
% Negative PSD-weighted GLRT for a quadratic chirp.
% X contains standardized candidate coordinates, one candidate per row.
% Optional outputs are real coefficients R and fitted signals S.

if size(X, 2) ~= 3
    error('X must have three columns: standardized a1, a2, and a3.');
end

X = double(X);
nCandidates = size(X, 1);
rmin = reshape(P.rmin, 1, 3);
rmax = reshape(P.rmax, 1, 3);

valid = all(isfinite(X) & X >= 0 & X <= 1, 2);
R = nan(nCandidates, 3);
R(valid, :) = X(valid, :) .* (rmax - rmin) + rmin;
fitVal = inf(nCandidates, 1);
S = nan(nCandidates, numel(P.dataY));

y = P.dataY(:).';
x = P.dataX(:).';
x2 = P.dataXSq(:).';
x3 = P.dataXCb(:).';

for k = find(valid).'
    a = R(k, :);
    phase = a(1)*x + a(2)*x2 + a(3)*x3;
    rawTemplate = sin(2*pi*phase);

    yy = innerprodpsd(y, rawTemplate, P.sampFreq, P.psdPosFreq);
    qq = real(innerprodpsd(rawTemplate, rawTemplate, ...
        P.sampFreq, P.psdPosFreq));

    if isfinite(qq) && qq > 0
        fitVal(k) = -abs(yy)^2 / qq;
        S(k, :) = (yy / qq) * rawTemplate;
    end
end

if nargout > 1
    varargout{1} = R;
end
if nargout > 2
    varargout{2} = S;
end
end