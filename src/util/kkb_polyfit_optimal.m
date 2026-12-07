function [c, n] = kkb_polyfit_optimal(x, y)
tolerantie = 1e-13;

% bepaal maximale graad op basis van het aantal verschillende x-waarden
maxGraad = numel(unique(x)) - 1;
rooster = linspace(min(x), max(x), 1000).';

% begin bij graad 1 als er minstens twee verschillende x-waarden zijn
n = min(1, maxGraad);
c = polyfit(x, y, n);
vorigeWaarden = polyval(c, rooster);

for graad = n + 1:maxGraad
    nieuweC = polyfit(x, y, graad);
    nieuweWaarden = polyval(nieuweC, rooster);

    % vergelijk de twee opeenvolgende veeltermen
    verschil = norm(nieuweWaarden - vorigeWaarden, 2);

    % behoud de vorige graad als de relatieve verandering klein genoeg is
    if verschil <= tolerantie * norm(vorigeWaarden, 2)
        return
    end

    n = graad;
    c = nieuweC;
    vorigeWaarden = nieuweWaarden;
end
end