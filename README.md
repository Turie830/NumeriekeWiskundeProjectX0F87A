# Practicum numerieke lineaire algebra

Pak het ZIP-bestand uit en open in MATLAB de map waarin dit bestand staat.
Laat de datasets in `src/data` staan. Voer de gewenste scripts uit in het
Command Window.

```matlab
run('src/controle_grams.m')  % Opdracht 4: controle van beide Gram-Schmidt-varianten
run('src/grafiek.m')         % Opdracht 6: QR-diagonalen voor data1.mat
run('src/drv_solve.m')       % Opdracht 7: fouten en rekentijden voor data2.mat
run('src/opdracht10.m')      % Opdracht 10: veeltermen van lage en hoge graad
run('src/drv_optimal.m')     % Opdrachten 12 en 13: vergelijking en graadkeuze
```

De scripts tonen de resultaten in het Command Window of in een figuur.
De figuren worden opgeslagen als `src/grafiek.png`, `src/opdracht10.png`
en `src/opdracht12.png`. Bij hogere graden kan MATLAB in opdracht 12
waarschuwen voor een slecht geconditioneerde fit.

Voor een rechtstreekse oproep van een functie voeg je eerst `src/util`
toe aan het zoekpad, bijvoorbeeld met `addpath('src/util')`. De proeven
zijn uitgevoerd met MATLAB R2026b.
