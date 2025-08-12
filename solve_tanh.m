function F = solve_tanh(X, U)

L = X(1); R = X(2); b = X(3); x0 = X(4);

%constraints

p = -3/2; q = -1/2;


F(1) = ((R - L) * log(((exp(2 * b * x0) + exp(2 * b * q)) * exp(-b * x0 - b * q)) / 2) +...
    (L - R) * log(((exp(2 * b * x0) + exp(2 * b * p)) * exp(-b * x0 - b * p)) / 2) +...
    (R + L) * b * q + (-R - L) * b * p) / (2 * b) - U(1);

p = -1/2; q = 1/2;
F(2) = ((R - L) * log(((exp(2 * b * x0) + exp(2 * b * q)) * exp(-b * x0 - b * q)) / 2) +...
    (L - R) * log(((exp(2 * b * x0) + exp(2 * b * p)) * exp(-b * x0 - b * p)) / 2) +...
    (R + L) * b * q + (-R - L) * b * p) / (2 * b) -U(2);

p = 1/2; q = 3/2;
F(3) = ((R - L) * log(((exp(2 * b * x0) + exp(2 * b * q)) * exp(-b * x0 - b * q)) / 2) +...
    (L - R) * log(((exp(2 * b * x0) + exp(2 * b * p)) * exp(-b * x0 - b * p)) / 2) +...
    (R + L) * b * q + (-R - L) * b * p) / (2 * b) - U(3);

p = 3/2; q = 5/2;
F(4) = ((R - L) * log(((exp(2 * b * x0) + exp(2 * b * q)) * exp(-b * x0 - b * q)) / 2) +...
    (L - R) * log(((exp(2 * b * x0) + exp(2 * b * p)) * exp(-b * x0 - b * p)) / 2) +...
    (R + L) * b * q + (-R - L) * b * p) / (2 * b) - U(4);

end