% Controleer beide Gram-Schmidt-implementaties met een bekende ontbinding.
scriptMap = fileparts(mfilename('fullpath'));
addpath(fullfile(scriptMap, 'util'));

QExact = [1 1i; 1i 1] / sqrt(2);
RExact = [2 1-1i; 0 3];
A = QExact * RExact;
methodes = {@grams1, @grams2};
tolerantie = 100 * eps;

fprintf('%-10s %14s %16s %14s %14s\n', ...
    'Methode', 'Reconstructie', 'Orthogonaliteit', 'Fout Q', 'Fout R');
for methode = methodes
    factoriseer = methode{1};
    [Q, R] = factoriseer(A);
    reconstructie = norm(A - Q * R, 'fro') / norm(A, 'fro');
    orthogonaliteit = norm(Q' * Q - eye(size(Q, 2)), 'fro');
    foutQ = norm(Q - QExact, 'fro');
    foutR = norm(R - RExact, 'fro') / norm(RExact, 'fro');

    fprintf('%-10s %14.3e %16.3e %14.3e %14.3e\n', ...
        func2str(factoriseer), reconstructie, orthogonaliteit, foutQ, foutR);
    assert(istriu(R), 'R is niet bovendriehoekig.');
    assert(all([reconstructie orthogonaliteit foutQ foutR] <= tolerantie), ...
        'De QR-factorisatie wijkt af van de verwachte resultaten.');
end
