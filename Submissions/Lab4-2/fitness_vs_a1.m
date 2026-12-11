a1Vals = I.rmin(1):1:I.rmax(1);

x1 = (a1Vals - I.rmin(1)) ./ (I.rmax(1) - I.rmin(1));
x2 = (trueCoefs(2) - I.rmin(2)) ./ (I.rmax(2) - I.rmin(2));
x3 = (trueCoefs(3) - I.rmin(3)) ./ (I.rmax(3) - I.rmin(3));

Xcheck = [x1(:), repmat(x2, numel(a1Vals), 1), ...
    repmat(x3, numel(a1Vals), 1)];

fitCheck = crcbqcfitfunc_glrtqcsig4pso(Xcheck, I);

figure;
plot(a1Vals, fitCheck);
xlabel('a_1');
ylabel('Fitness (negative GLRT)');
title('Fitness versus a_1, with a_2 = a_3 = 3');
grid on;