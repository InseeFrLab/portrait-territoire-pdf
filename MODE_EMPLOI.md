# Mode d'emploi : retoucher le portrait de territoire

Ce document explique comment la page est construite, où modifier quoi, comment tester une modification et comment changer la version d'une bibliothèque. Il complète le README, qui présente le projet.

## 1. Comment la page fonctionne

La page est un document Quarto (`index.qmd`) publié par GitHub Pages. Elle travaille en deux temps.

**Au rendu, sur GitHub (R).** Le chunk `donnees-page` prépare une fois pour toutes ce dont le navigateur a besoin, et le lui transmet par `ojs_define()` :

- la liste des types de territoire proposés (`niveaux`) et la liste des territoires (`territoires`), tirées de la table d'appartenance `data/tag_AAAA.rds` ;
- la correspondance entre les données du portrait et les DS Melodi (`config/correspondance_ds.csv`) ;
- le code Typst du PDF (`typst/portrait.typ`), la configuration de Cartofine (`config/configuration_cartofine.js`), la mer (`data/mer.gpkg`), les polices (`fonts/`) et les pictogrammes (`img/`).

**Dans le navigateur de l'utilisateur (JavaScript).** Pour chaque aperçu ou PDF, la page :

1. lit les données à l'API Melodi (une requête par DS, pour le territoire, sa zone de comparaison et la France métropolitaine) ;
2. dessine en même temps la carte avec MapLibre (contour IGN, carreaux, ombre, fond), puis en fait une image ;
3. calcule les valeurs et dessine les graphiques avec Observable Plot ;
4. compile le PDF avec typst.ts, le compilateur Typst qui tourne dans le navigateur.

Aucun serveur ne fabrique le PDF : tout se passe dans le navigateur.

## 2. Où se trouve quoi

### Les fichiers

| Fichier | Rôle | Quand le modifier |
|---|---|---|
| `index.qmd` | La page : choix, aperçu, lecture des données, calculs, graphiques, carte, fabrication du PDF | Presque toutes les retouches |
| `typst/portrait.typ` | La mise en page du PDF (blocs, textes fixes, sources, tailles) | Retouches de mise en page ou de textes du PDF |
| `config/correspondance_ds.csv` | Les données lues dans Melodi : une ligne par mesure | Ajouter, retirer ou changer une donnée |
| `data/tag_AAAA.rds` | Table d'appartenance géographique du millésime AAAA | Nouvelle géographie : relancer `data-raw/tag.R` |
| `config/configuration_cartofine.js` | Copie de la configuration de Cartofine (indicateurs, couleurs, fonds) | Ne pas la modifier : relancer `data-raw/creer_configuration_cartofine.R` |
| `data/mer.gpkg` | La mer autour de la France, pour le fond IGN | Seulement si les contours des départements changent : relancer `data-raw/creer_mer.R` |
| `fonts/` | Les polices Open Sans, données à Typst | Rarement |
| `img/` | Les pictogrammes SVG du PDF et les logos du bandeau (Insee et GitHub) | Ajouter ou changer un pictogramme |
| `_quarto.yml`, `.github/workflows/publier.yml` | Rendu de la page et publication | Rarement |

### Les chunks de `index.qmd`, dans l'ordre

Chaque chunk a un titre caché qui apparaît dans le plan (Outline) de RStudio.

| Chunk | Contenu |
|---|---|
| `donnees-page` (R) | Données transmises à la page ; `millesime_tag` force un millésime de la table d'appartenance ; `niveaux` définit les types de territoire proposés |
| `choix-territoire`, `choix-carte`, `choix-format`, `bouton-pdf` | La bande de choix à gauche et le bouton |
| `generation-pdf` | Fabrication du PDF au clic et message sous le bouton |
| `apercu-page`, `mise-a-jour-apercu` | L'aperçu à droite, refait une seconde après le dernier changement (`delai_apercu_ms`) |
| `logo-bandeau` | Les logos du bandeau, Insee et GitHub, lus dans `img/` |
| `fabrication-pdf` | `fabriquer_pdf` : enchaîne lecture, carte, calculs et compilation ; nom du fichier PDF |
| `typst` | Chargement de typst.ts et de la bibliothèque des QR codes |
| `outils` | Petites fonctions communes (nombres, accords, QR code, nom de fichier…) |
| `composants-page` | Composants de la bande de choix : recherche du territoire, menus, curseur, formats |
| `lecture-donnees` | Lecture des DS Melodi (`lister_zones`, `lire_ds`, `lire_dossier`) |
| `graphiques` | Les quatre graphiques Plot (pyramide, naissances et décès, professions, emplois) |
| `carte-bibliotheques` | Chargement de MapLibre et des outils des carreaux, adresse des carreaux (`tiles_url`), lecture de la configuration de Cartofine |
| `carte-reglages` | Tous les réglages de la carte : taille, résolution, zooms, lissage, hachures, classes, ombre, traits, fonds, couches IGN |
| `carte-outils` | Fonctions de la carte : contours IGN, cadrage, lecture et lissage des carreaux, classes, hachures des carreaux imputés, ombre |
| `carte-dessin` | `dessiner_carte` et `legende_carte` |
| `preparation-portrait` | `preparer_portrait` : tous les calculs, bloc par bloc |

## 3. Tester une modification

La page se teste sur GitHub Pages, avec ce qui est poussé :

1. pousser la modification sur la branche `main` ;
2. attendre la fin de la publication (quelques minutes, à suivre dans l'onglet *Actions* du dépôt) ;
3. recharger la page avec Ctrl+Maj+R, pour ne pas garder l'ancienne version en mémoire ;
4. ouvrir la console du navigateur (F12) pour voir les erreurs éventuelles.

Le rendu dans RStudio (Render) sert surtout à vérifier que le chunk R tourne.

### Liste de contrôle

| Cas | Ce qu'il vérifie |
|---|---|
| Nantes (44109) | Portrait de deux pages ; en tête du bloc Carte, l'interrupteur « Zoom sur l'intercommunalité plutôt que la commune » et la ligne « Nantes Métropole · 24 communes » |
| Pornic (44131) | Commune moyenne, deux pages |
| Saint-Juéry (81257) | Portrait d'une page (moins de 2 000 habitants) |
| L'Île-d'Yeu (85113) | Commune sans intercommunalité : « Pas d'intercommunalité » dans le bloc Carte, pas d'interrupteur |
| Une région | Limites des départements en gris sur la carte |
| La France | Pas d'ombre autour du territoire, pas de zone de comparaison |
| Une zone d'emploi | « Pas de carte pour ce type de territoire » |
| Formats A4 et A0 | Taille de la carte et des textes |
| Lissage, fond OpenStreetMap | Options de la carte |

Pour prouver qu'une modification ne change pas le PDF, fabriquer le même PDF avant et après, avec exactement les mêmes choix, et comparer les pages en image au pixel.

## 4. Les retouches courantes

### Changer un texte, une source ou la mise en page du PDF

Tout est dans `typst/portrait.typ`. Les positions et les tailles sont en points sur le format A0 ; le facteur `k` les ramène au format choisi. Les hauteurs des blocs sont définies une seule fois sous la grille (`hauteur-population`, `hauteur-naissances`…).

### Changer un calcul

Les calculs sont dans `preparer_portrait` (chunk `preparation-portrait`), bloc par bloc. Chaque valeur transmise à Typst porte le nom de la variable Typst qui la reçoit :

- dans `index.qmd` : `valeurs["part-voiture"] = …` ;
- dans `portrait.typ` : `#let part-voiture = valeurs.at("part-voiture", default: none)`.

Les graphiques suivent le même principe : `graphiques["tmp/pcs.svg"]` dans la page, `image-fichier("tmp/pcs.svg", …)` dans Typst.

### Ajouter ou changer une donnée Melodi

1. Ajouter une ligne dans `config/correspondance_ds.csv` : `ID_TAB` (le tableau du portrait), `TAB_MEASURE` (la mesure), `DS` (le jeu de données Melodi) et `filtres` (une modalité par dimension, sous la forme `DIMENSION=MODALITE&…`). Une ligne correspond à une seule combinaison de modalités.
2. Utiliser la nouvelle mesure dans `preparer_portrait`, puis l'afficher dans `portrait.typ`.

La page fait une requête par DS : 13 aujourd'hui. Melodi accepte 20 requêtes par seconde : un portrait reste en dessous, mais ajouter un DS rapproche de cette limite. Mieux vaut ajouter une mesure à un DS déjà lu. Les données lues sont gardées en mémoire par territoire jusqu'au rechargement de la page.

Selon les DS, Melodi écrit ou non les lignes à zéro (DS_SIDE_CREA_COM les écrit, DS_BPE non) : le calcul doit prévoir qu'une ligne absente vaut zéro.

### Passer à une nouvelle géographie

1. Dans `data-raw/tag.R`, changer `millesime_geo` (celui de la géographie des données de Melodi), puis lancer le script : il enregistre `data/tag_AAAA.rds`.
2. La page prend automatiquement la table la plus récente. Pour en forcer une autre (pour un test), donner son année à `millesime_tag` dans le chunk `donnees-page`.

Les contours de la carte viennent du service de l'IGN (ADMIN EXPRESS, dernière version). Un territoire créé ou modifié récemment peut ne pas encore y figurer : le PDF affiche alors « Pas de contour pour ce territoire ».

### Ajouter un type de territoire

- Dans `donnees-page`, ajouter une ligne au tableau `niveaux` (code et nom), à sa place dans l'ordre de la recherche.
- Dans `preparer_portrait`, ajouter sa fin de phrase du pied de page (`textes_pied`).
- Pour avoir une carte, ajouter sa couche ADMIN EXPRESS dans `couches_ign` (chunk `carte-reglages`).
- Si sa zone de comparaison n'est pas la France, l'indiquer dans `lister_zones` (chunk `lecture-donnees`).

### Retoucher la carte

Tous les réglages sont dans `carte-reglages`, chacun défini une seule fois et commenté : taille de la carte et de l'image selon le format, marge, zooms des carreaux, rayon de lissage, hachures des carreaux imputés (`seuil_trois_traits_px`, `epaisseur_hachures_px`, `opacite_hachures`), nombre de classes (`nb_classes_max`) et arrondi de leurs bornes (`chiffres_bornes`), ombre, traits du contour et des limites, unités retirées du titre (`unites_titre_carte`), fonds de carte (`fonds_carte`), couches IGN (`couches_ign`).

Les indicateurs et leurs couleurs viennent de `config/configuration_cartofine.js`, la configuration de Cartofine, utilisée telle quelle. Pour suivre une nouvelle version de Cartofine, relancer `data-raw/creer_configuration_cartofine.R` : il télécharge le fichier sur insee.fr et signale ce qui manquerait à la page. Les fichiers de carreaux sont lus à l'adresse `tiles_url` (chunk `carte-bibliotheques`).

Les carreaux imputés (valeur estimée pour préserver la confidentialité) sont hachurés. Chaque carreau porte ses propres traits, parallèles à sa diagonale descendante : un seul, la diagonale, quand le carreau fait moins de `seuil_trois_traits_px` pixels de large sur la carte, trois au-delà. Les traits sont noirs, à demi transparents, et suivent l'opacité choisie pour les carreaux. La population et les cartes lissées ne sont jamais hachurées.

Les classes, elles, ne sont pas celles de Cartofine, communes à toute la France : elles sont calculées pour chaque carte, sur tous les carreaux visibles, lissés s'il le faut, par la méthode de Fisher-Jenks (la même que le style `fisher` de `classInt` dans R). La carte a `nb_classes_max` classes au plus, moins si les valeurs ne suffisent pas. Chaque borne est la plus petite valeur de sa classe, arrondie à l'entier pour une part en %, sinon à `chiffres_bornes` chiffres significatifs. Les couleurs sont prises dans la palette de Cartofine, de la plus claire à la plus foncée. Une carte sans aucune valeur garde les classes de Cartofine.

### Ajouter ou changer un pictogramme

Déposer le SVG dans `img/` : la page lit tous les SVG de ce dossier. Dans `portrait.typ`, `picto("img/nom.svg", …)` le place en remplaçant son bleu d'origine `#042F80` par le bleu de la charte.

## 5. Les versions figées

Les bibliothèques sont chargées depuis jsdelivr à une version fixée : le PDF reste identique tant qu'on ne change pas ces numéros. Toutes sont dans `index.qmd`.

| Bibliothèque | Rôle | Variable | Version | Chunk |
|---|---|---|---|---|
| typst.ts | Compile le PDF dans le navigateur (embarque Typst 0.14.2) | `version_typst` | 0.7.0 | `typst` |
| qrcode-generator | Calcule les QR codes | `version_qrcode` | 1.4.4 | `typst` |
| MapLibre GL | Dessine la carte | `version_maplibre` | 5.24.0 | `carte-bibliotheques` |
| pmtiles | Lit les fichiers de carreaux | `version_pmtiles` | 4.4.1 | `carte-bibliotheques` |
| @mapbox/vector-tile | Décode les carreaux | `version_vector_tile` | 2.0.4 | `carte-bibliotheques` |
| pbf | Décode les carreaux | `version_pbf` | 4.0.1 | `carte-bibliotheques` |
| proj4 | Passe les carreaux en degrés | `version_proj4` | 2.23.0 | `carte-bibliotheques` |

Ne sont pas figés :

- **Observable Plot et d3**, fournis par Quarto : ils changent avec la version de Quarto, la dernière publiée, installée à chaque publication par `.github/workflows/publier.yml` ;
- **les services en ligne** : API Melodi, contours IGN (ADMIN EXPRESS, dernière version), style du Plan IGN et du fond OpenStreetMap, fichiers de carreaux.

Chaque publication écrit dans son journal les versions de Quarto, de R, des packages R lus au rendu et des bibliothèques de `sf` (dont GDAL) : onglet *Actions* du dépôt, job `rendu`, étape « Écrit les versions des outils du rendu ». En cas de problème après un push, comparer ce journal avec celui de la publication précédente pour voir ce qui a changé.

### Changer une version

1. Changer le numéro dans la variable (un seul endroit).
2. Pousser, attendre la publication, recharger avec Ctrl+Maj+R.
3. Passer la liste de contrôle (partie 3) et regarder la console.
4. Comparer au pixel un PDF fait avant et après, avec les mêmes choix.
5. En cas de problème, remettre l'ancien numéro.

Points d'attention :

- **typst.ts** : chaque version embarque une version de Typst, encore en 0.x, qui change une partie du langage. `portrait.typ` peut devoir être adapté. La version de Typst se lit dans la console, au chargement de l'aperçu (ligne « PDF … [1.7 - / Typst 0.14.2] »).
- **MapLibre** : une version majeure peut changer des options utilisées par la carte (`canvasContextAttributes`, `maxCanvasSize`, `addProtocol`).

## 6. Ce qui peut mal tourner

| Ce qu'on voit | Cause probable |
|---|---|
| « limite de l'API Melodi atteinte (20 demandes par seconde) » | Trop de demandes en même temps : réessayer quelques secondes plus tard |
| « l'API Melodi n'a pas répondu pour … » | Melodi indisponible, ou DS renommé ou supprimé |
| « Échec : … incomplet », « … absent », « … vide » | Une donnée attendue manque dans Melodi pour ce territoire ; le message nomme le bloc |
| « Carte non disponible » dans le PDF | Un service n'a pas répondu (IGN, fond, carreaux) : réessayer |
| « Pas de contour pour ce territoire » | Code absent d'ADMIN EXPRESS (territoire modifié récemment) |
| La page ne s'affiche plus ou le bouton ne fait rien | jsdelivr inaccessible, ou erreur dans un chunk : regarder la console |
| « Contenu trop long pour sa zone » ou « Nom du territoire trop long » | Un texte ne tient pas dans son bloc Typst |

Dans la console, la carte signale par « Carte : … » les anomalies qui ne l'arrêtent pas : couches d'eau absentes du style, mer hors couverture non colorée, couche des noms introuvable, limites intérieures non tracées, ombre non dessinée. Son échec éventuel apparaît en rouge, avec l'étape en cause.

Les messages « WebGL context was lost » sont normaux : la page libère la carte graphique après chaque carte.
