clearvars;

scriptMap = fileparts(mfilename('fullpath'));
addpath(fullfile(scriptMap, 'util'));
data = load(fullfile(scriptMap, 'data', 'data2.mat'));

matrices = {data.A1, data.A2, data.A3};
rechterleden = {data.b1, data.b2, data.b3};

oplossingen = {data.x1, data.x2, data.x3};

methodes = {@solve_inv, @solve_lu, @solve_lu_pivot, @solve_grams1,  @solve_grams2, @solve_qr};

for i = 1:numel(matrices)
    A = matrices{i};
    b = rechterleden{i};
    xEcht = oplossingen{i};

    [rijen, kolommen] = size(A);
    fprintf('\nStelsel %d (%d x %d)\n', i, rijen, kolommen);
    fprintf('Niet-nulelementen: %.1f%%\n', 100 * nnz(A) / numel(A));
    fprintf('Symmetrisch: %d\n', issymmetric(A));
    fprintf('Conditiegetal (2-norm): %.3e\n', cond(A, 2));
    fprintf('%-20s %15s %12s\n', 'Methode', 'Relatieve fout', 'Tijd (s)');

    for j = 1:numel(methodes)
        losOp = methodes{j};

        x = losOp(A, b);
        tijden = zeros(5, 1);
        for herhaling = 1:numel(tijden)
            starttijd = tic;
            losOp(A, b);
            tijden(herhaling) = toc(starttijd);
        end
        tijd = median(tijden);

        relatieveFout = norm(x - xEcht, 2) / norm(xEcht, 2);
        fprintf('%-20s %15.3e %12.3e\n', func2str(losOp), relatieveFout, tijd);
    end
end
