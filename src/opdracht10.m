clearvars;

scriptMap = fileparts(mfilename('fullpath'));
data = load(fullfile(scriptMap, 'data', 'data3.mat'));
x = data.x(:);
y = data.y(:);

% Vergelijk een rechte met de interpolerende veelterm.
graden = [1, numel(x) - 1];
xPlot = linspace(min(x), max(x), 2001);

figuur = figure();
tiledlayout(figuur, 1, 2);

for graad = graden
    % Centreer en schaal x voor de berekening en evaluatie.
    [p, ~, mu] = polyfit(x, y, graad);
    yPlot = polyval(p, xPlot, [], mu);

    as = nexttile;
    plot(as, xPlot, yPlot, 'LineWidth', 1.5, 'DisplayName', 'Veelterm');
    hold(as, 'on');
    plot(as, x, y, 'ko', 'MarkerFaceColor', 'k', 'DisplayName', 'Meetpunten');
    title(as, sprintf('Graad %d', graad));
    xlabel(as, 'x');
    ylabel(as, 'y');
    xlim(as, [min(x), max(x)]);
    grid(as, 'on');
    legend(as);
end

figuurPad = fullfile(scriptMap, 'opdracht10.png');
exportgraphics(figuur, figuurPad, 'Resolution', 200);
