%% Construct bathymetry for an L-shaped staircase
clearvars

nRows = 60;
nCols = 20;
nSteps = 10;
cellsPerStep = nRows / nSteps;
topElevation = 1.35;
stepHeight = 0.15;

bathy1 = zeros(nRows, nCols);
for row = 1:nRows
    stepIndex = floor((row - 0.1) / cellsPerStep);
    bathy1(row, :) = topElevation - stepHeight * stepIndex;
end
