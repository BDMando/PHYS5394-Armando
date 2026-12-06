nSmpls = 100;
nRlz = 10000;
muValues = [0.01 0.1];

statNames = {'Sample mean', 'Sample median', 'Center of range'};

for imu = 1:numel(muValues)

    mu = muValues(imu);

    % H0: noise only; H1: DC signal plus noise.
    % Each noise sample is Uniform(-0.5, 0.5).
    noise = rand(nRlz, nSmpls) - 0.5;
    dataH1 = noise + mu;

    % Calculate the three comparison statistics 
    statsH0 = [mean(noise, 2), ...
               median(noise, 2), ...
               (min(noise, [], 2) + max(noise, [], 2))/2];

    statsH1 = [mean(dataH1, 2), ...
               median(dataH1, 2), ...
               (min(dataH1, [], 2) + max(dataH1, [], 2))/2];

    figure;
    hold on;

    % Plot 
    for j = 1:3
        [pFA, pD] = empiricalROC(statsH0(:,j), statsH1(:,j));
        plot(pFA, pD, 'LineWidth', 1.3, ...
             'DisplayName', statNames{j});
    end

    % Calculate the exact WUN likelihood ratio for simulated samples.
    LR_H0 = uniformNoiseLR(noise, mu);
    LR_H1 = uniformNoiseLR(dataH1, mu);

    % Check the simulated LR probabilities 
    overlapTheory = (1 - mu)^nSmpls;
    overlapH0 = mean(LR_H0 == 1);
    h1OnlyH1 = mean(isinf(LR_H1));

    fprintf('mu = %.3f:\n', mu);
    fprintf('  H0 overlap: simulated %.4f, theoretical %.4f\n', ...
            overlapH0, overlapTheory);
    fprintf('  H1-only probability: simulated %.4f, theoretical %.4f\n', ...
            h1OnlyH1, 1 - overlapTheory);

    % Exact LR ROC
    pFA_LR = [0, overlapTheory];
    pD_LR  = [1 - overlapTheory, 1];
    plot(pFA_LR, pD_LR, 'w-', 'LineWidth', 2, ...
         'DisplayName', 'Exact WUN likelihood ratio');

    % Chance-performance diagonal.
    plot([0 1], [0 1], 'w--', 'DisplayName', 'Chance');

    xlabel('Probability of false alarm');
    ylabel('Probability of detection');
    title(sprintf('ROC for white uniform noise, \\mu = %.3f', mu));
    legend('Location', 'southeast');
    grid on;
    axis square;
    xlim([0 1]);
    ylim([0 1]);
end

% Local functions

function LR = uniformNoiseLR(X, mu)

    underH0 = all(X >= -0.5 & X <= 0.5, 2);
    underH1 = all(X >= mu - 0.5 & X <= mu + 0.5, 2);

    LR = nan(size(X,1), 1);
    LR( underH0 &  underH1) = 1;
    LR( underH0 & ~underH1) = 0;
    LR(~underH0 &  underH1) = Inf;

end

function [pFA, pD] = empiricalROC(valuesH0, valuesH1)

    M = numel(valuesH0);
    scores = [valuesH0(:); valuesH1(:)];
    labels = [zeros(M,1); ones(M,1)];

    [scores, order] = sort(scores, 'descend');
    labels = labels(order);

    endOfTieGroup = [diff(scores) ~= 0; true];
    falseAlarms = cumsum(labels == 0);
    detections = cumsum(labels == 1);

    pFA = [0; falseAlarms(endOfTieGroup)] / M;
    pD  = [0; detections(endOfTieGroup)] / M;
end