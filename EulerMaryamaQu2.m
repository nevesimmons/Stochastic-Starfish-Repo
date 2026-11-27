theta = 1;
c = 1;

X0 = 0;
T = 100;
dt = 0.01;
N = round(T/dt);

t = linspace(0, T, N+1);

rng(1)

Z = randn(1, N);

X = zeros(1, N+1);
X(1) = X0;

for j = 1:N
    X(j+1) = (1-theta*dt)*X(j) + c*sqrt(dt)*Z(j);
end

figure;
plot(t, X, 'b');
xlabel('Time t');
ylabel('X(t)');
title('Euler-Maryama Simulation for f(X) = -\theta X, g(X) = c');


X_no_drift = zeros(1, N+1);
X_no_drift(1) = X0;

for j = 1:N
    X_no_drift(j+1) = X_no_drift(j) + c*sqrt(dt)*Z(j);
end

figure;
plot(t, X_no_drift, 'b');
xlabel('Time t');
ylabel('X(t)');
title('Euler-Maruyama Simulation for f(X) = 0, g(X) = c');