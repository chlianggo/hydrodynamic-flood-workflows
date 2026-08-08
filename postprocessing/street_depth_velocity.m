clear all
folder = fullfile('data', 'street', 'validation_output');

index = 20;
d_filename = sprintf('d%09d.asc', index);
u_filename = sprintf('u%09d.asc', index);
v_filename = sprintf('v%09d.asc', index);

% read d file
d_file = fullfile(folder, d_filename);
d_data = dlmread(d_file, '\t', 6, 0);
d_matrix = d_data(:, :);

% read u file
u_file = fullfile(folder, u_filename);
u_data = dlmread(u_file, '\t', 6, 0);
u_matrix = u_data(:, :);

% read v file
v_file = fullfile(folder, v_filename);
v_data = dlmread(v_file, '\t', 6, 0);
v_matrix = v_data(:, :);

figure;
% Fig d
subplot(3, 1, 1);
imagesc(d_matrix);
axis xy;
title('d');
set(gca, 'YDir', 'reverse');
d_colorbar = colorbar('eastoutside');
caxis([0, 0.1]);
d_colorbar.Ticks = [0, 0.05, 0.1];
d_colorbar.TickLabels = {'0', '0.05', '0.1'};
set(gca, 'YTick', []);
set(gca, 'XTick', []);
colormap(subplot(3, 1, 1), jet); % jet colormap

% Fig u
subplot(3, 1, 2);
imagesc(u_matrix);
axis xy;
title('u');
set(gca, 'YDir', 'reverse');
u_colorbar = colorbar('eastoutside');
caxis([-0.1, 0.1]); %
u_colorbar.Ticks = [-0.1, 0, 0.1];
u_colorbar.TickLabels = {'-0.1', '-0', '0.1'};
set(gca, 'YTick', []);
set(gca, 'XTick', []);
colormap(subplot(3, 1, 2), flipud(parula));

% Fig v
subplot(3, 1, 3);
imagesc(v_matrix);
axis xy;
title('v');
set(gca, 'YDir', 'reverse');
v_colorbar = colorbar('eastoutside');
caxis([-1.6, 0]);
v_colorbar.Ticks = [-1.6, -0.8, 0];
v_colorbar.TickLabels = {'-1.6', '-0.8', '0'};
set(gca, 'YTick', []);
set(gca, 'XTick', []);
colormap(subplot(3, 1, 3), flipud(parula));
