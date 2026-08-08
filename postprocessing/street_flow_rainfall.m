clear all
folder = fullfile('data', 'street', 'rainfall_output');

%% street inlet (straight line)
%

cellsize = 0.1;
insert_inlet = ones(10, 20) * 5;  % 2m long, 1m wide, value 5

%startRow = 145+3; %the location of center point 600x300 1200x300
startRow = 295+3; %the location of center point 600x600
startCol = 300; % 600x600
%startCol = 600; % 1200x300

%Spacing = 30; % spacing distance = 3m
%Spacing = 34; % spacing distance = 3.5m
%Spacing = 40; % spacing distance = 4m
%Spacing = 44; % spacing distance = 4.5m
%Spacing = 50; % spacing distance = 5m
%Spacing = 54; % spacing distance = 5.5m
%Spacing = 60; %spacing distance = 6m
Spacing = 64; %spacing distance = 6.5m
%Spacing = 70; %spacing distance = 7m

numOutlets = 8; % number  of outlets

relative_positions   =[ 0 , (Spacing-size(insert_inlet,1))/2-Spacing * 4;  % No.1
                        0 , (Spacing-size(insert_inlet,1))/2-Spacing * 3;  % No.2
                        0 , (Spacing-size(insert_inlet,1))/2-Spacing * 2;  % No.3
                        0 , (Spacing-size(insert_inlet,1))/2-Spacing * 1;  % No.4
                        0 , (Spacing-size(insert_inlet,1))/2-Spacing * 0;  % No.5
                        0 , (Spacing-size(insert_inlet,1))/2+Spacing * 1;  % No.6
                        0 , (Spacing-size(insert_inlet,1))/2+Spacing * 2;  % No.7
                        0 , (Spacing-size(insert_inlet,1))/2+Spacing * 3]; % No.8

row_index = startRow + relative_positions(:, 1);
col_index = startCol + relative_positions(:, 2);

positions = [row_index , col_index]; % positions of distributed inlets


%% input d,u,v file (straight line)
%
start_index = 0;
end_index = 200;  % calculate time
step = 1;  % time step

index_sequence = start_index:step:end_index;

for i = 1:numel(index_sequence)
    index = index_sequence(i)

    % filename
    d_filename = sprintf('d%09d.asc', index);
    u_filename = sprintf('u%09d.asc', index);
    v_filename = sprintf('v%09d.asc', index);

    % read d file
    d_file = fullfile(folder, d_filename);
    d_data = dlmread(d_file, '\t', 6, 0);
    d_data = d_data(:, 1:end-1);
    d_matrix = d_data(:, :);
    %d_matrix1 = d_matrix(:, end:-1:1);
    d_matrix1 = d_matrix(:, end:-1:1)*1000; %rf unit:mm


    % read u file
    u_file = fullfile(folder, u_filename);
    u_data = dlmread(u_file, '\t', 6, 0);
    u_data = u_data(:, 1:end-1);
    u_matrix = u_data(:, :);
    %u_matrix1 = u_matrix(:, end:-1:1);
    u_matrix1 = u_matrix(:, end:-1:1)*1000; %rf unit:mm


    % read v file
    v_file = fullfile(folder, v_filename);
    v_data = dlmread(v_file, '\t', 6, 0);
    v_data = v_data(:, 1:end-1);
    v_matrix = v_data(:, :);
    %v_matrix1 = v_matrix(:, end:-1:1);
    v_matrix1 = v_matrix(:, end:-1:1)*1000; % rf unit:mm


    % calculate (u2+v2)^0.5
    vtotal_matrix1 = (u_matrix1.^2+ v_matrix1.^2).^0.5;
    dv_matrix1 =  d_matrix1.*vtotal_matrix1;


     for kk = 1:numOutlets
         %{
         d_top{kk,i}    = d_matrix1(row_index-1, col_index:col_index+size(insert_inlet,2)-1);
         d_bottom{kk,i} = d_matrix1(row_index+size(insert_inlet,1), col_index:col_index+size(insert_inlet,2)-1);
         d_left{kk,i}   = d_matrix1(row_index:row_index+size(insert_inlet,1)-1, col_index-1);
         d_right{kk,i}  = d_matrix1(row_index:row_index+size(insert_inlet,1)-1, col_index+size(insert_inlet,2));
         %}
         d_top{kk,i}    = d_matrix1(row_index(kk)-1-1, col_index(kk):col_index(kk)+size(insert_inlet,2)-1);
         d_bottom{kk,i} = d_matrix1(row_index(kk)+size(insert_inlet,1)+1, col_index(kk):col_index(kk)+size(insert_inlet,2)-1);
         d_left{kk,i}   = d_matrix1(row_index(kk):row_index(kk)+size(insert_inlet,1)-1, col_index(kk)-1-1);
         d_right{kk,i}  = d_matrix1(row_index(kk):row_index(kk)+size(insert_inlet,1)-1, col_index(kk)+size(insert_inlet,2)+1);
%{
         v_top{kk,i}    = v_matrix1(row_index-1, col_index:col_index+size(insert_inlet,2)-1);
         v_bottom{kk,i} = v_matrix1(row_index+size(insert_inlet,1), col_index:col_index+size(insert_inlet,2)-1);
         v_left{kk,i}   = v_matrix1(row_index:row_index+size(insert_inlet,1)-1, col_index-1);
         v_right{kk,i}  = v_matrix1(row_index:row_index+size(insert_inlet,1)-1, col_index+size(insert_inlet,2));

         u_top{kk,i}    = u_matrix1(row_index-1, col_index:col_index+size(insert_inlet,2)-1);
         u_bottom{kk,i} = u_matrix1(row_index+size(insert_inlet,1), col_index:col_index+size(insert_inlet,2)-1);
         u_left{kk,i}   = u_matrix1(row_index:row_index+size(insert_inlet,1)-1, col_index-1);
         u_right{kk,i}  = u_matrix1(row_index:row_index+size(insert_inlet,1)-1, col_index+size(insert_inlet,2));

         vtotal_top{kk,i}    = vtotal_matrix1(row_index-1, col_index:col_index+size(insert_inlet,2)-1);
         vtotal_bottom{kk,i} = vtotal_matrix1(row_index+size(insert_inlet,1), col_index:col_index+size(insert_inlet,2)-1);
         vtotal_left{kk,i}   = vtotal_matrix1(row_index:row_index+size(insert_inlet,1)-1, col_index-1);
         vtotal_right{kk,i}  = vtotal_matrix1(row_index:row_index+size(insert_inlet,1)-1, col_index+size(insert_inlet,2));
%}
         %{
         dv_top{kk,i}    = dv_matrix1(row_index-1, col_index:col_index+size(insert_inlet,2)-1);
         dv_bottom{kk,i} = dv_matrix1(row_index+size(insert_inlet,1), col_index:col_index+size(insert_inlet,2)-1);
         dv_left{kk,i}   = dv_matrix1(row_index:row_index+size(insert_inlet,1)-1, col_index-1);
         dv_right{kk,i}  = dv_matrix1(row_index:row_index+size(insert_inlet,1)-1, col_index+size(insert_inlet,2));
         %}
         dv_top{kk,i}    = dv_matrix1(row_index(kk)-1-1, col_index(kk):col_index(kk)+size(insert_inlet,2)-1);
         dv_bottom{kk,i} = dv_matrix1(row_index(kk)+size(insert_inlet,1)+1, col_index(kk):col_index(kk)+size(insert_inlet,2)-1);
         dv_left{kk,i}   = dv_matrix1(row_index(kk):row_index(kk)+size(insert_inlet,1)-1, col_index(kk)-1-1);
         dv_right{kk,i}  = dv_matrix1(row_index(kk):row_index(kk)+size(insert_inlet,1)-1, col_index(kk)+size(insert_inlet,2)+1);
    end

end
 %}


%% street inlet (distributed)
%{
cellsize = 0.1;

insert_inlet = ones(10, 20) * 5;  % 2m long, 1m wide, value 5

%startRow = 150+3; % 60x30 the location of center point
startRow = 300+3; % 60x60 the location of center point
startCol = 300;

%Spacing = 40; % spacing distance = 4m
%Spacing = 50; % spacing distance = 5m
%Spacing = 60; % spacing distance = 6m
%Spacing = 70; % spacing distance = 7.0m
%Spacing = 80; % spacing distance = 8.0m
%Spacing = 90; % spacing distance = 9.0m
%Spacing = 100; % spacing distance = 10.0m
%Spacing = 110; % spacing distance = 11.0m
%Spacing = 120; % spacing distance = 12.0m
Spacing = 130; % spacing distance = 13.0m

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



%%   input d,u,v file (distributed)
%

start_index = 0;
end_index = 200;  % calculate time
step = 1;  % time step

index_sequence = start_index:step:end_index;

for i = 1:numel(index_sequence)
    index = index_sequence(i)

    % filename
    d_filename = sprintf('d%09d.asc', index);
    u_filename = sprintf('u%09d.asc', index);
    v_filename = sprintf('v%09d.asc', index);

    % read d file
    d_file = fullfile(folder, d_filename);
    d_data = dlmread(d_file, '\t', 6, 0);
    d_data = d_data(:, 1:end-1);
    d_matrix = d_data(:, :);
    %d_matrix1 = d_matrix(:, end:-1:1);
    d_matrix1 = d_matrix(:, end:-1:1)*1000; %rf unit:mm


    % read u file
    u_file = fullfile(folder, u_filename);
    u_data = dlmread(u_file, '\t', 6, 0);
    u_data = u_data(:, 1:end-1);
    u_matrix = u_data(:, :);
    %u_matrix1 = u_matrix(:, end:-1:1);
    u_matrix1 = u_matrix(:, end:-1:1)*1000; %rf unit:mm


    % read v file
    v_file = fullfile(folder, v_filename);
    v_data = dlmread(v_file, '\t', 6, 0);
    v_data = v_data(:, 1:end-1);
    v_matrix = v_data(:, :);
    %v_matrix1 = v_matrix(:, end:-1:1);
    v_matrix1 = v_matrix(:, end:-1:1)*1000; % rf unit:mm


    % calculate (u2+v2)^0.5
    vtotal_matrix1 = (u_matrix1.^2+ v_matrix1.^2).^0.5;
    dv_matrix1 =  d_matrix1.*vtotal_matrix1;



    for kk = 1:numOutlets
         %{
         d_top{kk,i}    = d_matrix1(row_index-1, col_index:col_index+size(insert_inlet,2)-1);
         d_bottom{kk,i} = d_matrix1(row_index+size(insert_inlet,1), col_index:col_index+size(insert_inlet,2)-1);
         d_left{kk,i}   = d_matrix1(row_index:row_index+size(insert_inlet,1)-1, col_index-1);
         d_right{kk,i}  = d_matrix1(row_index:row_index+size(insert_inlet,1)-1, col_index+size(insert_inlet,2));
         %}
         d_top{kk,i}    = d_matrix1(row_index(kk)-1-1, col_index(kk):col_index(kk)+size(insert_inlet,2)-1);
         d_bottom{kk,i} = d_matrix1(row_index(kk)+size(insert_inlet,1)+1, col_index(kk):col_index(kk)+size(insert_inlet,2)-1);
         d_left{kk,i}   = d_matrix1(row_index(kk):row_index(kk)+size(insert_inlet,1)-1, col_index(kk)-1-1);
         d_right{kk,i}  = d_matrix1(row_index(kk):row_index(kk)+size(insert_inlet,1)-1, col_index(kk)+size(insert_inlet,2)+1);
%{
         v_top{kk,i}    = v_matrix1(row_index-1, col_index:col_index+size(insert_inlet,2)-1);
         v_bottom{kk,i} = v_matrix1(row_index+size(insert_inlet,1), col_index:col_index+size(insert_inlet,2)-1);
         v_left{kk,i}   = v_matrix1(row_index:row_index+size(insert_inlet,1)-1, col_index-1);
         v_right{kk,i}  = v_matrix1(row_index:row_index+size(insert_inlet,1)-1, col_index+size(insert_inlet,2));

         u_top{kk,i}    = u_matrix1(row_index-1, col_index:col_index+size(insert_inlet,2)-1);
         u_bottom{kk,i} = u_matrix1(row_index+size(insert_inlet,1), col_index:col_index+size(insert_inlet,2)-1);
         u_left{kk,i}   = u_matrix1(row_index:row_index+size(insert_inlet,1)-1, col_index-1);
         u_right{kk,i}  = u_matrix1(row_index:row_index+size(insert_inlet,1)-1, col_index+size(insert_inlet,2));

         vtotal_top{kk,i}    = vtotal_matrix1(row_index-1, col_index:col_index+size(insert_inlet,2)-1);
         vtotal_bottom{kk,i} = vtotal_matrix1(row_index+size(insert_inlet,1), col_index:col_index+size(insert_inlet,2)-1);
         vtotal_left{kk,i}   = vtotal_matrix1(row_index:row_index+size(insert_inlet,1)-1, col_index-1);
         vtotal_right{kk,i}  = vtotal_matrix1(row_index:row_index+size(insert_inlet,1)-1, col_index+size(insert_inlet,2));
%}
         %{
         dv_top{kk,i}    = dv_matrix1(row_index-1, col_index:col_index+size(insert_inlet,2)-1);
         dv_bottom{kk,i} = dv_matrix1(row_index+size(insert_inlet,1), col_index:col_index+size(insert_inlet,2)-1);
         dv_left{kk,i}   = dv_matrix1(row_index:row_index+size(insert_inlet,1)-1, col_index-1);
         dv_right{kk,i}  = dv_matrix1(row_index:row_index+size(insert_inlet,1)-1, col_index+size(insert_inlet,2));
         %}
         dv_top{kk,i}    = dv_matrix1(row_index(kk)-1-1, col_index(kk):col_index(kk)+size(insert_inlet,2)-1);
         dv_bottom{kk,i} = dv_matrix1(row_index(kk)+size(insert_inlet,1)+1, col_index(kk):col_index(kk)+size(insert_inlet,2)-1);
         dv_left{kk,i}   = dv_matrix1(row_index(kk):row_index(kk)+size(insert_inlet,1)-1, col_index(kk)-1-1);
         dv_right{kk,i}  = dv_matrix1(row_index(kk):row_index(kk)+size(insert_inlet,1)-1, col_index(kk)+size(insert_inlet,2)+1);
    end

end
 %}
%% calculate the integration of dv to time

t=index_sequence;

dv = cell(1, numOutlets);

for i = 1:numOutlets
    dv{i} = [dv_top(i, :); dv_bottom(i, :); dv_left(i, :); dv_right(i, :)];
end


for j=1:numOutlets

    for k=1:size(t,2)
      dvc_topbottom(j,:) = (dv{j}{1,k}+dv{j}{2,k})*cellsize;   % d*v*dx：top+bottom
      %dvc_leftright(j,:) = (dv{j}{3,k}'+dv{j}{4,k}')*cellsize; % d*v*dx：left+right
      dvc_left(j,:) = (dv{j}{3,k}')*cellsize; % d*v*dx：left+right
      dvc_hori(j,k) = sum (dvc_topbottom(j,:));
      dvc_vert(j,k) = sum (dvc_left(j,:));
      dvc(j,k) = dvc_hori(j,k) + dvc_vert(j,k); % d*v*dx: top+bottom+left+right
    end

end

%% plot the flow and time
figure;

left = 2;
bottom = 10;
width = 1000;
height = 450;
set(gcf, 'Position', [left, bottom, width, height]);

integral_Q=0;
dvc_total=zeros(1,size(t,2));

for j=1:numOutlets
    integral_Qsep(j) = trapz(t, dvc(j,:)); %drainage flow of each inlet
    integral_Qsep1(j) = trapz(t(1:41), dvc(j,1:41)); % first part(0-40s) drainage flow of each inlet
    integral_Qsep2(j) = trapz(t(42:81), dvc(j,42:81)); % latter part(41-80s) drainage flow of each inlet
    integral_Q = integral_Q + trapz(t, dvc(j,:));
    dvc_total(1,:)=dvc_total(1,:)+dvc(j,:);
    subplot(2, 4, j);
    plot(t, dvc(j,:), 'LineWidth', 2, 'Color', 'blue')
    hold on;
    xlabel('t (s)');
    ylabel('Q (mm3/s)');
    title(['inlet', num2str(j)]);
    %ylim([0,1]); % dam break
    ylim([0,700]); % rainfall unit:mm2
    xlim([0,index]);
end

figure;

left = 2;
bottom = 10;
width = 500;
height = 350;
set(gcf, 'Position', [left, bottom, width, height]);
plot(t, dvc_total, 'LineWidth', 2, 'Color', 'red')
title('Q total');
xlabel('t (s)');
ylabel('Q (mm3/s)');
%ylim([0,2]); % dam break
ylim([0,5000]); % rainfall unit:mm2
xlim([0,index]);

integral_Qtotal = trapz(t, dvc_total);
integral_Qtotal1 = trapz(t(1:41), dvc_total(1:41)); % first part integral
integral_Qtotal2 = trapz(t(41:81), dvc_total(41:81)); % latter part integral

dvc_save = [dvc_total' dvc'];

%{
for i=1:size(inlet,2)
QQQ(i)=trapz(t,inlet(:,i));
end
QQQ=QQQ*10^(-6);
%}

%{

aaa(1,:)=[integral_Qtotal1 integral_Qsep1];
aaa(2,:)=[integral_Qtotal2 integral_Qsep2];
%}

%
aaa=dvc';
bbb=dvc_total';
%}
