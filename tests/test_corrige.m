% =========================================================================
% Tests des fonctions MATLAB (originales et corrigées)
% Lancer depuis la racine du dépôt :
%   octave --no-gui --eval "run('tests/test_corrige.m')"     (GNU Octave)
%   >> run('tests/test_corrige.m')                            (MATLAB)
% =========================================================================
racine = fileparts(fileparts(mfilename('fullpath')));
addpath(fullfile(racine, 'matlab', 'origine'), fullfile(racine, 'matlab', 'corrige'));
nb = 0; echecs = 0;

% --- simu_sys.m : les 4 formules ---
tests = {
  abs(simu_sys(2, 1, 3, 6) - 12) < 1e-12,              'linéaire'
  abs(simu_sys(exp(1), 2, 2, 1) - 3) < 1e-12,          'logarithme'
  abs(simu_sys(1, 3, 5, -0.4) - 5*exp(-0.4)) < 1e-12,  'exponentielle'
  abs(simu_sys(4, 4, 0.5, 3) - 6) < 1e-12,             'puissance'
  abs(simu_sys(0, 2, 1, 0) - log(1e-6)) < 1e-9,        'x = 0 remplacé par 1e-6'
};

% --- bruit.m : écart-type et bornes ---
randn('seed', 3); rand('seed', 3);
b = bruit(100000, 0.7, 1); u = bruit(100000, 0.7, 2);
tests(end+1, :) = {abs(std(b) - 0.7) < 0.01, 'bruit gaussien : écart-type'};
tests(end+1, :) = {all(abs(u) <= 0.7) && abs(std(u) - 0.7/sqrt(3)) < 0.01, 'bruit uniforme : bornes et σ/√3'};

% --- estimer_modele.m : paramètres exacts sans bruit ---
x = linspace(0.1, 10, 200);
cas = [1 3 6; 2 2 1; 3 5 -0.4; 3 1 0.3; 4 1.5 2; 4 -0.5 4];
for k = 1:size(cas, 1)
    r = estimer_modele(x, simu_sys(x, cas(k,1), cas(k,2), cas(k,3)), cas(k,1));
    tests(end+1, :) = {abs(r.p0 - cas(k,2)) < 1e-7 && abs(r.p1 - cas(k,3)) < 1e-7, sprintf('sans bruit, modèle %d', cas(k,1))};
end

% --- mêmes résultats que la démo web (données et résultats exportés par signaux.js) ---
A = dlmread(fullfile(racine, 'tests', 'donnees', 'attendu.csv'), ',', 1, 0);
for k = 1:size(A, 1)
    D = dlmread(fullfile(racine, 'tests', 'donnees', sprintf('cas%d.csv', A(k,1))), ',', 1, 0);
    r = estimer_modele(D(:,1)', D(:,2)', A(k,2));
    ecart = max(abs([r.p0 r.p1 r.dp0 r.dp1 r.sigma r.R2] - A(k, 3:8)) ./ max(1, abs(A(k, 3:8))));
    tests(end+1, :) = {ecart < 1e-8, sprintf('cas %d = démo web (écart %.1e)', A(k,1), ecart)};
    m = analyse_automatique_corrigee(D(:,1)', D(:,2)');
    tests(end+1, :) = {m == A(k,9), sprintf('cas %d : même modèle retenu que la démo', A(k,1))};
end

% --- quantile de Student (valeurs de table) ---
r = estimer_modele(1:12, 2*(1:12) + [0.1 -0.2 0.05 0.3 -0.1 0 0.2 -0.3 0.1 -0.05 0.15 -0.25], 1);
s = r.sigma; X = 1:12; sxx = sum((X - mean(X)).^2);
tests(end+1, :) = {abs(r.dp0 - 2.228138852*s/sqrt(sxx)) < 1e-6, 'IC de la pente = t(0,975 ; 10)·σ/√Sxx'};

% --- bilan ---
for k = 1:size(tests, 1)
    nb = nb + 1;
    if ~tests{k, 1}, echecs = echecs + 1; fprintf('ÉCHEC : %s\n', tests{k, 2}); end
end
fprintf('%d / %d vérifications réussies\n', nb - echecs, nb);
if echecs, error('tests en échec'); end
