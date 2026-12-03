function x = solve_grams2(A, b)
[Q, R] = grams2(A);
x = R \ (Q' * b);
end
