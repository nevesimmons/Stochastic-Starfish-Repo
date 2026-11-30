X0 = 0.5;
T = 50;
dt = 0.01;
N = round(T/dt);
M = 1000;

c_values = [0, 0.5, 1, 1.5, 2];

rng(1)

for k = 1:length(c_values)
    c = c_values(k);
    X_final = zeros(1, M);

    for i = 1:M
        Z = randn(1, N);
        X = zeros(1, N+1);
        X(1) = X0;

        for j = 1:N
            X(j+1) = X(j) + (X(j) - X(j)^3)*dt + c*sqrt(dt)*Z(j);
        end

        X_final(i) = X(end);

    end

    sample_mean(k) = mean(X_final);
    sample_variance(k) = var(X_final);
    positive_prop(k) = mean(X_final > 0);

end

results = table(c_values', sample_mean', sample_variance', positive_prop', 'VariableNames', {'c', 'Mean', 'Variance', 'ProportionPositive'});

disp(results)