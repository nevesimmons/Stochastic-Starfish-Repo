%parameters for euler maryama program 
T = 50; N = 100000; dt = T/N;

%Adapted from [1]
dW = sqrt(dt)*randn(1,N); 
W = cumsum(dW); 
x0 = 0.01;
xj = x0;

tlist = linspace(0,50,N);
xlist = zeros(1,N);
copts = linspace(0,2,5);

xlist(:,1) = xj;


figure;
hold on;
for i=1:length(copts)
    c = copts(i);
    for j=1:N-1 
        %Adapted from [1]
        Winc = sum(dW((j-1)+1:j));
        xj = xj + (xj-xj^3)*dt + c*Winc;
        xlist(:,j+1) = xj;
    end
    plot(tlist,xlist, 'LineWidth',1)
end

xlabel('time');
ylabel('x(t)');
legend(compose('c = %.2f', copts), 'Location', 'best');
set(gca,'FontSize',20);
