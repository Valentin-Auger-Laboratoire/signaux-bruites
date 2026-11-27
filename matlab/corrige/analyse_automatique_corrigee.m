% =========================================================================
% TITRE : ANALYSE_AUTOMATIQUE_CORRIGEE (novembre 2026)
%
% Description :
%   Même idée qu'analyse_automatique.m : essayer les 4 modèles et garder
%   celui qui a le meilleur R² sur les données d'origine. La différence est
%   l'ajustement de chaque modèle (estimer_modele.m), qui ne passe plus par
%   le logarithme des mesures. Indique aussi si les résidus du modèle retenu
%   ressemblent à du bruit (test des suites).
%
% Syntaxe :
%   [meilleur, res] = analyse_automatique_corrigee(x, y)
%
% Sorties :
%   meilleur : numéro du modèle retenu (1 lin, 2 log, 3 exp, 4 puissance)
%   res      : tableau de 4 structures renvoyées par estimer_modele
% =========================================================================
function [meilleur, res] = analyse_automatique_corrigee(x, y)
    noms = {'Lineaire', 'Logarithmique', 'Exponentiel', 'Puissance'};
    R2 = -Inf(1, 4);
    for t = 1:4
        try
            res(t) = estimer_modele(x, y, t);
            if isfinite(res(t).R2), R2(t) = res(t).R2; end
        catch
            res(t) = struct('p0', NaN, 'p1', NaN, 'SSE', NaN, 'R2', NaN, 'residus', [], ...
                            'dp0', NaN, 'dp1', NaN, 'sigma', NaN, 'p_suites', NaN);
        end
    end
    [~, meilleur] = max(R2);

    if nargout == 0
        for t = 1:4
            fprintf('%-14s R2 = %8.4f   p0 = %9.4f ± %.4f   p1 = %9.4f ± %.4f\n', ...
                noms{t}, res(t).R2, res(t).p0, res(t).dp0, res(t).p1, res(t).dp1);
        end
        fprintf('Modèle retenu : %s (sigma estimé = %.4f)\n', noms{meilleur}, res(meilleur).sigma);
        if res(meilleur).p_suites < 0.01
            fprintf('Attention : les résidus ont une forme (test des suites p = %.2g).\n', res(meilleur).p_suites);
        end
    end
end
