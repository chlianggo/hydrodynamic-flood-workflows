%% Generate spatially uniform rainfall inputs
clearvars

outputDir = fullfile('data', 'validation', 'rainfall');
firstIndex = 0;
lastIndex = 14;
nRows = 60;
nCols = 410;
cellSize = 0.05;
rainfallIntensity = 0;
noDataValue = -9999;

if ~isfolder(outputDir)
    mkdir(outputDir);
end

rainfallData = rainfallIntensity * ones(nRows, nCols);
for index = firstIndex:lastIndex
    outputFile = fullfile(outputDir, sprintf('rainfall%d.asc', index));
    fileID = fopen(outputFile, 'w');
    if fileID == -1
        error('Could not open output file: %s', outputFile);
    end

    fprintf(fileID, 'ncols         %d\n', nCols);
    fprintf(fileID, 'nrows         %d\n', nRows);
    fprintf(fileID, 'xllcorner     %d\n', 0);
    fprintf(fileID, 'yllcorner     %d\n', 0);
    fprintf(fileID, 'cellsize      %.2f\n', cellSize);
    fprintf(fileID, 'NODATA_value  %d\n', noDataValue);
    fclose(fileID);

    dlmwrite(outputFile, rainfallData, '-append', 'delimiter', '\t');
end
