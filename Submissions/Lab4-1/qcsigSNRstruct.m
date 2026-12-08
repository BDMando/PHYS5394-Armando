function sigVec = qcsigSNRstruct(timeVec, targetSNR, P)
% Generate an SNR-normalized quadratic chirp using parameter struct P.
% Required fields: P.a1, P.a2, P.a3, P.sampFreq, P.psdPosFreq

timeVec = timeVec(:).';

rawSig = crcbgenqcsig(timeVec, 1, [P.a1, P.a2, P.a3]);

normSigSqrd = innerprodpsd( ...
    rawSig, rawSig, P.sampFreq, P.psdPosFreq);

sigVec = targetSNR * rawSig / sqrt(normSigSqrd);
end