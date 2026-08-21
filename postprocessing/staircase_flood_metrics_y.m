%% Extract and visualise hydraulic metrics for a Y-shaped staircase
clearvars

dataDir = fullfile('data', 'staircase', 'output_y');
timestep = 80;
sampleStride = 6;
gravity = 9.806;

depthGrid = load(fullfile(dataDir, sprintf('d%09d.asc', timestep)));
velocityX = load(fullfile(dataDir, sprintf('u%09d.asc', timestep)));
velocityY = load(fullfile(dataDir, sprintf('v%09d.asc', timestep)));
velocityMagnitude = hypot(velocityX, velocityY);

figure(1)
quiver(1:300, 1:150, velocityY, velocityX);
set(gca, 'YDir', 'reverse');

%% L-shaped branch
lMetrics = zeros(300, 5);
for sourceColumn = 300:-1:95
    targetRow = 301 - sourceColumn;
    lMetrics(targetRow, 2) = depthGrid(25, sourceColumn);
    lMetrics(targetRow, 3) = velocityMagnitude(25, sourceColumn);
end

for sourceRow = 36:129
    targetRow = sourceRow + 171;
    lMetrics(targetRow, 2) = depthGrid(sourceRow, 90);
    lMetrics(targetRow, 3) = velocityMagnitude(sourceRow, 90);
end

lMetrics(:, 1) = -7.30 + (1:300)' * 0.05;
lMetrics(:, 4) = lMetrics(:, 3).^2 .* lMetrics(:, 2);
lMetrics(:, 5) = lMetrics(:, 3) ./ sqrt(gravity * lMetrics(:, 2));
lAnalysisWindow = lMetrics(147:296, :);
lSampledMetrics = lAnalysisWindow(sampleStride:sampleStride:end, :);

%% T-shaped branch
tMetrics = zeros(300, 5);
for sourceColumn = 300:-1:1
    targetRow = 301 - sourceColumn;
    localDepth = depthGrid(25, sourceColumn);
    localVelocity = velocityMagnitude(25, sourceColumn);

    tMetrics(targetRow, 1) = -7.30 + targetRow * 0.05;
    tMetrics(targetRow, 2) = localDepth;
    tMetrics(targetRow, 3) = localVelocity;
    tMetrics(targetRow, 4) = localVelocity^2 * localDepth;
    tMetrics(targetRow, 5) = localVelocity / sqrt(gravity * localDepth);
end
tMetrics([220, 219], :) = [];
tMetrics(:, 1) = -7.30 + (1:size(tMetrics, 1))' * 0.05;
tAnalysisWindow = tMetrics(147:296, :);
tSampledMetrics = tAnalysisWindow(sampleStride:sampleStride:end, :);

%% Interpolated depth surface
xCoordinates = -7.25:0.05:7.70;
yCoordinates = 0.05:0.05:7.50;
retainedColumns = 147:296;
horizontalStepCount = size(tAnalysisWindow, 1) / sampleStride;
verticalStepCount = 9;

depth = fliplr(depthGrid);
depth = depth(:, retainedColumns);
xCoordinates = xCoordinates(retainedColumns);
depthInterpolated = interpolateStaircaseSurface( ...
    depth, xCoordinates, yCoordinates, horizontalStepCount, verticalStepCount, sampleStride);

figure(2)
surf(xCoordinates, yCoordinates, depthInterpolated)

%% Interpolated velocity surface
velocity = fliplr(velocityMagnitude);
velocity = velocity(:, retainedColumns);
velocityInterpolated = interpolateStaircaseSurface( ...
    velocity, xCoordinates, yCoordinates, horizontalStepCount, verticalStepCount, sampleStride);

figure(3)
surf(xCoordinates, yCoordinates, velocityInterpolated)

% Preserve the variable names used by the accompanying analysis scripts.
a = lMetrics;
a0 = lAnalysisWindow;
b = lSampledMetrics;
c = tMetrics;
c0 = tAnalysisWindow;
d = tSampledMetrics;


function interpolated = interpolateStaircaseSurface(values, x, y, horizontalSteps, verticalSteps, stride)
    selected = values;
    for step = horizontalSteps:-1:1
        selected(16:35, step * stride - 5:step * stride - 1) = nan;
    end
    for step = verticalSteps:-1:1
        selected(35 + step * stride - 5:35 + step * stride - 1, 55:74) = nan;
    end

    interpolated = selected;
    for row = 16:35
        interpolated(row, :) = fillmissing(selected(row, :), 'linear', 'SamplePoints', x);
    end
    interpolated(36, :) = values(36, :);
    for column = 55:74
        interpolated(:, column) = fillmissing( ...
            interpolated(:, column), 'linear', 'SamplePoints', y);
    end
end
