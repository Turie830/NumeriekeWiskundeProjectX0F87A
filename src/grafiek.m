scriptMap = fileparts(mfilename('fullpath'));
addpath(fullfile(scriptMap, 'util'));
data = load(fullfile(scriptMap, 'data', 'data1.mat'));
A = data.A;
j = 1:size(A, 2);

[~, R1] = grams1(A);
[~, R2] = grams2(A);
[~, R3] = qr(A);

figuur = figure('Color', 'white');
semilogy(j, abs(diag(R1)), j, abs(diag(R2)), j, abs(diag(R3)), ...
    j, 2.^(-j), 'k--');
xlabel('Index j');
ylabel('|r_{jj}|');
legend('grams1', 'grams2', 'qr', '2^{-j}', 'Location', 'best');
grid on;
exportgraphics(figuur, fullfile(scriptMap, 'grafiek.png'), 'Resolution', 200);
