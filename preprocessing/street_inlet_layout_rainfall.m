%% Construct street-inlet layouts for rainfall simulations
clearvars

arrangement = 'line';  % Options: 'line' or 'distributed'
spacing = 30;          % Grid cells
nRows = 600 + 3 * 2;
nCols = 600;
cellSize = 0.1;
noDataValue = -9999;

inletRows = 10;
inletCols = 20;
inletValue = 5;
centreRow = 295 + 3;
centreCol = 300;

streetOutlet = zeros(nRows, nCols);
reservoir = zeros(nRows, nCols);
reservoir(3, 4) = 6;

switch arrangement
    case 'line'
        rowOffsets = zeros(8, 1);
        columnOffsets = (spacing - inletRows) / 2 + spacing * (-4:3)';
    case 'distributed'
        rowOffsets = spacing * [-1; 0; 1; -1; 1; -1; 0; 1];
        columnOffsets = spacing * [-1; -1; -1; 0; 0; 1; 1; 1];
    otherwise
        error('Unsupported inlet arrangement: %s', arrangement);
end

rowIndices = centreRow + rowOffsets;
columnIndices = centreCol + columnOffsets;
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

outputDir = fullfile('outputs', 'rainfall_layout');
if ~isfolder(outputDir)
    mkdir(outputDir);
end

layoutName = sprintf('streetoutlet_rf_%s%d.asc', arrangement, spacing);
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
