clearvars;

scriptMap = fileparts(mfilename('fullpath'));
addpath(fullfile(scriptMap, 'util'));

% data4.mat is opgeslagen als een Octave-tekstbestand.
tekst = fileread(fullfile(scriptMap, 'data', 'data4.mat'));
xBlok = regexp(tekst, '(?m)^# name: x\s+# type: matrix\s+# rows: \d+\s+# columns: 1\s+([^#]+)', 'tokens', 'once');
yBlok = regexp(tekst, '(?m)^# name: y\s+# type: matrix\s+# rows: \d+\s+# columns: 1\s+([^#]+)', 'tokens', 'once');
x = sscanf(xBlok{1}, '%f');
y = sscanf(yBlok{1}, '%f');
m = numel(x);

rooster = linspace(min(x), max(x), 1000).';
epsilonPolyfit = zeros(m - 2, 1);
epsilonQR = zeros(m - 2, 1);

% Bereken iedere fit eenmaal en vergelijk hem met de vorige graad.
[p, ~, mu] = polyfit(x, y, 1);
vorigePolyfit = polyval(p, rooster, [], mu);
vorigeQR = polyval(kkb_qr(x, y, 1), rooster);

for n = 2:m-1
    [p, ~, mu] = polyfit(x, y, n);
    waardenPolyfit = polyval(p, rooster, [], mu);
    waardenQR = polyval(kkb_qr(x, y, n), rooster);

    epsilonPolyfit(n - 1) = norm(vorigePolyfit - waardenPolyfit, 2);
    epsilonQR(n - 1) = norm(vorigeQR - waardenQR, 2);
    vorigePolyfit = waardenPolyfit;
    vorigeQR = waardenQR;
end

figuur = figure('Color', 'white');
graden = 1:m-2;
semilogy(graden, epsilonPolyfit, '-o', 'DisplayName', 'polyfit');
hold on;
semilogy(graden, epsilonQR, '--s', 'DisplayName', 'kkb\_qr');
xlabel('Graad i');
ylabel('\epsilon_i = ||F^i - F^{i+1}||_2');
grid on;
legend('Location', 'best');
exportgraphics(figuur, fullfile(scriptMap, 'opdracht12.png'), 'Resolution', 200);

% Opdracht 13: pas het stopcriterium toe op dezelfde meetpunten.
[coefficienten, optimaleGraad] = kkb_polyfit_optimal(x, y);
fprintf('Gekozen veeltermgraad: %d\n', optimaleGraad);
