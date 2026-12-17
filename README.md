<img width="993" height="324" alt="image" src="https://github.com/user-attachments/assets/76da42d1-0a7e-4c02-9e41-7133a22a3260" /># Portrait de territoire imprimable

🚀 [Lien vers l'outil](https://inseefrlab.github.io/portrait-territoire-pdf/)

![](img/exemple.png)

Ce projet permet de produire en PDF un ou des portraits du **territoire de son choix**
(une commune, une intercommunalité, un département, etc.), en vue d'une impression format A4 à A0. 

Un portrait tient sur une ou deux pages en fonction de la taille du territoire choisi : 
chiffres clés, graphiques et carte, à partir des données diffusées par l'Insee sur 
[le catalogue de données Melodi](https://catalogue-donnees.insee.fr/).

Le projet repose sur [Quarto](https://quarto.org/), R et [Typst](https://typst.app/). 
Le PDF est fabriqué par le navigateur, sur une page web publiée par GitHub Pages.

Cliquer sur une ligne pour déplier son explication.

## Utiliser la page

Page : <https://inseefrlab.github.io/portrait-territoire-pdf/>

1. Chercher le territoire par son nom ou son code, dans la case « Territoire ».
2. Choisir, si besoin, les options de la carte et le format.
3. Regarder l'aperçu, à droite : il se met à jour tout seul après chaque changement.
4. Cliquer sur « Générer le PDF », puis sur le lien de téléchargement qui apparaît dessous.

<details>
<summary>Les territoires proposés</summary>

Communes, arrondissements municipaux, intercommunalités (EPCI), départements, régions, France, arrondissements, zones d'emploi, bassins de vie, unités urbaines et aires d'attraction des villes, d'après la table d'appartenance géographique du projet (`data/tag_AAAA.rds`, AAAA étant le millésime).

La recherche ne tient compte ni des majuscules, ni des accents, ni des tirets ; « st » vaut « saint ». Un code se trouve aussi sans son zéro de tête (« 5 » pour « 05 »).
</details>

<details>
<summary>Les options de la carte</summary>

- **Zoom sur l'intercommunalité plutôt que la commune** (communes et arrondissements municipaux seulement) : cadre la carte sur l'intercommunalité, avec ses communes en gris ;
- **Indicateur** : un indicateur carroyé de l'outil Cartofine d'insee.fr (Filosofi ou recensement de la population), la population par défaut ;
- **Fond** : Plan IGN en gris (par défaut) ou OpenStreetMap ;
- **Opacité des carreaux** : de 0 à 100 %, 80 % par défaut ;
- **Lissage des carreaux** : lisse les valeurs sur un rayon de 2 carreaux.

Les classes de la légende sont calculées pour chaque carte, à partir des carreaux visibles (méthode de Fisher-Jenks, 6 classes au plus).
</details>

<details>
<summary>Une ou deux pages</summary>

Un portrait a :

- **une page** pour un territoire de moins de 2 000 habitants, d'après sa population la plus récente ;
- **deux pages** sinon.
</details>

<details>
<summary>Le nom des PDF</summary>

Forme : `portrait_<niveau>_<code>_<nom>_<options>_<format>.pdf`

Les options n'apparaissent que si elles sont choisies : `EPCI` (carte de l'intercommunalité), `lisses` (carreaux lissés).

Exemples : `portrait_COM_44109_Nantes_A4.pdf`, `portrait_COM_44109_Nantes_EPCI_lisses_A2.pdf`.
</details>

<details>
<summary>Le navigateur à utiliser</summary>

Un navigateur récent, avec un accès à Internet. La page lit ses données et ses bibliothèques sur plusieurs sites :

- `cdn.jsdelivr.net` : les bibliothèques (compilateur Typst, graphiques, carte, QR codes) ;
- `api.insee.fr` : les données de l'API Melodi ;
- `data.geopf.fr` : les contours des territoires et le fond Plan IGN ;
- `openmaptiles.geo.data.gouv.fr` : le fond OpenStreetMap ;
- `minio.lab.sspcloud.fr` : les fichiers de carreaux (dépôt `projet-insee-didoc` du SSP Cloud).

Si un de ces sites est bloqué (réseau interne, par exemple), le portrait ou sa carte ne se fait pas.
</details>

<details>
<summary>Les limites actuelles</summary>

- Pas de carte pour les zones d'emploi, les bassins de vie, les unités urbaines et les aires d'attraction des villes : un cadre « Pas de carte pour ce type de territoire » la remplace.
- Un territoire modifié récemment (fusion, scission, changement de code) peut ne pas avoir encore de contour à l'IGN : un cadre « Pas de contour pour ce territoire » remplace alors la carte.
- Les carreaux (Filosofi et recensement de la population) sont lus dans le dépôt `projet-insee-didoc` du SSP Cloud, et non sur `tiles.insee.fr` comme Cartofine.
- Le QR code de la carte ouvre la même vue dans Cartofine, dont les classes sont communes à toute la France : les couleurs n'y sont donc pas les mêmes que sur le PDF.
- L'API Melodi accepte 20 demandes par seconde, et un portrait en fait 13 (une par jeu de données). Changer la carte ou le format d'un même territoire ne relit pas les données.
</details>

## Comment marche la page

<details>
<summary>Au rendu de la page (R)</summary>

Quand Quarto rend `index.qmd`, un bloc R prépare tout ce dont le navigateur aura besoin et le lui transmet : la liste des territoires (lue dans la table d'appartenance la plus récente, `data/tag_AAAA.rds`), la correspondance avec les DS Melodi, le code Typst du portrait, la configuration de Cartofine, la mer autour de la France, les polices et les pictogrammes. Ensuite, le navigateur n'a plus besoin de R.
</details>

<details>
<summary>Dans le navigateur</summary>

Pour un territoire choisi, la page :

1. lit les données du territoire et de ses zones de comparaison dans l'API Melodi ;
2. calcule les valeurs de chaque bloc et dessine les graphiques ;
3. dessine la carte : contour du territoire lu au service WFS de l'IGN, fond IGN ou OpenStreetMap, carreaux de Cartofine, ombre autour du territoire, puis légende et QR code ;
4. compile le PDF avec Typst et le propose au téléchargement.

Une carte qui ne peut pas être dessinée ne bloque pas le PDF : un cadre prend sa place, avec la raison (« Pas de carte pour ce type de territoire », « Pas de contour pour ce territoire » ou « Carte non disponible » si un service n'a pas répondu). Dans ce dernier cas, la page invite à cliquer à nouveau sur « Générer le PDF ».
</details>

<details>
<summary>La publication</summary>

Chaque push sur la branche `main` relance la publication (`.github/workflows/publier.yml`) : GitHub rend la page avec Quarto, puis la met en ligne avec GitHub Pages, en quelques minutes. Le journal de chaque publication, dans l'onglet *Actions* du dépôt, garde les versions des outils du rendu (Quarto, R, packages). Pour voir la nouvelle version, recharger la page avec **Ctrl+Maj+R** (sinon le navigateur peut garder l'ancienne).
</details>

## Contenu du projet

### À la racine

<details>
<summary><code>index.qmd</code> : la page</summary>

Le document Quarto de la page : le bloc R qui prépare les données au rendu, puis les blocs Observable JS exécutés par le navigateur (choix, aperçu, lecture des données, calculs, graphiques, carte, fabrication du PDF). Chaque bloc porte un titre caché, visible dans le plan (Outline) de RStudio.
</details>

<details>
<summary><code>_quarto.yml</code> : réglages Quarto</summary>

Dossier de sortie (`output/`) et options d'exécution communes.
</details>

<details>
<summary><code>.github/workflows/publier.yml</code> : la publication</summary>

Rend la page et la publie avec GitHub Pages à chaque push sur la branche `main`. Installe d'abord R, Quarto et les packages R nécessaires au rendu.
</details>

<details>
<summary><code>MODE_EMPLOI.md</code> : retoucher la page</summary>

Comment la page est construite, où modifier quoi, comment tester une modification et changer la version d'une bibliothèque.
</details>

<details>
<summary><code>README.md</code>, <code>.gitignore</code>, <code>portrait-territoire-pdf-github.Rproj</code></summary>

- `README.md` : ce fichier ;
- `.gitignore` : fichiers que Git ne suit pas (fichiers de RStudio, fichiers écrits par Quarto, dossier `output/`) ;
- `portrait-territoire-pdf-github.Rproj` : le projet RStudio, à ouvrir pour travailler.
</details>

### `typst/`

<details>
<summary><code>portrait.typ</code> : la mise en page du PDF</summary>

La mise en page du portrait en Typst : en-tête, blocs, légendes, pied de page. Toutes les positions sont données sur le modèle A0, puis réduites selon le format choisi. Il reçoit de la page les valeurs, les graphiques et la carte.
</details>

### `config/` : configuration

<details>
<summary><code>correspondance_ds.csv</code> : correspondance avec Melodi</summary>

Pour chaque donnée lue par le portrait, le jeu de données Melodi et les filtres qui la donnent, avec le code de tableau et de mesure du dossier complet de l'Insee. Les lignes `PYRAMIDE` et `FAMILLES` ont des codes propres au projet (tableaux absents du dossier complet). Le portrait lit 13 jeux de données, avec une demande à l'API par jeu.
</details>

<details>
<summary><code>configuration_cartofine.js</code> : configuration de Cartofine</summary>

Le fichier de configuration de l'outil Cartofine d'insee.fr : indicateurs carroyés, sources, couleurs, fonds de carte. Copie exacte du fichier publié avec la carte de Cartofine, téléchargée par `data-raw/creer_configuration_cartofine.R`. La page l'exécute tel quel, comme Cartofine. Ses classes ne servent qu'à une carte sans aucune valeur ; sinon, la page calcule celles de chaque carte.
</details>

### `data/` : données de référence

<details>
<summary><code>tag_AAAA.rds</code> : table d'appartenance géographique</summary>

Pour chaque commune et arrondissement municipal, ses territoires de rattachement (département, EPCI, région…), avec leurs libellés, au millésime AAAA. Donne la liste des territoires proposés, leur zone de comparaison, l'EPCI des communes et les départements de chaque région. Fabriquée par `data-raw/tag.R`.

Plusieurs millésimes peuvent cohabiter : la page prend le plus récent, ou celui que donne `millesime_tag` au début de `index.qmd` (pour un test, par exemple).
</details>

<details>
<summary><code>mer.gpkg</code> : la mer autour de la France</summary>

La mer autour de la métropole et des cinq départements d'outre-mer. Sert à colorer en bleu la mer que le Plan IGN laisse en blanc au-delà de sa couverture. Fabriquée par `data-raw/creer_mer.R`.
</details>

### `data-raw/` : scripts de fabrication des fichiers de `config/` et de `data/`

Ces scripts se lancent à la main, seulement pour refaire un fichier (nouvelle géographie, nouvelle configuration de Cartofine, par exemple). Ils ne servent pas au rendu de la page.

<details>
<summary><code>tag.R</code> : fabrique <code>data/tag_AAAA.rds</code></summary>

Construit la table d'appartenance géographique du millésime donné en tête du script (`millesime_geo`, celui de la géographie des données de Melodi), à partir du fichier publié sur insee.fr. Demande les packages httr2 et readxl.
</details>

<details>
<summary><code>creer_mer.R</code> : fabrique <code>data/mer.gpkg</code></summary>

Construit la mer autour de chaque territoire français : un rectangle autour du territoire, moins les terres françaises et étrangères. Demande les packages cartiflette et rnaturalearthdata.
</details>

<details>
<summary><code>creer_configuration_cartofine.R</code> : fabrique <code>config/configuration_cartofine.js</code></summary>

Télécharge le fichier de configuration publié avec la carte de Cartofine et l'enregistre tel quel. Signale les éléments lus par la page qui viendraient à manquer. À relancer quand Cartofine change sa configuration. Demande le package httr2.
</details>

### Ressources graphiques

<details>
<summary><code>fonts/</code> : la police Open Sans</summary>

Les cinq graisses d'Open Sans utilisées par le portrait. Typst n'utilise que ces polices : le rendu est le même sur tous les postes.
</details>

<details>
<summary><code>img/</code> : logos et pictogrammes</summary>

Le logo de l'Insee du bandeau de la page et de l'en-tête du portrait, le logo de GitHub du bandeau, les éléments décoratifs et les pictogrammes des blocs (population, entreprises, écoles, salaires, enfants, modes de transport). Les pictogrammes sont recolorés au moment de la fabrication du PDF ; les fichiers ne sont pas modifiés. Seuls les fichiers SVG sont transmis à la page : l'image d'exemple de ce fichier (`exemple.png`) n'y est pas.
</details>

### Dossier produit au rendu (non suivi par Git)

<details>
<summary><code>output/</code> : la page rendue</summary>

La page rendue sur son poste par Quarto (bouton *Render* de RStudio). Elle peut être supprimée sans risque : GitHub refait la page à chaque publication.
</details>

## Rendre la page sur son poste

Ouvrir le projet RStudio, puis rendre `index.qmd` (bouton *Render*). Il faut Quarto et les packages R `dplyr`, `here`, `jsonlite`, `knitr`, `purrr`, `readr`, `rmarkdown`, `sf` et `tibble`. L'aperçu de RStudio ne se partage pas : pour montrer la page, la publier.

Pour retoucher la page (calculs, mise en page, données, carte, versions des bibliothèques), voir [`MODE_EMPLOI.md`](MODE_EMPLOI.md).

## Origine, licences et sources

<details>
<summary>Origine du projet</summary>

Ce projet s'inspire du [dossier complet au format Observable](https://sarahbeaucamp.github.io/Stage-Insee-dossier-complet/Dossier_complet_au_format_observable/), réalisé par Sarah Beaucamp lors d'un stage à l'Insee ([code source](https://github.com/SarahBeaucamp/Stage-Insee-dossier-complet)).

Le code de ce projet a été écrit avec l'aide d'un assistant d'intelligence artificielle.
</details>

<details>
<summary>Licences</summary>

- **Code** : licence MIT (fichier [`LICENSE`](LICENSE)).
- **Polices Open Sans** (`fonts/`) : SIL Open Font License 1.1 (fichier `fonts/OFL.txt`).
- **Logos de l'Insee et de GitHub** (`img/`) : ils restent la propriété de leurs titulaires et ne sont pas couverts par la licence MIT.
</details>

<details>
<summary>Sources des données et des fonds de carte</summary>

- **Données statistiques** (API Melodi, carreaux de Cartofine, table d'appartenance géographique) : Insee, sous Licence Ouverte 2.0 (Etalab).
- **Contours des territoires et fond Plan IGN** : IGN, sous Licence Ouverte 2.0 (Etalab).
- **Fond OpenStreetMap** : © les contributeurs d'OpenStreetMap, données sous licence ODbL ; tuiles et style OpenMapTiles servis par Etalab (© OpenMapTiles).
- **Mer autour de la France** (`data/mer.gpkg`) : construite à partir des départements de l'IGN (via cartiflette) et des pays de Natural Earth (domaine public).
</details>
