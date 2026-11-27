% =========================================================================
% TITRE : ESTIMER_MODELE : estimation corrigée (novembre 2026)
%
% Description :
%   Estime p0 et p1 du modèle type_fct (mêmes formules que simu_sys.m) à
%   partir de mesures bruitées, en minimisant l'écart aux MESURES elles-mêmes :
%     - linéaire et logarithme : régression linéaire exacte ;
%     - exponentielle et puissance : moindres carrés non linéaires
%       (Levenberg-Marquardt écrit à la main, aucune boîte à outils),
%       en partant de l'estimation linéarisée calculée sur les seuls y > 0
%       (plus de remplacement des valeurs négatives par 0,0001).
%   Donne aussi l'incertitude : intervalle de confiance à 95 % sur p0 et p1,
%   écart-type du bruit estimé à partir des résidus, R² et test des suites.
%
% Syntaxe :
%   r = estimer_modele(x, y, type_fct)
%
% Sortie (structure) :
%   r.p0, r.p1     : paramètres estimés
%   r.dp0, r.dp1   : demi-largeurs des intervalles de confiance à 95 %
%   r.sigma        : écart-type du bruit estimé, sqrt(SSE / (n - 2))
%   r.R2, r.SSE    : qualité de l'ajustement (sur les données d'origine)
%   r.residus      : y - modèle estimé
%   r.p_suites     : p-valeur du test des suites sur le signe des résidus
%                    (petite = les résidus ont une forme, le modèle ne convient pas)
%
% Testé avec GNU Octave 8.4 (tests/test_corrige.m) ; même résultat que la
% démo web à 1e-8 près.
% =========================================================================
function r = estimer_modele(x, y, type_fct)
    x = x(:)'; y = y(:)';
    n = numel(x);

    % 1) Point de départ
    [p0, p1] = depart(x, y, type_fct);

    % 2) Ajustement sur les mesures
    if type_fct >= 3
        [p0, p1] = levenberg_marquardt(x, y, type_fct, p0, p1);
    end

    % 3) Qualité et incertitude
    y_est = simu_sys(x, type_fct, p0, p1);
    res = y - y_est;
    SSE = sum(res.^2);
    SST = sum((y - mean(y)).^2);
    r.p0 = p0; r.p1 = p1;
    r.SSE = SSE; r.R2 = 1 - SSE/SST;
    r.residus = res;
    r.dp0 = NaN; r.dp1 = NaN; r.sigma = NaN;
    if n > 2
        r.sigma = sqrt(SSE/(n-2));
        J = jacobien(x, type_fct, p0, p1);
        C = r.sigma^2 * inv(J'*J);            % covariance approchée des paramètres
        t = quantile_student(0.975, n-2);
        r.dp0 = t*sqrt(C(1,1));
        r.dp1 = t*sqrt(C(2,2));
    end
    r.p_suites = test_suites(res);
end

% ---------------------------------------------------------------------------
function [p0, p1] = depart(x, y, type_fct)
    switch type_fct
        case 1, p = polyfit(x, y, 1); p0 = p(1); p1 = p(2);
        case 2, p = polyfit(log(x), y, 1); p0 = p(1); p1 = p(2);
        otherwise
            k = y > 0;                             % seulement les points positifs
            if sum(k) >= 2
                if type_fct == 3
                    p = polyfit(x(k), log(y(k)), 1); p1 = p(1); p0 = exp(p(2));
                else
                    p = polyfit(log(x(k)), log(y(k)), 1); p0 = p(1); p1 = exp(p(2));
                end
            elseif type_fct == 3
                p0 = max(mean(y), 1e-3); p1 = 0;
            else
                p0 = 1; p1 = max(mean(y), 1e-3);
            end
    end
end

% ---------------------------------------------------------------------------
function J = jacobien(x, type_fct, p0, p1)
    x(x <= 0) = 1e-6;
    switch type_fct
        case 1, J = [x', ones(numel(x),1)];
        case 2, J = [log(x'), ones(numel(x),1)];
        case 3, e = exp(p1*x'); J = [e, p0*x'.*e];
        case 4, w = x'.^p0; J = [p1*w.*log(x'), w];
    end
end

% ---------------------------------------------------------------------------
function [p0, p1] = levenberg_marquardt(x, y, type_fct, p0, p1)
    lambda = 1e-3;
    cout = sum((y - simu_sys(x, type_fct, p0, p1)).^2);
    if ~isfinite(cout), cout = Inf; end
    for iter = 1:300
        J = jacobien(x, type_fct, p0, p1);
        res = (y - simu_sys(x, type_fct, p0, p1))';
        A = J'*J; g = J'*res;
        progres = false;
        for essai = 1:30
            d = (A + lambda*diag(diag(A))) \ g;
            q0 = p0 + d(1); q1 = p1 + d(2);
            c2 = sum((y - simu_sys(x, type_fct, q0, q1)).^2);
            if isfinite(c2) && c2 < cout
                gain = (cout - c2)/max(cout, realmin);
                p0 = q0; p1 = q1; cout = c2;
                lambda = max(lambda/10, 1e-12); progres = true;
                break
            end
            lambda = lambda*10;
        end
        if ~progres || gain < 1e-13, break, end
    end
end

% ---------------------------------------------------------------------------
% quantile de la loi de Student par dichotomie (betainc : MATLAB de base)
function t = quantile_student(p, nu)
    lo = 0; hi = 1000;
    for k = 1:200
        m = (lo + hi)/2;
        F = 1 - 0.5*betainc(nu/(nu + m^2), nu/2, 0.5);
        if F < p, lo = m; else, hi = m; end
    end
    t = (lo + hi)/2;
end

% ---------------------------------------------------------------------------
% test des suites de Wald-Wolfowitz sur le signe des résidus
function p = test_suites(res)
    s = res(res ~= 0) > 0;
    n1 = sum(s); n2 = numel(s) - n1;
    if n1 < 2 || n2 < 2, p = NaN; return, end
    suites = 1 + sum(s(2:end) ~= s(1:end-1));
    n = n1 + n2;
    mu = 2*n1*n2/n + 1;
    v = 2*n1*n2*(2*n1*n2 - n)/(n^2*(n-1));
    z = (suites - mu)/sqrt(v);
    p = erfc(abs(z)/sqrt(2));
end
