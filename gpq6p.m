% task 6: compare additive noise (g = c, Task 5) with multiplicative noise (g = cX)

T = 20; dt = 0.01; N = round(T/dt); t = (0:N)*dt;
cs  = [0.5 1 2];                 % noise strengths
X0s = [-1.5 -0.5 0.5 1.5];       % starting values
f = @(X) X - X.^3;

figure('Position', [100 100 900 450]); theme(gcf, "light");
tl = tiledlayout(2, 3, 'TileSpacing', 'compact');
for row = 1:2
    for k = 1:3
        c = cs(k);
        rng(1);                                      
        dW = sqrt(dt)*randn(N, numel(X0s));
        X = zeros(N+1, numel(X0s)); X(1,:) = X0s;
        for n = 1:N
            if row == 1
                gX = c;                              % additive noise
            else
                gX = c*X(n,:);                       % multiplicative noise
            end
            X(n+1,:) = X(n,:) + f(X(n,:))*dt + gX.*dW(n,:);
        end
        nexttile; plot(t, X, 'LineWidth', 1); hold on
        yline([-1 0 1], ':k'); ylim([-2.5 2.5]); box on
        if row == 1
            title(sprintf('g = c,  c = %.1f', c))
        else
            title(sprintf('g = cX,  c = %.1f', c))
        end
    end
end
xlabel(tl, 't'); ylabel(tl, 'X(t)')
