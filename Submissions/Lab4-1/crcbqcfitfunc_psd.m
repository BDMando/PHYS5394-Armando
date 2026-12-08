function [fitVal, varargout] = crcbqcfitfunc_psd(xVec, params)
% Negative PSD-weighted GLRT for a quadratic chirp.
% PSO minimizes fitness, so return minus the GLRT.

[nVecs, ~] = size(xVec);
validPts = crcbchkstdsrchrng(xVec);

fitVal = inf(nVecs, 1);
coefs = nan(nVecs, 3);
coefs(validPts,:) = s2rv(xVec(validPts,:), params);

dataY = params.dataY(:).';
dataX = params.dataX(:).';

for k = 1:nVecs
    if validPts(k)
        a = coefs(k,:);

        phase = a(1)*dataX + a(2)*dataX.^2 + a(3)*dataX.^3;
        q = sin(2*pi*phase);

        numerator = innerprodpsd( ...
            dataY, q, params.sampFreq, params.psdPosFreq);
        denominator = innerprodpsd( ...
            q, q, params.sampFreq, params.psdPosFreq);

        fitVal(k) = -abs(numerator)^2 / real(denominator);
    end
end

if nargout > 1
    varargout{1} = coefs;
end
end