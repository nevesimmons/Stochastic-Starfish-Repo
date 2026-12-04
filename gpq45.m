%parameters for euler maryama program 
T = 5; N = 1000; dt = T/N;

%Adapted from [1]
dW = sqrt(dt)*randn(1,N); 
W = cumsum(dW); 
c = 0.05;

tlist = linspace(0,5,N);
xlist = zeros(1,N);
xopts = linspace(-1,1,11);

colours = turbo(length(xopts));

figure;
hold on;
for i = 1:length(xopts)
    x0 = xopts(i);
    xj = x0;
    xlist(:,1) = xj;
    for j=1:N-1 
        %Adapted from [1]
        Winc = sum(dW((j-1)+1:j));
        xj = xj + (xj-xj^3)*dt + c*Winc;
        disp(xj) 
        xlist(:,j+1) = xj;
    end
    plot(tlist,xlist,'LineWidth',2,'Color',colours(i,:))
end

xlabel('time');
ylabel('x(t)');

set(gca,'FontSize',20);

%create function of RHS of eq 
f = @(t, x) x - x.^3;

% Set the time span and a vector of initial conditions x(0)
tspan = [0 5];
x0 = [-0.5, 0, 0.5];

%Solve the ODE simultaneously for all initial conditions
[t, x] = ode45(f, tspan, x0);

%keeping the colours consistent over both methods
idx = [3, 6, 9];

% Plot the three analytical solutions using matching colours
for k = 1:3
    plot(t,x(:,k),':','LineWidth',3,'Color',colours(idx(k),:));
end

%this file doesnt actually add on a colorbar I had to do it manually but it does set the limits of the colour bar and the colours
colormap(colours);
clim([min(xopts) max(xopts)]);

set(gca, 'FontSize', 15);
