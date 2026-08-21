%% Assess pedestrian instability under staircase flood conditions
clearvars

% Columns: water depth (m) and flow velocity (m/s).
hu = [
    0.3161, 3.1395;
    0.2754, 3.6047;
    0.2506, 3.9626;
    0.2331, 4.2600;
    0.2199, 4.5167;
    0.2094, 4.7430;
    0.2008, 4.9460;
    0.1936, 5.1305;
    0.1874, 5.2999;
    0.1820, 5.4567;
    0.1773, 5.6028;
    0.1730, 5.7394;
    0.1693, 5.8679;
    0.1658, 5.9891;
    0.1627, 6.1037;
    0.1599, 6.2125;
    0.1572, 6.3159;
    0.1548, 6.4144;
    0.1526, 6.5084;
    0.1505, 6.5982;
    0.1511, 6.5733;
    0.1517, 6.5485;
    0.1522, 6.5240;
    0.1528, 6.4997;
    0.1534, 6.4755
];

bodyHeight = 1.7;
bodyMass = 65;
waterDensity = 1000;
shapeA = 0.737;
shapeB = 0.263;
volumeA = 1.015e-3;
volumeB = -4.927e-3;

waterDepth = hu(:, 1);
flowVelocity = hu(:, 2);

%% Sliding instability
slidingA = 10.253;
slidingB = 0.139;
Uc1 = slidingA .* (waterDepth ./ bodyHeight).^slidingB .* sqrt( ...
    bodyMass ./ waterDensity ./ waterDepth ./ bodyHeight ...
    - (shapeA .* waterDepth ./ bodyHeight + shapeB) ...
    .* (volumeA .* bodyMass + volumeB) ./ bodyHeight.^2);
hd1 = flowVelocity ./ Uc1;

%% Toppling instability
topplingA = 7.864;
topplingB = 0.462;
Uc2 = topplingA .* (waterDepth ./ bodyHeight).^topplingB .* sqrt( ...
    bodyMass ./ waterDensity ./ waterDepth.^2 ...
    - (shapeA ./ bodyHeight.^2 + shapeB ./ waterDepth ./ bodyHeight) ...
    .* (volumeA .* bodyMass + volumeB));
hd2 = flowVelocity ./ Uc2;

hd = [hd1, hd2];
