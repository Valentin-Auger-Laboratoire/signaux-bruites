% =========================================================================
% TITRE : COMPARAISON : méthode d'origine contre méthode corrigée
%
% Refait 200 fois la même expérience (exponentielle décroissante
% y = 5·exp(-0,4·x), bruit gaussien σ = 0,5, 200 points de 0,1 à 10) et
% compare, pour les deux méthodes : biais, écart-type, part des tirages où
% le bon modèle est reconnu, couverture des intervalles à 95 %.
%
% Lancer depuis le dossier matlab/ :   >> addpath origine corrige ; comparaison
% =========================================================================
p0 = 5; p1 = -0.4; sigma = 0.5; n = 200; N = 200;
x = linspace(0.1, 10, n);
rand('seed', 1); randn('seed', 1);                 % tirages reproductibles

est_o = zeros(N, 2); est_c = zeros(N, 2);
bon_o = 0; bon_c = 0; couv = [0 0];
for k = 1:N
    y = simu_sys(x, 3, p0, p1) + sigma*randn(1, n);

    % méthode d'origine (même calcul que somme.m et analyse_automatique.m)
    yc = y; yc(yc <= 0) = 1e-4;
    p = polyfit(x, log(yc), 1);
    est_o(k, :) = [exp(p(2)), p(1)];
    R2o = zeros(1, 4);
    for t = 1:4
        switch t
            case 1, q = polyfit(x, y, 1); a = q(1); b = q(2);
            case 2, q = polyfit(log(x), y, 1); a = q(1); b = q(2);
            case 3, q = polyfit(x, log(yc), 1); b = q(1); a = exp(q(2));
            case 4, q = polyfit(log(x), log(yc), 1); a = q(1); b = exp(q(2));
        end
        yf = simu_sys(x, t, a, b);
        R2o(t) = 1 - sum((y - yf).^2)/sum((y - mean(y)).^2);
    end
    [~, mo] = max(R2o); bon_o = bon_o + (mo == 3);

    % méthode corrigée
    r = estimer_modele(x, y, 3);
    est_c(k, :) = [r.p0, r.p1];
    couv = couv + [abs(r.p0 - p0) <= r.dp0, abs(r.p1 - p1) <= r.dp1];
    mc = analyse_automatique_corrigee(x, y); bon_c = bon_c + (mc == 3);
end

fprintf('\nVrai système : p0 = %g, p1 = %g, sigma = %g, %d tirages\n\n', p0, p1, sigma, N);
fprintf('                     biais p0   biais p1   écart-type p1   bon modèle   couverture IC 95 %%\n');
fprintf('Méthode d''origine  %9.3f  %9.3f   %10.4f      %5.0f %%          -\n', ...
    mean(est_o(:,1)) - p0, mean(est_o(:,2)) - p1, std(est_o(:,2)), 100*bon_o/N);
fprintf('Méthode corrigée   %9.3f  %9.3f   %10.4f      %5.0f %%      %3.0f %% / %3.0f %%\n', ...
    mean(est_c(:,1)) - p0, mean(est_c(:,2)) - p1, std(est_c(:,2)), 100*bon_c/N, 100*couv/N);
