clear;
clc
close all;
syms xi;


f(xi) = 0.5*(1+tanh(1.27*(xi - 0.1)));

uim1 = int(f,-3/2,-1/2);
ui = int(f,-1/2,1/2);
uip1 = int(f,1/2,3/2);
uip2 = int(f,3/2,5/2);

%U = double([uim1, ui, uip1, uip2]);
U = [1 1 1 1]

fun = @(x)solve_tanh(x,U); % fun now has the new c value
x0 = [0,1,1.6,0.];
x = fsolve(fun,x0)

xc = linspace(-1/2,1/2);
yc = f(xc);
plot(xc,yc, color = 'black',LineWidth=3)
y_tanh = ctanh(x(1),x(2),x(3),x(4),xc);
hold on
plot(xc,y_tanh,'Marker','o')
yc = double(yc);
Error = sum((abs(y_tanh-yc)))/length(xc)
