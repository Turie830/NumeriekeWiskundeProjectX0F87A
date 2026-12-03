addpath(fullfile(fileparts(mfilename('fullpath')), 'util'));
n = 80; j = 1:n;
[U, ~] = qr(randn(n)); [V, ~] = qr(randn(n));
A = U * diag(2.^(-j)) * V';
[~, R1] = grams1(A); [~, R2] = grams2(A); [~, R3] = qr(A);
semilogy(j, abs(diag(R1)), j, abs(diag(R2)), j, abs(diag(R3)), j, 2.^(-j), 'k--');
legend('grams1', 'grams2', 'qr', '2^{-j}');