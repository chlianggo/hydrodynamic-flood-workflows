%% Construct street bathymetry and roughness grids
clearvars

scenario = 'dambreak';  % Options: 'dambreak' or 'rainfall'
cellSize = 0.1;
noDataValue = -9999;
manningCoefficient = 0.010;

switch scenario
    case 'dambreak'
        nRows = 600 + 3 * 2;
        nCols = 800 + 2;
        barrierColumn = 200 + 2;
        openingHalfWidth = 50;

        bathymetry = zeros(nRows, nCols);
        manning = manningCoefficient * ones(nRows, nCols);
        closedRows = [1:nRows / 2 - openingHalfWidth, ...
            nRows / 2 + openingHalfWidth + 1:nRows];

        bathymetry(closedRows, barrierColumn) = noDataValue;
        manning(closedRows, barrierColumn) = noDataValue;
        bathymetry(:, 1:2) = noDataValue;
        manning(:, 1:2) = noDataValue;
        bathymetry([1:3, nRows - 2:nRows], :) = noDataValue;
        manning([1:3, nRows - 2:nRows], :) = noDataValue;

    case 'rainfall'
        nRows = 300 + 3 * 2;
        nCols = 1200;

        bathymetry = zeros(nRows, nCols);
        manning = manningCoefficient * ones(nRows, nCols);
        bathymetry([1:3, nRows - 2:nRows], :) = noDataValue;
        manning([1:3, nRows - 2:nRows], :) = noDataValue;
        bathymetry(:, [1, nCols]) = noDataValue;
        manning(:, [1, nCols]) = noDataValue;

    otherwise
        error('Unsupported scenario: %s', scenario);
end

bathymetry = bathymetry(:, end:-1:1);
manning = manning(:, end:-1:1);

outputDir = fullfile('outputs', 'street_bathymetry');
if ~isfolder(outputDir)
    mkdir(outputDir);
end

writeAsciiGrid(fullfile(outputDir, 'bathy_scnb.asc'), bathymetry, cellSize, noDataValue);
writeAsciiGrid(fullfile(outputDir, 'manning_scnb.asc'), manning, cellSize, noDataValue);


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
