% task 6: proportion of paths that cross 0 for g = cX, f(X) = X - X^3
% shows that crossings only happen when dt is large
X0 = 0.5;
T = 50;
M = 2000;                              % number of paths
c_values  = [0.5  1    2    1   2  ];
dt_values = [0.01 0.01 0.01 0.1 0.1];

for k = 1:length(c_values)
    c = c_values(k);
    dt = dt_values(k);
    N = round(T/dt);

    rng(1)
    X = X0*ones(M, 1);
    crossed = false(M, 1);

    for j = 1:N
        Z = randn(M, 1);
        X = X + (X - X.^3)*dt + c*X.*sqrt(dt).*Z;
        crossed = crossed | (X < 0);
    end

    proportion_crossed(k) = mean(crossed);
    median_absX(k) = median(abs(X), 'omitnan');
end

results = table(c_values', dt_values', proportion_crossed', median_absX', ...
    'VariableNames', {'c', 'dt', 'ProportionCrossed', 'MedianAbsX'});
disp(results)
