function fitVal = spherefit(xVec, P)

validPts = crcbchkstdsrchrng(xVec);

% Convert standardized coordinates in [0,1] to physical coordinates
xReal = xVec;
xReal(validPts,:) = s2rv(xVec(validPts,:), P);

% Invalid points receive infinity because this is a minimization
fitVal = inf(size(xVec,1),1);

for k = 1:size(xVec,1)
    if validPts(k)
        fitVal(k) = sum(xReal(k,:).^2);
    end
end
end