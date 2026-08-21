%% Extract hydraulic metrics along a T-shaped staircase
clearvars

dataDir = fullfile('data', 'staircase', 'output_t');
timestep = 80;
sampleStride = 6;
gravity = 9.806;

depth = load(fullfile(dataDir, sprintf('d%09d.asc', timestep)));
velocity = load(fullfile(dataDir, sprintf('v%09d.asc', timestep)));

metrics = zeros(300, 6);
for sourceColumn = 300:-1:1
    targetRow = 301 - sourceColumn;
    localDepth = depth(25, sourceColumn);
    localVelocity = -velocity(25, sourceColumn);

    metrics(targetRow, 1) = -7.30 + targetRow * 0.05;
    metrics(targetRow, 2) = localDepth;
    metrics(targetRow, 3) = localVelocity;
    metrics(targetRow, 4) = localVelocity^2 * localDepth;
    metrics(targetRow, 5) = localVelocity / sqrt(gravity * localDepth);
    metrics(targetRow, 6) = localVelocity * localDepth;
end

analysisWindow = metrics(147:296, :);
sampledMetrics = analysisWindow(sampleStride:sampleStride:end, 1:4);

% Preserve the variable names used by the accompanying analysis scripts.
a = metrics;
a0 = analysisWindow;
b = sampledMetrics;
