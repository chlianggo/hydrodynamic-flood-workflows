%% Construct bathymetry for a T-shaped staircase
clearvars

nRows = 20;
nCols = 120;
nSteps = 20;
cellsPerStep = nCols / nSteps;
baseElevation = 0.21;
stepHeight = 0.21;

bathy1 = zeros(nRows, nCols);
for column = 1:nCols
    stepIndex = floor((column - 0.1) / cellsPerStep);
    bathy1(:, column) = baseElevation + stepHeight * stepIndex;
end
