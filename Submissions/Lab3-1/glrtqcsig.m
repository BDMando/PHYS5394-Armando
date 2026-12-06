function glrtVal = glrtqcsig(dataVec, timeVec, psdPosFreq, paramVec)
% GLRT for a quadratic chirp with unknown amplitude.
% paramVec = [a1, a2, a3]

sampFreq = 1 / (timeVec(2) - timeVec(1));

sigVec = crcbgenqcsig(timeVec, 1, paramVec);
[templateVec, ~] = normsig4psd(sigVec, sampFreq, psdPosFreq, 1);

llr = innerprodpsd(dataVec, templateVec, sampFreq, psdPosFreq);
glrtVal = llr^2;
end