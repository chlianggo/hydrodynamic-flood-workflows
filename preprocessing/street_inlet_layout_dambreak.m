%% Construct street-inlet layouts for dam-break simulations
clearvars

arrangement = 'distributed';  % Options: 'line' or 'distributed'
spacing = 40;                 % Grid cells
nRows = 600 + 3 * 2;
nCols = 800 + 2;
cellSize = 0.1;
noDataValue = -9999;

inletRows = 10;
inletCols = 20;
inletValue = 5;

streetOutlet = zeros(nRows, nCols);
reservoir = zeros(nRows, nCols);
reservoir(:, 1:200) = 6;

switch arrangement
    case 'line'
        centreRow = 295 + 3;
        startColumn = 300 + 2;
        rowIndices = centreRow * ones(8, 1);
        columnIndices = startColumn + spacing * (0:7)';
        arrangementLabel = 'line';
    case 'distributed'
        centreRow = 300 + 3;
        centreColumn = 500 + 2;
        rowIndices = centreRow + spacing * [-1; 0; 1; -1; 1; -1; 0; 1];
        columnIndices = centreColumn + spacing * [-1; -1; -1; 0; 0; 1; 1; 1];
        arrangementLabel = 'dis';
    otherwise
        error('Unsupported inlet arrangement: %s', arrangement);
end

inletBlock = inletValue * ones(inletRows, inletCols);
topBoundary = 4;
bottomBoundary = 3;
leftBoundary = 1;
rightBoundary = 2;

for inletIndex = 1:numel(rowIndices)
    row = rowIndices(inletIndex);
    column = columnIndices(inletIndex);

    streetOutlet(row:row + inletRows - 1, column:column + inletCols - 1) = inletBlock;
    streetOutlet(row - 1, column:column + inletCols - 1) = topBoundary;
    streetOutlet(row + inletRows, column:column + inletCols - 1) = bottomBoundary;
    streetOutlet(row:row + inletRows - 1, column - 1) = leftBoundary;
    streetOutlet(row:row + inletRows - 1, column + inletCols) = rightBoundary;
end

streetOutlet = streetOutlet(:, end:-1:1);
reservoir = reservoir(:, end:-1:1);

outputDir = fullfile('outputs', 'dambreak_layout');
if ~isfolder(outputDir)
    mkdir(outputDir);
end

layoutName = sprintf('streetoutlet_db_%s%d.asc', arrangementLabel, spacing);
writeAsciiGrid(fullfile(outputDir, layoutName), streetOutlet, cellSize, noDataValue);
writeAsciiGrid(fullfile(outputDir, 'reservoir_sc.asc'), reservoir, cellSize, noDataValue);


function writeAsciiGrid(outputFile, values, cellSize, noDataValue)
    fileID = fopen(outputFile, 'w');
    if fileID == -1
        error('Could not open output file: %s', outputFile);
    end

    [nRows, nCols] = size(values);
    fprintf(fileID, 'ncols         %d\n', nCols);
    fprintf(fileID, 'nrows         %d\n', nRows);
    fprintf(fileID, 'xllcorner     %d\n', 0);
    fprintf(fileID, 'yllcorner     %d\n', 0);
    fprintf(fileID, 'cellsize      %.2f\n', cellSize);
    fprintf(fileID, 'NODATA_value  %d\n', noDataValue);
    fclose(fileID);
    dlmwrite(outputFile, values, '-append', 'delimiter', '\t');
end
