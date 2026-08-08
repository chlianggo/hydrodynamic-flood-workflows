clear all
% Combine observed and modeled data into a single array
combined_data = [0.845761386	0.883116144
1.153106482	1.01168705
1.149234657	1.09459378
1.137870758	1.137870758
1.102312919	1.161575945
1.275014008	1.258840545
1.398733152	1.243650621
]; %observed_data; modeled_data

% Calculate mean of observed data
mean_observed = mean(combined_data(:, 1));

% Calculate SSE (Sum of Squared Errors)
sse = sum((combined_data(:, 2) - combined_data(:, 1)).^2);

% Calculate SST (Total Sum of Squares)
sst = sum((combined_data(:, 2) - mean_observed).^2);

% Calculate NSE
nse = 1 - (sse / sst);

% Display NSE
fprintf('NSE: %.4f\n', nse);
