function y = ctanh(L, R, b, x0, x)

umin = min(L,R);
umax = max(L,R);
if L<R
    gamma = 1;
else
    gamma = -1;
end

y = umin + 0.5*(umax -umin)*(1+gamma*tanh(b*(x-x0)));

end