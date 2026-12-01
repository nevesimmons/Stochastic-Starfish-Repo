%parameters for euler maryama program 
T = 50; N = 1000; dt = T/N;

%Adapted from [1]
dW = sqrt(dt)*randn(1,N); 
W = cumsum(dW); 
c = 0.01;

tlist = linspace(0,50,N);
xlist = zeros(1,N);
xopts = linspace(-1,1,11);


figure;
hold on;
for i=1:10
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
    plot(tlist,xlist,'LineWidth',2)
end

xlabel('time');
ylabel('x(t)');
legend(compose('x(0) = %.2f', xopts), 'Location', 'best');
set(gca,'FontSize',20);
hold off;
