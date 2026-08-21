%% Calculate inlet discharge from dam-break model outputs
clearvars

dataDir = fullfile('data', 'street', 'dambreak_output');
arrangement = 'distributed';  % Options: 'line' or 'distributed'
spacing = 110;                % Grid cells
cellSize = 0.1;
startIndex = 0;
endIndex = 80;
indexStep = 1;

inletRows = 10;
inletCols = 20;
numInlets = 8;
sampleOffset = 2;

switch arrangement
    case 'line'
        startRow = 295 + 3;
        startColumn = 300 + 2;
        rowIndices = startRow * ones(numInlets, 1);
        columnIndices = startColumn + spacing * (0:numInlets - 1)';
    case 'distributed'
        centreRow = 300 + 3;
        centreColumn = 500 + 2;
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
    depth = readModelGrid(dataDir, 'd', modelIndex);
    velocityX = readModelGrid(dataDir, 'u', modelIndex);
    velocityY = readModelGrid(dataDir, 'v', modelIndex);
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
splitIndex = 41;
integral_Qsep = zeros(1, numInlets);
integral_Qsep1 = zeros(1, numInlets);
integral_Qsep2 = zeros(1, numInlets);

for inletIndex = 1:numInlets
    integral_Qsep(inletIndex) = trapz(t, dvc(inletIndex, :));
    integral_Qsep1(inletIndex) = trapz( ...
        t(1:splitIndex), dvc(inletIndex, 1:splitIndex));
    integral_Qsep2(inletIndex) = trapz( ...
        t(splitIndex + 1:end), dvc(inletIndex, splitIndex + 1:end));

    subplot(2, 4, inletIndex);
    plot(t, dvc(inletIndex, :), 'LineWidth', 2, 'Color', 'blue');
    xlabel('t (s)');
    ylabel('Q (m3/s)');
    title(sprintf('Inlet %d', inletIndex));
    ylim([0, 1]);
    xlim([startIndex, endIndex]);
end

figure('Position', [2, 10, 500, 350]);
plot(t, dvc_total, 'LineWidth', 2, 'Color', 'red');
title('Total discharge');
xlabel('t (s)');
ylabel('Q (m3/s)');
ylim([0, 2]);
xlim([startIndex, endIndex]);

integral_Qtotal = trapz(t, dvc_total);
integral_Qtotal1 = trapz(t(1:splitIndex), dvc_total(1:splitIndex));
integral_Qtotal2 = trapz(t(splitIndex:end), dvc_total(splitIndex:end));
integral_Q = sum(integral_Qsep);
dvc_save = [dvc_total', dvc'];

% Preserve the variable names used by the accompanying analysis scripts.
aaa = dvc';
bbb = dvc_total';


function values = readModelGrid(dataDir, prefix, modelIndex)
    inputFile = fullfile(dataDir, sprintf('%s%09d.asc', prefix, modelIndex));
    values = dlmread(inputFile, '\t', 6, 0);
    values = values(:, 1:end - 1);
    values = values(:, end:-1:1);
end
