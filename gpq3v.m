% task 3: stability of euler maruyama for f(X) = -theta*X, g(X) = c
% plots the variance of X at time T against the time step dt

theta = 1;            % parameters
c = 0.5;
X0 = 0;
M = 2000;                 % num of paths
dt_values = [1.0 1.5 1.8 1.9 1.95 1.98 2.0 2.02 2.05 2.1 2.2 2.5];
T_values = [50 500];

V = zeros(length(T_values), length(dt_values));         % stores variance for each T and dt

figure;
theme(gcf, "light");
hold on;
for i = 1:length(T_values)
    T = T_values(i);
    rng(1)
    for k = 1:length(dt_values)
        dt = dt_values(k);
        N = floor(T/dt);
        X = X0*ones(M, 1);
        for j = 1:N
            Z = randn(M, 1);
            X = (1 - theta*dt)*X + c*sqrt(dt)*Z;
        end
        V(i, k) = var(X);
    end
    plot(dt_values, V(i, :), 'o-', 'LineWidth', 1.2);
end

% theoretical variance c^2/(theta(2 - theta dt))
dt_fine = linspace(1, 1.995, 300);
plot(dt_fine, c^2./(theta*(2 - theta*dt_fine)), 'r-', 'LineWidth', 1.75);

% stability boundary dt = 2/theta
xline(2/theta, '--', 'Color', [0 0.6 0], 'LineWidth', 1.5);

set(gca, 'YScale', 'log');
box on;
ylim([1e-1 1e6]);
xlim([0.9 2.6]);
xlabel('Time step \Delta t');
ylabel('Variance of X at time T');
title('Variance vs time step (\theta = 1, c = 0.5)');
legend('Simulation, T = 50', 'Simulation, T = 500', 'Theory', ...
    '\Delta t = 2/\theta', 'Location', 'northwest');

results = table(dt_values', V(1, :)', V(2, :)', ...
    'VariableNames', {'dt', 'Variance_T50', 'Variance_T500'});
disp(results)

exportgraphics(gcf, 'gpq3v.eps', 'ContentType', 'vector');
set(gca,"FontSize",15);
