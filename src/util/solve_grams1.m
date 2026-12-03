function x = solve_grams1(A, b)
[Q, R] = grams1(A);
x = R \ (Q' * b);
end
