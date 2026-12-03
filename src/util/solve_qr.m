function x = solve_qr(A, b)
[Q, R] = qr(A);
x = R \ (Q' * b);
end
