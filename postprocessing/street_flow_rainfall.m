%% Calculate inlet discharge from rainfall model outputs
clearvars

dataDir = fullfile('data', 'street', 'rainfall_output');
arrangement = 'line';  % Options: 'line' or 'distributed'
spacing = 64;          % Grid cells
cellSize = 0.1;
outputScale = 1000;
startIndex = 0;
endIndex = 200;
indexStep = 1;

inletRows = 10;
inletCols = 20;
numInlets = 8;
sampleOffset = 2;

switch arrangement
    case 'line'
        startRow = 295 + 3;
        startColumn = 300;
        rowIndices = startRow * ones(numInlets, 1);
        columnOffsets = (spacing - inletRows) / 2 + spacing * (-4:3)';
        columnIndices = startColumn + columnOffsets;
    case 'distributed'
        centreRow = 300 + 3;
        centreColumn = 300;
        rowIndices = centreRow + spacing * [-1; 0; 1; -1; 1; -1; 0; 1];
        columnIndices = centreColumn + spacing * [-1; -1; -1; 0; 0; 1; 1; 1];
    otherwise
        error('Unsupported inlet arrangement: %s', arrangement);
end

indexSequence = startIndex:indexStep:endIndex;
numTimesteps = numel(indexSequence);
fluxTop = cell(numInlets, numTimesteps);
fluxBottom = cell(numInlets, numTimesteps);
fluxLeft = cell(numInlets, numTimesteps);

for timeIndex = 1:numTimesteps
    modelIndex = indexSequence(timeIndex);
    depth = readModelGrid(dataDir, 'd', modelIndex, outputScale);
    velocityX = readModelGrid(dataDir, 'u', modelIndex, outputScale);
    velocityY = readModelGrid(dataDir, 'v', modelIndex, outputScale);
    boundaryFlux = depth .* hypot(velocityX, velocityY);

    for inletIndex = 1:numInlets
        row = rowIndices(inletIndex);
        column = columnIndices(inletIndex);

        fluxTop{inletIndex, timeIndex} = boundaryFlux( ...
            row - sampleOffset, column:column + inletCols - 1);
        fluxBottom{inletIndex, timeIndex} = boundaryFlux( ...
            row + inletRows + sampleOffset - 1, column:column + inletCols - 1);
        fluxLeft{inletIndex, timeIndex} = boundaryFlux( ...
            row:row + inletRows - 1, column - sampleOffset);
    end
end

t = indexSequence;
dvc = zeros(numInlets, numTimesteps);
for inletIndex = 1:numInlets
    for timeIndex = 1:numTimesteps
        horizontalFlux = sum( ...
            fluxTop{inletIndex, timeIndex} + fluxBottom{inletIndex, timeIndex});
        leftFlux = sum(fluxLeft{inletIndex, timeIndex});
        dvc(inletIndex, timeIndex) = (horizontalFlux + leftFlux) * cellSize;
    end
end

%% Plot individual and total inlet discharge
figure('Position', [2, 10, 1000, 450]);
dvc_total = sum(dvc, 1);
firstWindow = 1:41;
secondInletWindow = 42:81;
secondTotalWindow = 41:81;
integral_Qsep = zeros(1, numInlets);
integral_Qsep1 = zeros(1, numInlets);
integral_Qsep2 = zeros(1, numInlets);

for inletIndex = 1:numInlets
    integral_Qsep(inletIndex) = trapz(t, dvc(inletIndex, :));
    integral_Qsep1(inletIndex) = trapz( ...
        t(firstWindow), dvc(inletIndex, firstWindow));
    integral_Qsep2(inletIndex) = trapz( ...
        t(secondInletWindow), dvc(inletIndex, secondInletWindow));

    subplot(2, 4, inletIndex);
    plot(t, dvc(inletIndex, :), 'LineWidth', 2, 'Color', 'blue');
    xlabel('t (s)');
    ylabel('Q (mm3/s)');
    title(sprintf('Inlet %d', inletIndex));
    ylim([0, 700]);
    xlim([startIndex, endIndex]);
end

figure('Position', [2, 10, 500, 350]);
plot(t, dvc_total, 'LineWidth', 2, 'Color', 'red');
title('Total discharge');
xlabel('t (s)');
ylabel('Q (mm3/s)');
ylim([0, 5000]);
xlim([startIndex, endIndex]);

integral_Qtotal = trapz(t, dvc_total);
integral_Qtotal1 = trapz(t(firstWindow), dvc_total(firstWindow));
integral_Qtotal2 = trapz(t(secondTotalWindow), dvc_total(secondTotalWindow));
integral_Q = sum(integral_Qsep);
dvc_save = [dvc_total', dvc'];

% Preserve the variable names used by the accompanying analysis scripts.
aaa = dvc';
bbb = dvc_total';


function values = readModelGrid(dataDir, prefix, modelIndex, outputScale)
    inputFile = fullfile(dataDir, sprintf('%s%09d.asc', prefix, modelIndex));
    values = dlmread(inputFile, '\t', 6, 0);
    values = values(:, 1:end - 1);
    values = values(:, end:-1:1) * outputScale;
end
