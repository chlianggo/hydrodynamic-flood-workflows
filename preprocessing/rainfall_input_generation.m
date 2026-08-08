%{
folderPath = fullfile('data', 'pre_experiment');

for x = 0:84
    filename = ['rainfall', num2str(x), '.asc'];
    fullFilePath = fullfile(folderPath, filename);

    Nxc = 60;
    Nyc = 600;
    cellsize = 0.05;
    rainfallData = 50 * ones(Nxc, Nyc);

    fileID = fopen(fullFilePath, 'w');
    fprintf(fileID, 'ncols        %d\n', Nyc);
    fprintf(fileID, 'nrows         %d\n', Nxc);
    fprintf(fileID, 'xllcorner     %d\n', 0);
    fprintf(fileID, 'yllcorner     %d\n', 0);
    fprintf(fileID, 'cellsize      %.2f\n', cellsize);
    fprintf(fileID, 'NODATA_value  %d\n', -9999);
    dlmwrite(fullFilePath, rainfallData, '-append', 'delimiter', '\t');
    fclose(fileID);
end
%}

folderPath = fullfile('data', 'validation', 'rainfall');

for x = 0:14 % need to modify the duration
    filename = ['rainfall', num2str(x), '.asc'];
    fullFilePath = fullfile(folderPath, filename);

    Nxc = 60;
    Nyc = 410;
    cellsize = 0.05;
    rainfallData = 0 * ones(Nxc, Nyc); % need to modify the rainfall

    fileID = fopen(fullFilePath, 'w');
    fprintf(fileID, 'ncols        %d\n', Nyc);
    fprintf(fileID, 'nrows         %d\n', Nxc);
    fprintf(fileID, 'xllcorner     %d\n', 0);
    fprintf(fileID, 'yllcorner     %d\n', 0);
    fprintf(fileID, 'cellsize      %.2f\n', cellsize);
    fprintf(fileID, 'NODATA_value  %d\n', -9999);
    dlmwrite(fullFilePath, rainfallData, '-append', 'delimiter', '\t');
    fclose(fileID);
end
