
%% no building: dam break flow
%
clear all
%Nxc = 300+3*2; % width=30m + domain boundary 0.1m*2
Nxc = 600+3*2; % width=60m + domain boundary 0.1m*2
Nyc = 800+2; % length=20m+60m + reservoir boundary0.2m
cellsize = 0.1;

bathy1 = zeros(Nxc, Nyc);
manning1 = ones(Nxc, Nyc)*0.010;


% Set rows Nxc/2-10+1 to Nxc/2+10 and columns Nyc-94+1 to Nyc-91+1 to -9999
%
bathy1([1:Nxc/2-50,Nxc/2+50+1:end], 200+2) = -9999; % dam break gap 10m
%bathy1([1:Nxc/2-100,Nxc/2+100+1:end], 200+2) = -9999; % dam break gap 20m
bathy1(:, 1:2) = -9999; % xbound
bathy1([1:3,Nxc-2:Nxc], :) = -9999;% ybound

manning1([1:Nxc/2-50,Nxc/2+50+1:end], 200+2) = -9999; %dam break gap 10m
%manning1([1:Nxc/2-100,Nxc/2+100+1:end], 200+2) = -9999; %dam break gap 20m
manning1(:, 1:2) = -9999; % xbound
manning1([1:3,Nxc-2:Nxc], :) = -9999;% ybound


bathy2 = bathy1(:, end:-1:1);
manning2 = manning1(:, end:-1:1);
%}

%}

%% no building: rainfall
%{
clear all
Nxc = 300+3*2; % width=30m + domain boundary 0.1m*2
%Nxc = 600+3*2; % width=60m + domain boundary 0.1m*2
%Nyc = 600; % length=60m
Nyc = 1200; % length=120m
cellsize = 0.1;

bathy1 = zeros(Nxc, Nyc);
manning1 = ones(Nxc, Nyc)*0.010;


% Set rows Nxc/2-10+1 to Nxc/2+10 and columns Nyc-94+1 to Nyc-91+1 to -9999
%

bathy1([1:3,Nxc-2:Nxc], :) = -9999;% ybound
bathy1(:,[1,Nyc])  = -9999;% xbound

manning1([1:3,Nxc-2:Nxc], :) = -9999;% ybound
manning1(:,[1,Nyc])  = -9999;% xbound


bathy2 = bathy1(:, end:-1:1);
manning2 = manning1(:, end:-1:1);
%}

%}


%% write in bathy.asc
filepath = fullfile('outputs', 'street_bathymetry');
filename = 'bathy_scnb.asc';
fullfilepath = fullfile(filepath, filename);

fileID = fopen(fullfilepath, 'w');
fprintf(fileID, 'ncols         %d\n', Nyc);
fprintf(fileID, 'nrows         %d\n', Nxc);
fprintf(fileID, 'xllcorner     %d\n', 0);
fprintf(fileID, 'yllcorner     %d\n', 0);
fprintf(fileID, 'cellsize      %.2f\n', cellsize);
fprintf(fileID, 'NODATA_value  %d\n', -9999);
dlmwrite(fullfilepath, bathy2, '-append', 'delimiter', '\t');
fclose(fileID);

filename1 = 'manning_scnb.asc';
fullfilepath1 = fullfile(filepath, filename1);

fileID = fopen(fullfilepath1, 'w');
fprintf(fileID, 'ncols         %d\n', Nyc);
fprintf(fileID, 'nrows         %d\n', Nxc);
fprintf(fileID, 'xllcorner     %d\n', 0);
fprintf(fileID, 'yllcorner     %d\n', 0);
fprintf(fileID, 'cellsize      %.2f\n', cellsize);
fprintf(fileID, 'NODATA_value  %d\n', -9999);
dlmwrite(fullfilepath1, manning2, '-append', 'delimiter', '\t');
fclose(fileID);
