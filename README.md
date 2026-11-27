# Signaux bruités : simuler un système, le bruiter, retrouver ses paramètres

**[▶ Essayer la démo en ligne](https://valentin-auger-laboratoire.github.io/portfolio/demos/signaux-bruites/)** · [Portfolio](https://valentin-auger-laboratoire.github.io/portfolio/) · [English below](#english)

![Aperçu de la démo](images/apercu.jpg)

Projet MATLAB réalisé en groupe de 4 à l'EPISEN (février–mars 2026), relu et corrigé en novembre 2026.

Un capteur ne mesure jamais la vraie valeur : il y a toujours du bruit. Le projet simule un système, lui ajoute un bruit, puis essaie de retrouver, à partir des seuls points bruités, **quel modèle** a produit les données et **avec quels paramètres**.

## Ce que fait le code (version de février 2026)

| Fichier | Rôle |
|---|---|
| `matlab/origine/simu_sys.m` | Génère le système : 1 · `y = p0·x + p1`, 2 · `y = p0·ln x + p1`, 3 · `y = p0·exp(p1·x)`, 4 · `y = p1·x^p0` |
| `matlab/origine/bruit.m` | Bruit gaussien `σ·N(0, 1)` ou uniforme `σ·U(−1, 1)`, avec son histogramme et la loi théorique |
| `matlab/origine/somme.m` | Script interactif : système + bruit, estimation des paramètres par moindres carrés, EQM, R², erreur relative, export CSV ; mode 2 = analyse d'un CSV existant |
| `matlab/origine/analyse_automatique.m` | Essaie les 4 modèles et garde celui qui a le meilleur R² |
| `matlab/origine/ihm_code.m` | Code de l'interface App Designer (onglets Système, Bruit, Système + bruit, Extraction ; import et export CSV, export PDF) |

Le fichier `.mlapp` d'origine n'est pas publié : il contient des images décoratives et la liste des membres du groupe. Son code est publié dans `ihm_code.m`, sans ces éléments, pour lecture.

## Vérification en 2026

En reprenant le projet, j'ai trouvé plusieurs défauts. Ils ne se voient pas sur un signal peu bruité, mais faussent complètement le résultat dès que le bruit augmente.

1. **Exponentielle et puissance ajustées sur le logarithme.** `polyfit` sur `log(y)` minimise l'erreur sur le logarithme, pas sur les mesures : les paramètres sont biaisés dès qu'il y a du bruit.
2. **Valeurs négatives remplacées par 0,0001.** Pour pouvoir prendre le logarithme, les mesures ≤ 0 étaient remplacées par 0,0001 (log = −9,2) : quelques points suffisent à tordre la droite.
3. **Le mauvais modèle gagnait.** À cause des deux points précédents, l'analyse automatique choisissait souvent la droite ou le logarithme au lieu de l'exponentielle ou de la puissance.
4. **« σ estimé » recopiait le curseur.** L'IHM affichait l'écart-type réglé, pas une estimation tirée des données.
5. **« b0 ± Δb0 » sans Δ.** Les champs prévus pour l'incertitude n'affichaient que la valeur.
6. **Le bruit affiché n'était pas celui ajouté.** `bruit.m` était appelé une deuxième fois pour le graphique, donc avec un autre tirage. Les curseurs « nombre de points », « min » et « max » de l'IHM ne changeaient rien (x fixé de 0,1 à 10 sur 200 points).
7. **Bruit non centré.** Le curseur « moyenne » décale le signal ; ce décalage est absorbé par le modèle sans que rien ne le signale.

### Corrections (`matlab/corrige/`)

- `estimer_modele.m` : linéaire et logarithme par régression linéaire exacte ; exponentielle et puissance par **moindres carrés non linéaires (Levenberg-Marquardt, écrit à la main, aucune boîte à outils)** sur les mesures elles-mêmes, en partant de l'estimation linéarisée calculée sur les seuls points positifs. Donne aussi l'**intervalle de confiance à 95 %** de p0 et p1 (loi de Student, jacobien au point estimé), l'**écart-type du bruit estimé** `σ = √(SSE / (n − 2))` et un **test des suites** sur le signe des résidus (des résidus qui ont une forme signalent un mauvais modèle).
- `analyse_automatique_corrigee.m` : même critère (meilleur R² sur les données d'origine), avec les modèles bien ajustés.
- `comparaison.m` : refait 200 fois la même expérience et compare les deux méthodes.

Résultat de `comparaison.m` (exponentielle décroissante `y = 5·exp(−0,4·x)`, σ = 0,5, 200 points, 200 tirages, GNU Octave 8.4) :

| | biais p0 | biais p1 | écart-type p1 | bon modèle reconnu | couverture IC 95 % (p0 / p1) |
|---|---|---|---|---|---|
| Méthode d'origine | 3,822 | −0,320 | 0,0687 | 0 % | — |
| Méthode corrigée | −0,013 | 0,001 | 0,0179 | 99 % | 95 % / 94 % |

## Tests

- **MATLAB / Octave** : `tests/test_corrige.m`, 26 vérifications (formules, bruit, paramètres retrouvés sans bruit, mêmes résultats que la démo web à 10⁻⁸ près sur 6 jeux de données). Exécutés avec GNU Octave 8.4 :
  ```
  octave --no-gui --eval "run('tests/test_corrige.m')"
  ```
  Les fichiers d'origine n'ont pas été relancés dans MATLAB en 2026 ; `analyse_automatique.m` utilise `table`, qui n'existe pas dans Octave.
- **Démo web** : `demo/tests/test.js`, 74 vérifications (`node demo/tests/test.js`), dont l'absence de biais et la couverture de 95 % des intervalles sur des milliers de tirages.

## Démo web

`demo/` contient une copie de la [démo en ligne](https://valentin-auger-laboratoire.github.io/portfolio/demos/signaux-bruites/). La « version d'origine » y reprend exactement les calculs de nos fichiers MATLAB. La « version corrigée » applique les corrections ci-dessus, avec les deux méthodes côte à côte, 200 tirages de Monte-Carlo, l'import et l'export CSV au format de l'IHM.

Données simulées uniquement.

---

<a id="english"></a>
## English

**[▶ Try the online demo](https://valentin-auger-laboratoire.github.io/portfolio/demos/signaux-bruites/)** · [Portfolio](https://valentin-auger-laboratoire.github.io/portfolio/)

MATLAB group project (4 students, EPISEN, February–March 2026), reviewed and fixed in November 2026.

The project simulates a system (linear, logarithmic, exponential or power), adds Gaussian or uniform noise, then tries to recover, from the noisy points alone, which model produced the data and with which parameters. It comes with an App Designer interface (system, noise, extraction, CSV import and export, PDF export).

**Review in 2026.**
1. The exponential and power models were fitted on the logarithm of the data, which biases the parameters as soon as there is noise.
2. Measurements ≤ 0 were replaced by 0.0001 before taking the logarithm.
3. As a result, the automatic analysis often picked the wrong model.
4. The GUI's "estimated σ" only copied the slider value.
5. The "± Δ" fields had no uncertainty.
6. The displayed noise was a different draw from the added one.
7. A non-zero-mean noise was silently absorbed by the model.

**Fixes** (`matlab/corrige/`):
- non-linear least squares (hand-written Levenberg-Marquardt) on the measurements themselves;
- 95% confidence intervals;
- noise σ estimated from the residuals;
- a runs test on the residuals.

Over 200 draws of a noisy decreasing exponential, the original method finds the right model in 0% of cases, the corrected one in 99%, with no bias and 95% interval coverage.

**Tests:**
- `tests/test_corrige.m`: 26 checks, run with GNU Octave 8.4, same results as the web demo to 10⁻⁸;
- `demo/tests/test.js`: 74 checks.

The original `.mlapp` file is not published (decorative images and the list of group members); its code is in `matlab/origine/ihm_code.m`. Simulated data only.
