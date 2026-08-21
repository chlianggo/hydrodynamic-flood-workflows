%% Extract hydraulic metrics along an L-shaped staircase
clearvars

dataDir = fullfile('data', 'staircase', 'output_l');
timestep = 80;
sampleStride = 6;

depth = load(fullfile(dataDir, sprintf('d%09d.asc', timestep)));
velocityX = load(fullfile(dataDir, sprintf('u%09d.asc', timestep)));
velocityY = load(fullfile(dataDir, sprintf('v%09d.asc', timestep)));
velocityMagnitude = hypot(velocityX, velocityY);

figure(1)
quiver(1:300, 1:150, velocityY, velocityX);
set(gca, 'YDir', 'reverse');

metrics = zeros(300, 4);
for sourceColumn = 300:-1:95
    targetRow = 301 - sourceColumn;
    metrics(targetRow, 2) = depth(25, sourceColumn);
    metrics(targetRow, 3) = velocityMagnitude(25, sourceColumn);
end

for sourceRow = 36:129
    targetRow = sourceRow + 171;
    metrics(targetRow, 2) = depth(sourceRow, 95);
    metrics(targetRow, 3) = velocityMagnitude(sourceRow, 95);
end

metrics(:, 1) = -7.30 + (1:300)' * 0.05;
metrics(:, 4) = metrics(:, 3).^2 .* metrics(:, 2);

analysisWindow = metrics(147:296, :);
sampledMetrics = analysisWindow(sampleStride:sampleStride:end, :);

% Preserve the variable names used by the accompanying analysis scripts.
a = metrics;
a0 = analysisWindow;
b = sampledMetrics;
