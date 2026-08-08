clear all
Nxc = 600+3*2;
Nyc = 800+2;
cellsize = 0.1;

streetoutlet1 = zeros(Nxc, Nyc);
reservoir1 = zeros(Nxc, Nyc);
reservoir1(:, 1:200) = 6;
reservoir2 = reservoir1(:, end:-1:1);

%% straight line arrangement
%{
insert_inlet = ones(10, 20) * 5;  % 2m long, 1m wide, value 5
startRow = 295+3;
startCol = 300+2;
rowSpacing = 0;

%colSpacing = 30; % spacing distance = 3m
%colSpacing = 35; % spacing distance = 3.5m
%colSpacing = 40; % spacing distance = 4m
%colSpacing = 45; % spacing distance = 4.5m
%colSpacing = 50; % spacing distance = 5m
%colSpacing = 55; % spacing distance = 5.5m
colSpacing = 60; %spacing distance = 6m
%colSpacing = 65; %spacing distance = 6.5m


numOutlets = 8; % number  of outlets
% boundary value
boundaryValueTop = 4;
boundaryValueBottom = 3;
boundaryValueLeft = 1;
boundaryValueRight = 2;

for j=1:size(startRow,2)

    for i = 0:numOutlets-1
      row_index = startRow(j) + i * rowSpacing;
      col_index = startCol + i * colSpacing;
      streetoutlet1(row_index:row_index+9, col_index:col_index+19) = insert_inlet;

      streetoutlet1( row_index-1, col_index:col_index+size(insert_inlet,2)-1) = boundaryValueTop;
      streetoutlet1(row_index+size(insert_inlet,1), col_index:col_index+size(insert_inlet,2)-1) = boundaryValueBottom;
      streetoutlet1(row_index:row_index+size(insert_inlet,1)-1, col_index-1) = boundaryValueLeft;
      streetoutlet1(row_index:row_index+size(insert_inlet,1)-1, col_index+size(insert_inlet,2)) = boundaryValueRight;
    end

end
streetoutlet2 = streetoutlet1(:, end:-1:1);
%}

%% distributed arrangement
%
insert_inlet = ones(10, 20) * 5;  % 2m long, 1m wide, value 5

%startRow = 150+3; %the location of center point 60x30
startRow = 300+3; %the location of center point 60x30
startCol = 500+2;



Spacing = 40; % spacing distance = 4m
%Spacing = 50; % spacing distance = 5m
%Spacing = 60; % spacing distance = 6m
%Spacing = 70; % spacing distance = 7.0m
%Spacing = 80; % spacing distance = 8.0m
%Spacing = 90; % spacing distance = 9.0m
%Spacing = 100; % spacing distance = 10.0m
%Spacing = 110; % spacing distance = 11.0m

numOutlets = 8; % number  of outlets

relative_positions=[-Spacing, -Spacing; % No.1 upper left
                        0   , -Spacing; % No.2 middle left
                     Spacing, -Spacing; % No.3 lower left
                    -Spacing,     0   ; % No.4 upper middle
                    Spacing ,     0   ; % No.5 lower middle
                   -Spacing ,  Spacing; % No.6 upper right
                        0   ,  Spacing; % No.7 middle right
                    Spacing , Spacing]; % No.8 lower right

row_index = startRow + relative_positions(:, 1);
col_index = startCol + relative_positions(:, 2);

positions = [row_index , row_index]; % positions of distributed inlets


numOutlets = 8; % number  of outlets
% boundary value
boundaryValueTop = 4;
boundaryValueBottom = 3;
boundaryValueLeft = 1;
boundaryValueRight = 2;


    for i = 1:numOutlets

      streetoutlet1(row_index(i):row_index(i)+9, col_index(i):col_index(i)+19) = insert_inlet;

      streetoutlet1( row_index(i)-1, col_index(i):col_index(i)+size(insert_inlet,2)-1) = boundaryValueTop;
      streetoutlet1(row_index(i)+size(insert_inlet,1), col_index(i):col_index(i)+size(insert_inlet,2)-1) = boundaryValueBottom;
      streetoutlet1(row_index(i):row_index(i)+size(insert_inlet,1)-1, col_index(i)-1) = boundaryValueLeft;
      streetoutlet1(row_index(i):row_index(i)+size(insert_inlet,1)-1, col_index(i)+size(insert_inlet,2)) = boundaryValueRight;
    end

%end

streetoutlet2 = streetoutlet1(:, end:-1:1);

%}


%% write in
filepath = fullfile('outputs', 'dambreak_layout');
filename = 'streetoutlet_db_dis40.asc';
fullfilepath = fullfile(filepath, filename);

fileID = fopen(fullfilepath, 'w');
fprintf(fileID, 'ncols        %d\n', Nyc);
fprintf(fileID, 'nrows         %d\n', Nxc);
fprintf(fileID, 'xllcorner     %d\n', 0);
fprintf(fileID, 'yllcorner     %d\n', 0);
fprintf(fileID, 'cellsize      %.2f\n', cellsize);
fprintf(fileID, 'NODATA_value  %d\n', -9999);
dlmwrite(fullfilepath, streetoutlet2, '-append', 'delimiter', '\t');
fclose(fileID);


filepath = fullfile('outputs', 'dambreak_layout');
filename1 = 'reservoir_sc.asc';
fullfilepath = fullfile(filepath, filename1);

fileID = fopen(fullfilepath, 'w');
fprintf(fileID, 'ncols        %d\n', Nyc);
fprintf(fileID, 'nrows         %d\n', Nxc);
fprintf(fileID, 'xllcorner     %d\n', 0);
fprintf(fileID, 'yllcorner     %d\n', 0);
fprintf(fileID, 'cellsize      %.2f\n', cellsize);
fprintf(fileID, 'NODATA_value  %d\n', -9999);
dlmwrite(fullfilepath, reservoir2, '-append', 'delimiter', '\t');
fclose(fileID);
