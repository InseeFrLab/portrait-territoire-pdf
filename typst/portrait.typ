// Portrait de territoire : mise en page Typst compilee dans le navigateur par
// typst.ts. Les valeurs et les fichiers SVG (pictogrammes, graphiques, carte)
// arrivent de la page web par sys.inputs ; la carte arrive en une seule image
// dessinee par la page web (un bloc d'attente la remplace si elle n'a pas pu etre
// dessinee) ; les legendes des graphiques des naissances et des emplois sont
// dessinees en Typst

// Lit les valeurs du portrait, transmises par la page web en JSON : textes,
// nombres, booleens, listes ; none pour une valeur absente (page 2 d'un
// territoire de moins de 2 000 habitants, par exemple)
#let valeurs = json(bytes(sys.inputs.at("valeurs")))
#let format-portrait = valeurs.at("format-portrait", default: none)
#let deux-pages = valeurs.at("deux-pages", default: none)
#let nom-territoire = valeurs.at("nom-territoire", default: none)
#let nom-court = valeurs.at("nom-court", default: none)
#let code-territoire = valeurs.at("code-territoire", default: none)
#let qr-svg = valeurs.at("qr-svg", default: none)
#let texte-pied-territoire = valeurs.at("texte-pied-territoire", default: none)
#let pop-y1 = valeurs.at("pop-y1", default: none)
#let millesime-y1 = valeurs.at("millesime-y1", default: none)
#let taille-pop-y1 = valeurs.at("taille-pop-y1") * 1pt
#let millesime-y2 = valeurs.at("millesime-y2", default: none)
#let evolution = valeurs.at("evolution", default: none)
#let millesime-pyramide = valeurs.at("millesime-pyramide", default: none)
#let comparaison-pyramide = valeurs.at("comparaison-pyramide", default: none)
#let millesime-trajets = valeurs.at("millesime-trajets", default: none)
#let trajets-disponibles = valeurs.at("trajets-disponibles", default: none)
#let part-voiture = valeurs.at("part-voiture", default: none)
#let part-commun = valeurs.at("part-commun", default: none)
#let part-douce = valeurs.at("part-douce", default: none)
#let millesime-travail = valeurs.at("millesime-travail", default: none)
#let avec-actifs = valeurs.at("avec-actifs", default: none)
#let part-dans-commune = valeurs.at("part-dans-commune", default: none)
#let valeur-dans-commune = valeurs.at("valeur-dans-commune", default: none)
#let phrases-travail = valeurs.at("phrases-travail", default: none)
#let creations = valeurs.at("creations", default: none)
#let mot-creations = valeurs.at("mot-creations", default: none)
#let millesime-creations = valeurs.at("millesime-creations", default: none)
#let creations-ei = valeurs.at("creations-ei", default: none)
#let mot-creations-ei = valeurs.at("mot-creations-ei", default: none)
#let millesime-pcs = valeurs.at("millesime-pcs", default: none)
#let millesime-emplois = valeurs.at("millesime-emplois", default: none)
#let total-emplois = valeurs.at("total-emplois", default: none)
#let mot-emplois = valeurs.at("mot-emplois", default: none)
#let nom-comparaison-emplois = valeurs.at("nom-comparaison-emplois", default: none)
#let millesime-equipements = valeurs.at("millesime-equipements", default: none)
#let nb-ecoles = valeurs.at("nb-ecoles", default: none)
#let mot-ecoles = valeurs.at("mot-ecoles", default: none)
#let nb-colleges = valeurs.at("nb-colleges", default: none)
#let mot-colleges = valeurs.at("mot-colleges", default: none)
#let nb-lycees = valeurs.at("nb-lycees", default: none)
#let mot-lycees = valeurs.at("mot-lycees", default: none)
#let titre-salaires = valeurs.at("titre-salaires", default: none)
#let salaire = valeurs.at("salaire", default: none)
#let salaire-comparaison = valeurs.at("salaire-comparaison", default: none)
#let valeur-salaire = valeurs.at("valeur-salaire", default: none)
#let valeur-salaire-comparaison = valeurs.at("valeur-salaire-comparaison", default: none)
#let nom-comparaison-salaires = valeurs.at("nom-comparaison-salaires", default: none)
#let nom-comparaison-revenus = valeurs.at("nom-comparaison-revenus", default: none)
#let titre-pauvrete = valeurs.at("titre-pauvrete", default: none)
#let taux-pauvrete = valeurs.at("taux-pauvrete", default: none)
#let taux-pauvrete-france = valeurs.at("taux-pauvrete-france", default: none)
#let valeur-pauvrete = valeurs.at("valeur-pauvrete", default: none)
#let valeur-pauvrete-france = valeurs.at("valeur-pauvrete-france", default: none)
#let pauvrete-france-seule = valeurs.at("pauvrete-france-seule", default: none)
#let millesime-familles = valeurs.at("millesime-familles", default: none)
#let familles-disponibles = valeurs.at("familles-disponibles", default: none)
#let nb-traditionnelle = valeurs.at("nb-traditionnelle", default: none)
#let nb-monoparentale = valeurs.at("nb-monoparentale", default: none)
#let nb-recomposee = valeurs.at("nb-recomposee", default: none)
#let millesime-proprietaires = valeurs.at("millesime-proprietaires", default: none)
#let avec-residences = valeurs.at("avec-residences", default: none)
#let part-proprietaires = valeurs.at("part-proprietaires", default: none)
#let part-proprietaires-comparaison = valeurs.at("part-proprietaires-comparaison", default: none)
#let valeur-proprietaires = valeurs.at("valeur-proprietaires", default: none)
#let valeur-proprietaires-comparaison = valeurs.at("valeur-proprietaires-comparaison", default: none)
#let nom-comparaison-proprietaires = valeurs.at("nom-comparaison-proprietaires", default: none)
#let proprietaires-france-seule = valeurs.at("proprietaires-france-seule", default: none)
#let carte-disponible = valeurs.at("carte-disponible", default: false)
#let carte-raison = valeurs.at("carte-raison", default: none)
#let carte-titre = valeurs.at("carte-titre", default: "")
#let carte-indicateur = valeurs.at("carte-indicateur", default: "")
#let carte-bornes = valeurs.at("carte-bornes", default: ())
#let carte-couleurs = valeurs.at("carte-couleurs", default: ())
#let carte-carreaux = valeurs.at("carte-carreaux", default: "")
#let carte-imputes = valeurs.at("carte-imputes", default: false)
#let carte-avec-carreaux = valeurs.at("carte-avec-carreaux", default: true)
#let carte-source = valeurs.at("carte-source", default: "")
#let qr-carte-svg = valeurs.at("qr-carte-svg", default: "")

// Lit un fichier transmis par la page web (pictogramme ou graphique SVG), en
// texte, sous son chemin dans le projet ("img/ecole.svg", "tmp/pyramide.svg")
#let lire(chemin) = sys.inputs.at(chemin)

// Place un fichier SVG transmis par la page web, comme image() le ferait du
// fichier lui-meme
#let image-fichier(chemin, ..reglages) = image(bytes(lire(chemin)), format: "svg", ..reglages)

// Calcule le facteur d'echelle par rapport a l'A0, format de reference
#let largeurs = (A0: 841mm, A1: 594mm, A2: 420mm, A3: 297mm, A4: 210mm)
#let k = largeurs.at(format-portrait) / 841mm

// Definit les couleurs de la charte utilisees plusieurs fois : bleu B9 des titres,
// fond P1 des blocs, bleu B7 et rouge R4 des barres et des courbes, gris G7 des
// sources, gris G8 du contour des cases de la legende de la carte
#let bleu-b9 = rgb("#001E63")
#let violet-p1 = rgb("#F5E4FF")
#let bleu-b7 = rgb("#174695")
#let rouge-r4 = rgb("#FB5A5A")
#let gris-g7 = rgb("#4C4C4C")
#let gris-g8 = rgb("#404040")

// Place un pictogramme transmis par la page web en remplacant son bleu d'origine par
// le bleu de la charte ; (?i) ignore la difference entre majuscules et minuscules
// dans le code couleur
#let picto(chemin, ..reglages) = image(
  bytes(lire(chemin).replace(regex("(?i)#042F80"), bleu-b9.to-hex())),
  format: "svg",
  ..reglages,
)

// Definit la grille des blocs, en points sur le modele A0, la meme sur toutes les
// pages : deux colonnes de meme largeur. Les blocs commencent a 1 012,5 pt : le bas
// de la ligne sous le bandeau (903,1 pt), une marge, puis 30 pt. Ils s'arretent au-dessus du QR code du pied de page (haut a 3107 pt),
// avec la meme marge. Deux blocs voisins sont separes du meme ecart en hauteur
// qu'en largeur
#let largeur-colonne = 1063.7pt
#let ecart-colonnes = 33.7pt
#let x-colonne-gauche = 117pt
#let x-colonne-droite = x-colonne-gauche + largeur-colonne + ecart-colonnes
#let ecart-blocs = ecart-colonnes
#let marge-blocs = 79.4pt
#let haut-blocs = 903.1pt + marge-blocs + 30pt
#let bas-blocs = 3107pt - marge-blocs

// Definit la hauteur des blocs dont dependent les autres blocs : population et
// naissances et deces (page 1), blocs du bas de la page 1 (trajets, lieu de travail,
// repris par le bloc familles de la page 2), petits blocs de la page 2 (entreprises,
// equipements, salaires, pauvrete). Dans chaque colonne de la page 2, l'equivalent de
// trois petits blocs et de leurs ecarts laisse 716 pt en bas (emplois a gauche,
// familles et proprietaires a droite)
#let hauteur-population = 576pt
#let hauteur-naissances = 640.5pt
#let hauteur-bas = 366.6pt
#let hauteur-petit-bloc = 399.2pt
// Donne au bloc des professions la hauteur de deux petits blocs et de l'ecart qui
// les separe : son bas tombe au niveau du bas du bloc pauvrete
#let hauteur-pcs = 2 * hauteur-petit-bloc + ecart-blocs
// Donne le pas des petits blocs de la page 2 : leur hauteur et l'ecart qui les separe
#let pas-petit-bloc = hauteur-petit-bloc + ecart-blocs
// Donne au bloc de la carte la hauteur qui reste au-dessus du bloc naissances et
// deces, a un ecart de lui : 940,6 pt
#let hauteur-bloc-carte = (bas-blocs - hauteur-bas - ecart-blocs - hauteur-naissances
  - ecart-blocs - haut-blocs)

// Configure la page au format choisi, sans marge ni numero
#set page(width: 841mm * k, height: 1189mm * k, margin: 0pt, numbering: none)
#set text(font: "Open Sans", lang: "fr", fill: black)

// Place un texte centre dans la largeur d'un bloc, positionne par le haut de sa ligne
#let texte-centre(x, largeur, y, taille, graisse, couleur, contenu) = place(
  top + left,
  dx: x * k,
  dy: y * k,
  block(
    width: largeur * k,
    align(center, text(
      size: taille * k,
      weight: graisse,
      fill: couleur,
      top-edge: "ascender",
      bottom-edge: "descender",
      contenu
    ))
  )
)

// Place un contenu centre dans une zone, en reduisant la taille de 5 pt en 5 pt
// jusqu'a ce qu'il tienne en hauteur ; le texte passe a la ligne de lui-meme
#let contenu-ajuste(x, y, largeur, hauteur, contenu, taille-max: 55, taille-min: 30) = context {
  // Compose le contenu a une taille donnee : centre, interligne serre,
  // un peu plus d'espace entre deux paragraphes
  let composer(taille) = block(width: largeur * k, {
    set text(
      size: taille * k,
      top-edge: "ascender",
      bottom-edge: "descender",
      hyphenate: false,
    )
    set par(leading: 0.15em, spacing: 0.5em)
    set align(center)
    contenu
  })

  // Retient la plus grande taille dont la hauteur tient dans la zone
  let tailles = range(taille-max, taille-min - 1, step: -5).map(t => t * 1pt)
  let taille = tailles.find(t => measure(composer(t)).height <= hauteur * k)
  assert(taille != none, message: "Contenu trop long pour sa zone, même à la taille minimale.")

  // Centre le contenu en hauteur dans la zone
  let rendu = composer(taille)
  let marge-haut = (hauteur * k - measure(rendu).height) / 2
  place(top + left, dx: x * k, dy: y * k + marge-haut, rendu)
}

// Dessine le cadre d'un bloc, positions en points sur le modele A0 : le rectangle
// lavande aux coins arrondis, puis le titre en bleu gras, centre ; le contenu du
// bloc se dessine ensuite. Par defaut, le titre fait 73 pt et son haut est 5,9 pt
// au-dessus du cadre, a cheval sur le bord
#let cadre-bloc(
  x, y, largeur, hauteur, titre,
  taille-titre: 73pt,
  decalage-titre: -5.9pt,
) = {
  place(top + left, dx: x * k, dy: y * k,
    rect(width: largeur * k, height: hauteur * k, radius: 39pt * k, fill: violet-p1))
  texte-centre(x, largeur, y + decalage-titre, taille-titre, "bold", bleu-b9, titre)
}

// Ecrit la source d'un bloc en bas a gauche, dans le style de celle de la carte :
// 20 pt, gris fonce (G7 de la charte), le haut des majuscules a 28 pt du bas du bloc ;
// ~ place une espace insecable avant les deux-points
#let source-bloc(x, y, hauteur, contenu) = place(top + left,
  dx: (x + 30pt) * k,
  dy: (y + hauteur - 28pt) * k,
  text(
    size: 20pt * k,
    fill: gris-g7,
    top-edge: "cap-height",
    bottom-edge: "baseline",
    [Source~: #contenu]
  ))

// Donne la source des blocs tires du recensement de la population
#let source-rp = [Insee, Recensement de la population (RP).]

// Ecrit une legende sur une ligne, alignee a droite sur x-droite et centree en
// hauteur sur y-milieu, positions en points sur le modele A0 : pour chaque
// element, un repere (trait ou carre) dans sa couleur, puis son texte
#let legende-ligne(x-droite, y-milieu, elements) = context {
  let repere(forme, couleur) = if forme == "trait" {
    line(length: 25pt * k, stroke: 3.8pt * k + couleur)
  } else {
    rect(width: 20pt * k, height: 20pt * k, fill: couleur, stroke: none)
  }
  let cellules = elements.map(((forme, couleur, texte)) => (
    repere(forme, couleur),
    text(size: 20pt * k, top-edge: "cap-height", bottom-edge: "baseline", texte),
  )).flatten()
  // Ecarte chaque repere de son texte de 10 pt, et deux elements de 30 pt
  let ecarts = range(cellules.len() - 1).map(i => if calc.even(i) { 10pt * k } else { 30pt * k })
  let contenu = grid(columns: cellules.len(), column-gutter: ecarts, align: horizon, ..cellules)
  let taille = measure(contenu)
  place(top + left, dx: x-droite * k - taille.width, dy: y-milieu * k - taille.height / 2, contenu)
}

// Ecrit un nom sur une ligne, a la plus grande des tailles donnees qui le fait tenir
// dans la largeur ; a la plus petite, un nom encore trop long passe a la ligne. Sert
// aux blocs a barres (salaires, pauvrete, proprietaires)
#let nom-ajuste(x, y, largeur, tailles, contenu) = context {
  let composer(taille) = text(
    size: taille * k,
    top-edge: "ascender",
    bottom-edge: "descender",
    hyphenate: false,
    contenu
  )
  let taille = tailles.find(t => measure(composer(t)).width <= largeur * k)
  let taille = if taille == none { tailles.last() } else { taille }
  place(top + left, dx: x * k, dy: y * k,
    block(width: largeur * k, composer(taille)))
}

// Compose un texte de ligne des blocs a barres (montant, taux, part ou message),
// mesure sur les majuscules
#let style-ligne(graisse, contenu, taille: 46pt) = text(
  size: taille * k,
  weight: graisse,
  top-edge: "cap-height",
  bottom-edge: "baseline",
  contenu
)

// Ecrit un texte de ligne des blocs a barres centre en hauteur sur une ligne donnee
#let texte-ligne(x, y-centre, graisse, contenu, taille: 46pt, hauteur: 60pt) = place(top + left,
  dx: x * k, dy: (y-centre - hauteur / 2) * k,
  box(height: hauteur * k, align(horizon, style-ligne(graisse, contenu, taille: taille))))

// Place un texte de l'en-tete, positionne par le haut de sa ligne
#let texte-entete(x, y, taille, couleur, contenu) = place(
  top + left,
  dx: x * k,
  dy: y * k,
  text(
    size: taille * k,
    weight: "extrabold",
    fill: couleur,
    top-edge: "ascender",
    bottom-edge: "descender",
    contenu
  )
)

// Dessine le bandeau bleu du titre, avec le nom du territoire en blanc : en 100 pt
// s'il tient sur une ligne, sinon sur deux lignes, a une taille commune a tous les
// noms longs ; la hauteur du bandeau suit le nombre de lignes. Sa longueur suit le nom ;
// elle n'est jamais plus courte que "Compter et raconter" (augmente d'un quart) et ne
// depasse jamais la largeur des blocs. Ecrit dessous, en plus petit, le code du
// territoire s'il est donne
#let bandeau-titre(contenu, code: "") = context {
  // Place le bandeau sous l'anneau decoratif, dont le bas est vers 627 pt ;
  // le texte commence sous "Compter et raconter"
  let x = x-colonne-gauche
  let y = 650pt
  let largeur-max = 2 * largeur-colonne + ecart-colonnes
  let marge-cote = 36pt
  let marge-haut = 48pt
  let largeur-texte = largeur-max - 2 * marge-cote

  // Met en forme le nom a une taille donnee ; chaque ligne va du haut des majuscules
  // a la ligne de base, et l'interligne met 1,15 fois la taille entre deux lignes de base
  let mettre-en-forme(taille, texte) = {
    set text(
      size: taille * k,
      weight: "extrabold",
      fill: white,
      top-edge: "cap-height",
      bottom-edge: "baseline",
      hyphenate: false,
    )
    set par(leading: 0.44em)
    texte
  }

  // Compose le nom dans la largeur utile du bandeau, ou il passe a la ligne si besoin
  let composer(taille, texte) = block(width: largeur-texte * k, mettre-en-forme(taille, texte))

  // Fixe la taille commune des noms sur deux lignes, celle qui fait tenir
  // le nom le plus difficile (CIVIS, EPCI 249740077)
  let taille-deux-lignes = 70pt

  // Garde 100 pt si le nom tient sur une ligne, passe a la taille commune sinon ;
  // la marge de 20 % evite qu'un arrondi de mesure fasse croire a une deuxieme ligne
  let une-ligne = measure(composer(100pt, [H])).height
  let taille = if measure(composer(100pt, contenu)).height < une-ligne * 1.2 {
    100pt
  } else {
    taille-deux-lignes
  }
  let rendu = composer(taille, contenu)

  // Arrete le rendu si le nom ne tient pas sur deux lignes a la taille commune
  let deux-lignes = measure(composer(taille-deux-lignes, [H \ H])).height
  assert(
    measure(rendu).height < deux-lignes * 1.2,
    message: "Nom du territoire trop long pour deux lignes, même à la taille réduite.",
  )

  // Mesure les longueurs qui fixent celle du bandeau : le nom sur sa ligne la plus
  // longue (sans largeur imposee, le cadre se resserre autour du texte), et
  // "Compter et raconter" a la taille et a la graisse de entete()
  let longueur-nom = measure(box(mettre-en-forme(taille, contenu)), width: largeur-texte * k).width
  let longueur-accroche = measure(text(size: 80pt * k, weight: "extrabold", [Compter et raconter])).width

  // Calcule la longueur du bandeau : la plus grande des deux, marges comprises,
  // "Compter et raconter" etant augmente d'un quart ; au plus la largeur des blocs
  let marges = 2 * marge-cote * k
  let longueur = calc.min(
    calc.max(longueur-nom + marges, 1.25 * (longueur-accroche + marges)),
    largeur-max * k,
  )

  // Dessine le bandeau, au bleu du modele, puis le nom
  let hauteur = measure(rendu).height + 2 * marge-haut * k
  place(top + left, dx: x * k, dy: y * k,
    rect(width: longueur, height: hauteur, fill: bleu-b7))
  place(top + left, dx: (x + marge-cote) * k, dy: (y + marge-haut) * k, rendu)

  // Ecrit sous le bandeau le code du territoire, s'il est donne, pour distinguer les
  // homonymes, en bleu semi-gras
  if code != "" {
    place(top + left, dx: (x + marge-cote) * k, dy: y * k + hauteur + 25pt * k, text(
      size: 40pt * k,
      weight: "semibold",
      fill: bleu-b9,
      top-edge: "ascender",
      bottom-edge: "baseline",
      code
    ))
  }
}

// Dessine l'en-tete, positions en points mesurees sur le modele A0 ; le code du
// territoire seulement s'il est donne
#let entete(territoire, code: "") = {
  place(top + right, image-fichier("img/decoratif_circulaire.svg", width: 646.5pt * k))
  place(top + left, dx: 171pt * k, dy: 138pt * k,
    image-fichier("img/logoInseeFr.svg", width: 414pt * k))
  texte-entete(153pt, 476.6pt, 80pt, bleu-b9, [Compter et raconter])
  bandeau-titre(upper(territoire), code: code)
}

// Dessine l'en-tete de la page 1, avec le code du territoire sous le bandeau
#entete(nom-territoire, code: code-territoire)

// Ecrit le texte du pied de page a droite du QR code : "Pour tout connaitre", puis
// la fin propre au type de territoire, qui passe a la ligne si elle est trop longue
#let texte-pied(fin) = context {
  // Compose le texte aligne a gauche, arrete 20 pt avant "insee.fr" ; chaque ligne
  // va du haut des lettres a la ligne de base, et l'interligne redonne l'ecart
  // du modele entre deux lignes (66,8 pt)
  let composer(contenu) = block(width: 717pt * k, {
    set text(
      size: 52pt * k,
      weight: "medium",
      top-edge: "ascender",
      bottom-edge: "baseline",
      hyphenate: false,
    )
    set par(leading: 11.2pt * k)
    contenu
  })

  // Passe a la ligne apres "Pour tout connaitre", puis laisse la fin se couper seule
  let rendu = composer([Pour tout connaître \ #fin])

  // Garde le centre du texte sur deux lignes, cas du modele : un texte sur trois
  // lignes remonte d'une demi-ligne
  let deux-lignes = measure(composer([Pour \ tout])).height
  let decalage = (measure(rendu).height - deux-lignes) / 2
  place(top + left, dx: 412pt * k, dy: 3128.4pt * k - decalage, rendu)
}

// Dessine le pied de page, positions en points mesurees sur le modele A0
#let pied() = {
  place(top + left, dx: 123.5pt * k, dy: 3107pt * k,
    image(bytes(qr-svg), format: "svg", width: 194pt * k))
  texte-pied(texte-pied-territoire)
  place(top + left, dx: 1149.5pt * k, dy: 3222.5pt * k,
    image-fichier("img/reseaux_sociaux.svg", width: 1062pt * k))
}

#pied()

// Dessine le bloc population, positions en points mesurees sur le modele A0 :
// a gauche la population la plus recente, a droite son evolution depuis le
// millesime precedent, separees par un trait vertical ; le pictogramme en bas, centre
#let bloc-population(population, millesime, taille-population, millesime-prec, evolution) = {
  let x = x-colonne-gauche
  let largeur = largeur-colonne
  let y = haut-blocs
  // Garde le titre 1,7 pt sous le haut du cadre, position propre a ce bloc
  cadre-bloc(x, y, largeur, hauteur-population, [Population municipale], decalage-titre: 1.7pt)

  // Separe les deux parties par un trait vertical discret, arrete au-dessus du pictogramme
  place(top + left, dx: (x + largeur / 2) * k, dy: (y + 130pt) * k,
    line(length: 200pt * k, angle: 90deg, stroke: 3pt * k + rgb("#D594FF")))

  // Ecrit un texte centre dans une moitie du bloc, le milieu de ses majuscules
  // sur la hauteur donnee
  let largeur-partie = largeur / 2
  let texte-milieu(x-partie, y-milieu, taille, graisse, contenu) = place(top + left,
    dx: x-partie * k, dy: (y-milieu - 60pt) * k,
    block(width: largeur-partie * k, height: 120pt * k, align(center + horizon, text(
      size: taille * k,
      weight: graisse,
      top-edge: "cap-height",
      bottom-edge: "baseline",
      contenu
    ))))

  // Ecrit a gauche la population en gras, puis "habitants en" et l'annee en gras
  texte-milieu(x, y + 195pt, taille-population, "bold", population)
  texte-milieu(x, y + 285pt, 45pt, "regular", [habitants en #strong(millesime)])

  // Ecrit a droite l'evolution en gras, puis la periode
  texte-milieu(x + largeur-partie, y + 195pt, 90pt, "bold", evolution)
  texte-milieu(x + largeur-partie, y + 285pt, 45pt, "regular",
    [Évolution #(millesime-prec)-#millesime])

  // Place le pictogramme en bas, centre dans le bloc, reduit a 180 pt de large
  // pour laisser la place de la source
  place(top + left, dx: (x + (largeur - 180pt) / 2) * k, dy: (y + 355pt) * k,
    image-fichier("img/icone_population.svg", width: 180pt * k))

  // Ecrit la source en bas a gauche du bloc
  source-bloc(x, y, hauteur-population, source-rp)
}

#bloc-population(pop-y1, millesime-y1, taille-pop-y1, millesime-y2, evolution)

// Dessine la legende de la pyramide, centree dans la largeur du bloc : les barres
// du territoire, suivies de son nom, puis les courbes de la zone de comparaison ;
// chaque repere est coupe en deux, hommes a gauche et femmes a droite,
// avec les couleurs du graphique (graphique_pyramide dans index.qmd)
#let legende-pyramide(x, largeur, y, nom, comparaison) = {
  let carre(couleur) = rect(width: 25pt * k, height: 25pt * k, fill: rgb(couleur), stroke: none)
  let trait(couleur) = line(length: 25pt * k, stroke: 3.8pt * k + rgb(couleur))
  // Mesure le texte sur la hauteur des majuscules, pour le centrer sur les reperes
  let libelle(contenu) = text(
    size: 24pt * k,
    top-edge: "cap-height",
    bottom-edge: "baseline",
    contenu
  )

  // Ecarte chaque repere de son libelle de 12 pt, et les deux groupes de 60 pt
  place(top + left, dx: x * k, dy: y * k, block(width: largeur * k, align(center, grid(
    columns: 4,
    column-gutter: (12pt * k, 60pt * k, 12pt * k),
    align: horizon,
    stack(dir: ltr, carre("#248BFF"), carre("#1C863D")),
    libelle(nom),
    stack(dir: ltr, trait("#001E63"), trait("#0C3217")),
    libelle(comparaison),
  ))))
}

// Dessine le bloc pyramide, sous le bloc population, sur la meme largeur
#let bloc-pyramide(millesime, nom, comparaison) = {
  let x = x-colonne-gauche
  let largeur = largeur-colonne
  // Place le cadre sous le bloc population
  let y = haut-blocs + hauteur-population + ecart-blocs
  // Arrete le cadre a un ecart au-dessus du bloc des trajets,
  // cale sur le bas de la grille : 1 005,1 pt de haut
  let hauteur = bas-blocs - hauteur-bas - ecart-blocs - y
  cadre-bloc(x, y, largeur, hauteur, [Pyramide des âges en #millesime])
  place(top + left, dx: (x + 27pt) * k, dy: (y + 100pt) * k,
    image-fichier("tmp/pyramide.svg", width: (largeur - 54pt) * k))
  // Place la legende sous le graphique, a 79,7 pt du bas du cadre, au-dessus de la
  // source ; sans comparaison (France), aucune legende : les barres sont seules
  if comparaison != "" {
    legende-pyramide(x, largeur, y + hauteur - 79.7pt, nom, comparaison)
  }

  // Ecrit la source en bas a gauche du bloc
  source-bloc(x, y, hauteur, source-rp)
}

#bloc-pyramide(millesime-pyramide, nom-court, comparaison-pyramide)

// Place un pictogramme des trajets, recolore, a 120 pt de haut par defaut : le
// dessin n'occupe que le bas du cadre du SVG
#let picto-trajet(fichier, hauteur: 120pt) = picto(fichier, height: hauteur * k)

// Dessine le bloc des trajets domicile-travail, sous la pyramide, sur la meme
// largeur, a gauche du bloc du lieu de travail
#let bloc-trajets(millesime, disponible, part-voiture, part-commun, part-douce) = {
  let x = x-colonne-gauche
  let largeur = largeur-colonne
  // Cale le cadre sur le bas de la grille, au-dessus du QR code, a la hauteur du
  // bloc du lieu de travail
  let hauteur = hauteur-bas
  let y = bas-blocs - hauteur
  // Reduit la taille de ce titre a 55 pt pour qu'il tienne sur une ligne
  cadre-bloc(x, y, largeur, hauteur, [Trajets domicile-travail en #millesime],
    taille-titre: 55pt)

  // Ecrit le sous-titre sous le titre : les parts portent sur les seuls actifs
  // qui se deplacent pour aller travailler
  texte-centre(x, largeur, y + 88pt, 34pt, "regular", black,
    [Actifs ayant un emploi qui se déplacent])

  // Ecrit un message a la place du contenu si la donnee n'est pas disponible
  if not disponible {
    texte-centre(x, largeur, y + 185pt, 55pt, "regular", black, [Donnée non disponible])
  } else {
    // Range les trois poles : pictogramme, part et libelle ; la mobilite douce
    // reunit le velo et le marcheur, reduit a 80 % (96 pt) parce qu'il est plein
    // et plus haut que le velo, pose au niveau du bas des roues et a 8 pt du velo
    let poles = (
      // Groupe la voiture, reduite a 90 % (108 pt) et posee au niveau du bas des
      // roues des autres pictos, et un scooter plus petit (44 pt) en haut a gauche
      (box(width: 124pt * k, height: 120pt * k, {
        place(top + left, dx: 16pt * k, dy: 10pt * k,
          picto-trajet("img/voiture.svg", hauteur: 108pt))
        place(top + left, dy: 16pt * k,
          picto-trajet("img/scooter.svg", hauteur: 44pt))
      }), part-voiture, [Véhicules motorisés]),
      (picto-trajet("img/train.svg"), part-commun, [Transports en commun]),
      (box(width: 160pt * k, height: 120pt * k, {
        place(top + left, picto-trajet("img/velo.svg"))
        place(top + left, dx: 87pt * k, dy: 13pt * k,
          picto-trajet("img/perso_marche.svg", hauteur: 96pt))
      }), part-douce, [Mode doux]),
    )

    // Partage la largeur du bloc, hors marges de 30 pt, en trois colonnes egales
    let largeur-pole = (largeur - 60pt) / 3
    for (i, (pictos, part, libelle)) in poles.enumerate() {
      let x-pole = x + 30pt + i * largeur-pole
      // Centre dans la colonne le pictogramme et, a sa droite, la part en gras
      place(top + left, dx: x-pole * k, dy: (y + 143pt) * k,
        block(width: largeur-pole * k, align(center, grid(
          columns: 2,
          column-gutter: 12pt * k,
          align: horizon,
          pictos,
          text(size: 50pt * k, weight: "bold", part),
        ))))
      // Ecrit le libelle du pole dessous, centre dans la colonne
      texte-centre(x-pole, largeur-pole, y + 259pt, 26pt, "regular", black, libelle)
    }
  }

  // Ecrit la source en bas a gauche du bloc
  source-bloc(x, y, hauteur, source-rp)
}

#bloc-trajets(millesime-trajets, trajets-disponibles, part-voiture, part-commun, part-douce)

// Garde la place du bloc de la carte, a droite du bloc population, quand la page
// web n'a pas pu dessiner la carte : le type de territoire n'a pas de carte, le
// territoire n'a pas de contour a l'IGN, ou un service n'a pas repondu
#let bloc-carte-attente(raison) = {
  let x = x-colonne-droite
  let largeur = largeur-colonne
  let y = haut-blocs
  let hauteur = hauteur-bloc-carte
  cadre-bloc(x, y, largeur, hauteur, [Carte])
  let message = if raison == "type-sans-carte" {
    [Pas de carte pour ce type de territoire]
  } else if raison == "sans-contour" {
    [Pas de contour pour ce territoire]
  } else {
    [Carte non disponible]
  }
  texte-centre(x, largeur, y + hauteur / 2 - 30pt, 46pt, "regular", black, message)
}

// Dessine le bloc de la carte, a droite du bloc population : le titre sur le fond
// lavande du bloc, la carte sur toute la largeur, puis la legende dans la bande du
// bas. La carte arrive de la page web en une seule image (fond, carreaux, ombre,
// contours et noms de l'IGN), placee dans un SVG sous le chemin tmp/carte.svg
#let bloc-carte(
  titre, indicateur, bornes, couleurs, carreaux, avec-imputes,
  source-donnees, qr, avec-carreaux,
) = context {
  let x = x-colonne-droite
  let largeur = largeur-colonne
  let y = haut-blocs
  let hauteur = hauteur-bloc-carte

  // Dessine le fond lavande du bloc : son haut porte le titre, son bas la legende
  place(top + left, dx: x * k, dy: y * k,
    rect(width: largeur * k, height: hauteur * k, radius: 39pt * k, fill: violet-p1))

  // Definit la hauteur de la bande du titre, et la hauteur minimale de la bande
  // de la legende
  let hauteur-titre = 100pt
  let hauteur-legende-min = 174pt

  // Mesure la hauteur de la carte a la largeur du bloc, d'apres les proportions du
  // SVG : il suit les proportions de la carte dessinee par la page web. Une
  // carte trop haute est rognee en haut et en bas pour laisser sa place a la legende
  let hauteur-naturelle = measure(image-fichier("tmp/carte.svg", width: largeur * k)).height
  let hauteur-carte = calc.min(
    hauteur-naturelle / k,
    hauteur - hauteur-titre - hauteur-legende-min,
  )

  // Compose le titre centre, en bleu gras ; chaque ligne va du haut des majuscules
  // a la ligne de base
  let composer(taille, contenu) = block(width: (largeur - 80pt) * k, {
    set text(
      size: taille * k,
      weight: "bold",
      fill: bleu-b9,
      top-edge: "cap-height",
      bottom-edge: "baseline",
      hyphenate: false,
    )
    set par(leading: 0.44em)
    set align(center)
    contenu
  })

  // Retient la taille du titre : sur une ligne, 73, 64 ou 55 pt comme les autres
  // blocs, sinon la plus grande taille qui tient, de point en point jusqu'a 40 pt ;
  // un titre plus long passe sur deux lignes, a la plus grande taille qui tient a
  // partir de 40 pt, dans la meme bande de 100 pt. La marge de 20 % evite qu'un
  // arrondi de mesure fasse croire a une ligne de plus
  let tient(t, lignes) = measure(composer(t, titre)).height < measure(composer(t, lignes)).height * 1.2
  let une-ligne = (73pt, 64pt, 55pt) + range(54, 39, step: -1).map(n => n * 1pt)
  let deux-lignes = range(40, 19, step: -1).map(n => n * 1pt)
  let taille = une-ligne.find(t => tient(t, [H]))
  let taille = if taille == none { deux-lignes.find(t => tient(t, [H \ H])) } else { taille }
  let taille = if taille == none { 20pt } else { taille }

  // Centre le titre en hauteur dans sa bande
  let rendu = composer(taille, titre)
  place(top + left,
    dx: (x + 40pt) * k,
    dy: y * k + (hauteur-titre * k - measure(rendu).height) / 2,
    rendu)

  // Place la carte sous le titre, sur toute la largeur du bloc
  place(top + left, dx: x * k, dy: (y + hauteur-titre) * k,
    image-fichier("tmp/carte.svg", width: largeur * k, height: hauteur-carte * k))

  // Place la legende dans la bande restante, sous la carte
  let x-legende = x + 30pt
  let y-legende = y + hauteur-titre + hauteur-carte

  // Ecrit un texte de la legende, positionne par le haut de ses majuscules
  let texte-legende(x-texte, y-texte, taille, graisse, couleur, contenu) = place(top + left,
    dx: x-texte * k,
    dy: y-texte * k,
    text(
      size: taille * k,
      weight: graisse,
      fill: couleur,
      top-edge: "cap-height",
      bottom-edge: "baseline",
      contenu
    ))

  // Definit la taille et la position du QR code, en bas a droite : la legende
  // s'arrete avant lui
  let cote-qr = 140pt
  let marge-qr = 8pt
  let x-qr = x + largeur - 30pt - marge-qr - cote-qr

  // Ecrit "Pas de carreaux" a la place de la legende quand la carte n'a aucun
  // carreau ; sinon dessine la legende complete
  if not avec-carreaux {
    texte-legende(x-legende, y-legende + 50pt, 32pt, "regular", black, [Pas de carreaux])
  } else {
    // Ecrit au-dessus des couleurs le libelle de l'indicateur en gras, suivi de la
    // taille des carreaux, comme dans Cartofine : a 24 pt, ou a la plus grande taille,
    // de point en point, qui fait tenir la ligne avant le fond blanc du QR code
    if indicateur != "" {
      let suite = if carreaux != "" { text(weight: "regular", " – " + carreaux) } else { [] }
      let largeur-ligne = x-qr - marge-qr - x-legende
      let tailles = range(24, 0, step: -1).map(n => n * 1pt)
      let taille-ligne = tailles.find(t => measure(
        text(size: t * k, weight: "bold", [#indicateur#suite])
      ).width <= largeur-ligne * k)
      let taille-ligne = if taille-ligne == none { 1pt } else { taille-ligne }
      texte-legende(x-legende, y-legende + 22pt, taille-ligne, "bold", black, [#indicateur#suite])
    }

    // Calcule la largeur des cases : 110 pt, reduite si les cases et la case des
    // valeurs imputees (110 pt avec son ecart) ne tiennent pas avant le QR code,
    // a 20 pt de son fond blanc
    let place-imputes = if avec-imputes { 110pt } else { 0pt }
    let largeur-case = calc.min(
      110pt,
      (x-qr - marge-qr - 20pt - x-legende - place-imputes) / couleurs.len(),
    )

    // Dessine une case par classe, de la plus faible a la plus forte, avec un fin
    // contour gris fonce, separees par un espace de 6 pt
    let hauteur-case = 30pt
    let y-cases = y-legende + 58pt
    for (i, couleur) in couleurs.enumerate() {
      place(top + left, dx: (x-legende + i * largeur-case) * k, dy: y-cases * k,
        rect(
          width: (largeur-case - 6pt) * k,
          height: hauteur-case * k,
          fill: rgb(couleur),
          stroke: 1pt * k + gris-g8,
        ))
    }

    // Ecrit chaque borne sous l'espace entre les deux cases qu'elle separe
    for (i, borne) in bornes.enumerate() {
      place(top + left,
        dx: (x-legende + (i + 1) * largeur-case - 3pt - largeur-case / 2) * k,
        dy: (y-cases + hauteur-case + 10pt) * k,
        block(width: largeur-case * k, align(center, text(
          size: 22pt * k,
          top-edge: "cap-height",
          bottom-edge: "baseline",
          borne
        ))))
    }

    // Dessine a droite des couleurs la case des valeurs imputees, s'il y en a sur
    // la carte : fond blanc, fin contour gris fonce et traits descendants, comme
    // sur la carte, coupes aux bords de la case ; ecrit le mot impute dessous, a la
    // hauteur des bornes, comme dans Cartofine
    if avec-imputes {
      let x-groupe = x-legende + couleurs.len() * largeur-case + 24pt
      place(top + left, dx: x-groupe * k, dy: y-cases * k,
        block(
          width: 60pt * k,
          height: hauteur-case * k,
          clip: true,
          fill: white,
          stroke: 1pt * k + gris-g8,
          {
            for i in range(-4, 8) {
              place(top + left, line(
                start: (i * 9pt * k, 0pt),
                end: (i * 9pt * k + hauteur-case * k, hauteur-case * k),
                stroke: 0.8pt * k + rgb("#262626"),
              ))
            }
          }
        ))
      place(top + left,
        dx: (x-groupe + 30pt - 50pt) * k,
        dy: (y-cases + hauteur-case + 10pt) * k,
        block(width: 100pt * k, align(center, text(
          size: 22pt * k,
          top-edge: "cap-height",
          bottom-edge: "baseline",
          [imputé]
        ))))
    }
  }

  // Ecrit la source en bas du bloc, en gris fonce (G7 de la charte)
  if source-donnees != "" {
    texte-legende(x-legende, y + hauteur - 38pt, 20pt, "regular", gris-g7,
      source-donnees)
  }

  // Place le QR code vers l'outil de cartographie en bas a droite, sur un fond
  // blanc qui lui laisse une marge de lecture
  let y-qr = y-legende + 9pt + marge-qr
  place(top + left, dx: (x-qr - marge-qr) * k, dy: (y-qr - marge-qr) * k,
    rect(width: (cote-qr + 2 * marge-qr) * k, height: (cote-qr + 2 * marge-qr) * k, fill: white))
  place(top + left, dx: x-qr * k, dy: y-qr * k,
    image(bytes(qr), format: "svg", width: cote-qr * k))
}

// Dessine la carte si la page web a pu la dessiner, sinon le bloc d'attente
#if carte-disponible {
  bloc-carte(
    carte-titre,
    carte-indicateur,
    carte-bornes,
    carte-couleurs,
    carte-carreaux,
    carte-imputes,
    carte-source,
    qr-carte-svg,
    carte-avec-carreaux,
  )
} else {
  bloc-carte-attente(carte-raison)
}

// Dessine le bloc naissances et deces, sous la carte, sur la meme largeur
#let bloc-naissances() = {
  let x = x-colonne-droite
  let largeur = largeur-colonne
  // Aligne le bas du cadre sur celui de la pyramide, a un ecart au-dessus du bloc
  // du lieu de travail ; la carte prend la place restante au-dessus
  let hauteur = hauteur-naissances
  let y = bas-blocs - hauteur-bas - ecart-blocs - hauteur
  cadre-bloc(x, y, largeur, hauteur, [Naissances et décès])
  place(top + left, dx: (x + 27pt) * k, dy: (y + 100pt) * k,
    image-fichier("tmp/naissances_deces.svg", width: (largeur - 54pt) * k))

  // Ecrit "en nombre" en haut a gauche du graphique, puis la legende des deux
  // courbes en haut a droite, aux couleurs du graphique
  place(top + left, dx: (x + 27pt + 91pt) * k, dy: (y + 111.5pt) * k, text(
    size: 20pt * k, fill: gris-g7, top-edge: "cap-height", bottom-edge: "baseline",
    [en nombre]))
  legende-ligne(x + largeur - 39pt, y + 118pt, (
    ("trait", bleu-b7, [Naissances domiciliées]),
    ("trait", rouge-r4, [Décès domiciliés]),
  ))

  // Ecrit la source en bas a gauche du bloc
  source-bloc(x, y, hauteur, [Insee, État civil.])
}

#bloc-naissances()

// Dessine le bloc du lieu de travail, a droite du bloc des trajets, a la meme hauteur :
// la part des actifs qui travaillent dans leur commune de residence, en gros, suivie
// d'une phrase ; dessous, une barre qui montre cette part, en bleu, et celle des
// actifs qui travaillent ailleurs, en rouge
#let bloc-travail(millesime, avec-actifs, part, valeur, phrases) = {
  let x = x-colonne-droite
  let largeur = largeur-colonne
  // Aligne le cadre sur le bloc des trajets, cale sur le bas de la grille
  let hauteur = hauteur-bas
  let y = bas-blocs - hauteur
  cadre-bloc(x, y, largeur, hauteur, [Lieu de travail en #millesime])

  if not avec-actifs {
    // Ecrit un message a la place du contenu quand le territoire ne compte aucun actif,
    // a 46 pt pour qu'il tienne sur une ligne, centre entre le titre et la source
    texte-centre(x, largeur, y + 188pt, 46pt, "regular", black,
      [Pas d’actif de 15 ans ou plus ayant un emploi])
  } else {
    // Definit la zone du contenu, avec une marge de 60 pt de chaque cote
    let x-contenu = x + 60pt
    let largeur-contenu = largeur - 120pt

    // Ecrit la part en gras et en bleu, puis la phrase sur deux lignes a sa droite ;
    // les deux sont centrees ensemble en hauteur dans la zone situee sous le titre
    place(top + left, dx: x-contenu * k, dy: (y + 90pt) * k,
      block(width: largeur-contenu * k, height: 130pt * k, align(horizon, grid(
        columns: 2,
        column-gutter: 35pt * k,
        align: horizon,
        text(
          size: 90pt * k,
          weight: "bold",
          fill: bleu-b7,
          top-edge: "cap-height",
          bottom-edge: "baseline",
          part
        ),
        {
          set text(size: 30pt * k, top-edge: "ascender", bottom-edge: "descender")
          set par(leading: 5pt * k)
          phrases.slice(0, 2).join(linebreak())
        },
      ))))

    // Dessine la barre aux bouts arrondis : le fond rouge pour tous les actifs, puis
    // par-dessus la part bleue de ceux qui travaillent dans leur commune
    let y-barre = y + 228pt
    let hauteur-barre = 32pt
    let barre(longueur, couleur) = place(top + left, dx: x-contenu * k, dy: y-barre * k,
      rect(
        width: longueur * k,
        height: hauteur-barre * k,
        radius: hauteur-barre / 2 * k,
        fill: couleur,
      ))
    barre(largeur-contenu, rouge-r4)
    if valeur > 0 {
      barre(valeur * largeur-contenu, bleu-b7)
    }

    // Ecrit sous la barre le lieu de la part bleue, a gauche, et "ailleurs", a droite
    let libelle(alignement, couleur, contenu) = place(top + left,
      dx: x-contenu * k,
      dy: (y-barre + hauteur-barre + 12pt) * k,
      block(width: largeur-contenu * k, align(alignement, text(
        size: 32pt * k,
        fill: couleur,
        top-edge: "ascender",
        bottom-edge: "descender",
        contenu
      ))))
    libelle(left, bleu-b7, phrases.at(2))
    libelle(right, rouge-r4, [ailleurs])
  }

  // Ecrit la source en bas a gauche du bloc
  source-bloc(x, y, hauteur, source-rp)
}

#bloc-travail(
  millesime-travail,
  avec-actifs,
  part-dans-commune,
  valeur-dans-commune,
  phrases-travail,
)

// Dessine le bloc des groupes socioprofessionnels, en haut de la colonne de gauche
// de la page 2
#let bloc-pcs(millesime) = {
  let x = x-colonne-gauche
  let largeur = largeur-colonne
  let y = haut-blocs
  let hauteur = hauteur-pcs
  cadre-bloc(x, y, largeur, hauteur, [Professions en #millesime])
  place(top + left, dx: (x + 27pt) * k, dy: (y + 100pt) * k,
    image-fichier("tmp/pcs.svg", width: (largeur - 54pt) * k))

  // Ecrit la source en bas a gauche du bloc
  source-bloc(x, y, hauteur, source-rp)
}

// Dessine le bloc entreprises, dans la colonne de gauche de la page 2, sous les
// groupes socioprofessionnels
#let bloc-entreprises(creations, mot, millesime, ei, mot-ei) = {
  let x = x-colonne-gauche
  let largeur = largeur-colonne
  // Place le cadre sous le bloc des groupes socioprofessionnels
  let y = haut-blocs + hauteur-pcs + ecart-blocs
  // Donne au bloc la hauteur commune des quatre petits blocs de la page 2
  let hauteur = hauteur-petit-bloc
  cadre-bloc(x, y, largeur, hauteur, [Entreprises en #millesime])

  // Place le pictogramme, recolore
  place(top + left, dx: (x + 120pt) * k, dy: (y + 145pt) * k,
    picto("img/entreprise.svg", height: 200pt * k))

  // Ecrit le nombre de creations en gras, suivi du mot, a droite du pictogramme ;
  // si la ligne est trop longue, le mot passe sous le nombre. Ecrit dessous, a
  // la moitie de la taille, le nombre d'entreprises individuelles, s'il est connu
  contenu-ajuste(x + 380pt, y + 110pt, 620pt, 270pt, taille-max: 70, {
    [#strong(creations) #mot]
    if ei != "" {
      parbreak()
      text(size: 0.5em, [dont #strong(ei) #mot-ei])
    }
  })

  // Ecrit la source en bas a gauche du bloc
  source-bloc(x, y, hauteur, [Insee, Système d’information sur la démographie d’entreprises (Side).])
}

// Dessine le bloc des emplois par secteur, sous le bloc entreprises
#let bloc-emplois(millesime, total, mot) = {
  let x = x-colonne-gauche
  let largeur = largeur-colonne
  // Place le cadre sous le bloc entreprises
  let y = haut-blocs + hauteur-pcs + ecart-blocs + pas-petit-bloc
  // Arrete le cadre au bas de la grille, au-dessus du QR code
  let hauteur = bas-blocs - y
  cadre-bloc(x, y, largeur, hauteur, [Emplois en #millesime])

  // Ecrit le nombre total d'emplois du territoire sous le titre
  texte-centre(x, largeur, y + 100pt, 55pt, "regular", black, [#strong(total) #mot])

  // Place le graphique sous le nombre total
  place(top + left, dx: (x + 27pt) * k, dy: (y + 190pt) * k,
    image-fichier("tmp/emplois.svg", width: (largeur - 54pt) * k))

  // Ecrit la legende en haut a droite du graphique : le territoire en bleu, la zone
  // de comparaison en rouge ; aucune legende sans comparaison (France)
  if nom-comparaison-emplois != "" {
    legende-ligne(x + largeur - 39pt, y + 208pt, (
      ("carre", bleu-b7, nom-court),
      ("carre", rouge-r4, nom-comparaison-emplois),
    ))
  }

  // Ecrit la source en bas a gauche du bloc
  source-bloc(x, y, hauteur, source-rp)
}

// Dessine le bloc salaires, en haut de la colonne de droite de la page 2, sur le
// modele du bloc pauvrete : le pictogramme a gauche, puis le territoire, en bleu,
// et la zone de comparaison, en rouge, chacun son nom sur une ligne, puis sa barre
// et son montant en dessous
#let bloc-salaires(
  titre, salaire, salaire-comparaison, valeur, valeur-comparaison, nom, nom-comparaison,
) = context {
  let x = x-colonne-droite
  let largeur = largeur-colonne
  let y = haut-blocs
  let hauteur = hauteur-petit-bloc
  cadre-bloc(x, y, largeur, hauteur, titre)

  // Ecrit le sous-titre sous le titre
  texte-centre(x, largeur, y + 88pt, 34pt, "regular", black, [Mensuels moyens])

  // Place le pictogramme, recolore
  place(top + left, dx: (x + 46pt) * k, dy: (y + 113pt) * k,
    picto("img/salaire.svg", height: 229pt * k))

  // Definit la zone du contenu, a droite du pictogramme, jusqu'a 40 pt du bord droit
  let x-contenu = x + 300pt
  let largeur-contenu = largeur - 340pt

  // Donne les tailles des noms, de 5 pt en 5 pt, de 34 a 24 pt
  let tailles-noms = (34pt, 29pt, 24pt)

  if salaire-comparaison == "" {
    // Sans zone de comparaison (France) ou sans son montant, une seule ligne, sans
    // barre : une barre seule ne comparerait rien ; ~ place une espace insecable
    // avant les deux-points
    if salaire == "" {
      texte-ligne(x-contenu, y + 240pt, "regular", [Donnée non disponible])
    } else {
      contenu-ajuste(x-contenu, y + 140pt, largeur-contenu, 200pt, [#nom~: #strong(salaire)])
    }
  } else {
    // Calcule la longueur de la plus grande barre : toute la largeur du contenu,
    // moins l'ecart de 18 pt et le plus large des montants ecrits, pour qu'un montant
    // a cinq chiffres tienne aussi dans le bloc
    let montants = (salaire, salaire-comparaison).filter(m => m != "")
    let largeur-montant = calc.max(..montants.map(m => measure(style-ligne("bold", m)).width))
    let longueur-max = largeur-contenu - 18pt - largeur-montant / k

    // Dessine une barre fine de longueur proportionnelle au montant, suivie du montant
    // en gras ; le plus grand des deux montants donne la barre la plus longue
    let valeur-max = if valeur == none { valeur-comparaison } else { calc.max(valeur, valeur-comparaison) }
    let barre(y-centre, valeur, texte, couleur) = {
      let longueur = valeur / valeur-max * longueur-max
      place(top + left, dx: x-contenu * k, dy: (y-centre - 13pt) * k,
        rect(width: longueur * k, height: 26pt * k, radius: 13pt * k, fill: couleur))
      texte-ligne(x-contenu + longueur + 18pt, y-centre, "bold", texte)
    }

    // Ecrit le territoire, en bleu, puis la zone de comparaison, en rouge
    nom-ajuste(x-contenu, y + 152pt, largeur-contenu, tailles-noms, nom)
    if valeur == none {
      texte-ligne(x-contenu, y + 216pt, "regular", [Donnée non disponible])
    } else {
      barre(y + 216pt, valeur, salaire, bleu-b7)
    }
    nom-ajuste(x-contenu, y + 252pt, largeur-contenu, tailles-noms, nom-comparaison)
    barre(y + 316pt, valeur-comparaison, salaire-comparaison, rouge-r4)
  }

  // Ecrit la source en bas a gauche du bloc
  source-bloc(x, y, hauteur, [Insee, Base tous salariés (BTS).])
}

// Dessine le bloc pauvrete, dans la colonne de droite de la page 2, sous les salaires
#let bloc-pauvrete(
  titre, taux, taux-france, valeur, valeur-france, nom, nom-comparaison, france-seule,
) = {
  let x = x-colonne-droite
  let largeur = largeur-colonne
  // Place le cadre sous le bloc salaires
  let y = haut-blocs + pas-petit-bloc
  let hauteur = hauteur-petit-bloc
  cadre-bloc(x, y, largeur, hauteur, titre)

  // Definit la zone du contenu, avec une marge de 40 pt de chaque cote
  let x-contenu = x + 40pt
  let largeur-contenu = largeur - 80pt

  // Donne les tailles des noms, de 5 pt en 5 pt, de 40 a 25 pt
  let tailles-noms = (40pt, 35pt, 30pt, 25pt)

  // Dessine une barre de longueur proportionnelle au taux, suivie du taux en gras ;
  // le plus grand des deux taux donne la barre la plus longue
  let longueur-max = 760pt
  let valeur-max = if valeur == none { valeur-france } else { calc.max(valeur, valeur-france) }
  let barre(y-centre, valeur, texte, couleur) = {
    let longueur = valeur / valeur-max * longueur-max
    place(top + left, dx: x-contenu * k, dy: (y-centre - 16pt) * k,
      rect(width: longueur * k, height: 32pt * k, radius: 16pt * k, fill: couleur))
    texte-ligne(x-contenu + longueur + 18pt, y-centre, "bold", texte)
  }

  if france-seule {
    // Pour la France, seulement la ligne de la France metropolitaine, sans barre :
    // une barre seule ne comparerait rien ; ~ place une espace insecable avant les deux-points
    contenu-ajuste(x-contenu, y + 95pt, largeur-contenu, 275pt,
      [France métropolitaine~: #strong(taux-france)])
  } else {
    // Ecrit le territoire, en bleu, puis la zone de comparaison, en rouge :
    // chacun son nom sur une ligne, puis sa barre et son taux en dessous
    nom-ajuste(x-contenu, y + 128pt, largeur-contenu, tailles-noms, nom)
    if valeur == none {
      texte-ligne(x-contenu, y + 205pt, "regular", [Donnée non disponible])
    } else {
      barre(y + 205pt, valeur, taux, bleu-b7)
    }
    nom-ajuste(x-contenu, y + 235pt, largeur-contenu, tailles-noms, nom-comparaison)
    barre(y + 312pt, valeur-france, taux-france, rouge-r4)
  }

  // Ecrit la source en bas a gauche du bloc
  source-bloc(x, y, hauteur, [Insee, Fichier localisé social et fiscal (Filosofi).])
}

// Dessine le bloc equipements, dans la colonne de droite de la page 2, sous le bloc pauvrete
#let bloc-equipements(millesime, lignes) = {
  let x = x-colonne-droite
  let largeur = largeur-colonne
  // Place le cadre sous le bloc pauvrete
  let y = haut-blocs + 2 * pas-petit-bloc
  let hauteur = hauteur-petit-bloc
  cadre-bloc(x, y, largeur, hauteur, [Établissements scolaires en #millesime],
    taille-titre: 55pt)

  // Place le pictogramme, recolore
  place(top + left, dx: (x + 120pt) * k, dy: (y + 134pt) * k,
    picto("img/ecole.svg", height: 220pt * k))

  // Ecrit les groupes dans un tableau a deux colonnes, a droite du pictogramme :
  // les nombres alignes a droite, pour que unites, dizaines et centaines tombent
  // les unes sous les autres, puis les mots alignes a gauche
  let cellules = lignes.map(((nombre, mot)) => (strong(nombre), mot)).flatten()
  place(top + left, dx: (x + 420pt) * k, dy: (y + 109pt) * k, {
    // Resserre l'interligne : chaque ligne s'arrete a la ligne de base, plus un petit ecart
    set text(
      size: 60pt * k,
      top-edge: "ascender",
      bottom-edge: "baseline",
      number-width: "tabular",
    )
    grid(
      columns: 2,
      align: (right, left),
      column-gutter: 20pt * k,
      row-gutter: 12pt * k,
      ..cellules
    )
  })

  // Ecrit la source en bas a gauche du bloc
  source-bloc(x, y, hauteur, [Insee, Base permanente des équipements (BPE).])
}

// Lit la silhouette d'enfant une seule fois, pour la recolorer ensuite
#let svg-enfant = lire("img/enfant.svg")

// Dessine une silhouette d'enfant dans la couleur donnee, en remplacant le noir du SVG
#let enfant(couleur, hauteur) = image(
  bytes(svg-enfant.replace("#000000", couleur.to-hex())),
  format: "svg",
  height: hauteur * k,
)

// Dessine le bloc familles, dans la colonne de droite de la page 2, sous le bloc
// equipements
#let bloc-familles(millesime, disponible, nb-traditionnelle, nb-monoparentale, nb-recomposee) = {
  let x = x-colonne-droite
  let largeur = largeur-colonne
  // Place le cadre sous le bloc equipements
  let y = haut-blocs + 3 * pas-petit-bloc
  // Donne au bloc la hauteur des blocs du bas de la page 1
  let hauteur = hauteur-bas
  // Reduit la taille de ce titre a 55 pt pour qu'il tienne sur une ligne
  cadre-bloc(x, y, largeur, hauteur, [Composition des familles en #millesime],
    taille-titre: 55pt)

  // Ecrit un message a la place du contenu si la donnee n'est pas disponible
  if not disponible {
    texte-centre(x, largeur, y + 180pt, 55pt, "regular", black, [Donnée non disponible])
  } else {
    // Definit les couleurs des types de famille, dans l'ordre d'affichage :
    // bleu, rouge et gris, comme le veut la charte pour trois categories
    let couleurs = (
      traditionnelle: bleu-b7,
      monoparentale: rouge-r4,
      recomposee: rgb("#949494"),
    )

    // Ecrit la phrase d'introduction en noir sur une ligne, son debut en gras
    texte-centre(x, largeur, y + 100pt, 38pt, "regular", black,
      [*Sur dix enfants*, nombre qui vivent dans une famille~:])

    // Centre dans le cadre le groupe des types (300 pt) et des silhouettes (405 pt)
    let x-gauche = x + 180pt
    let x-silhouettes = x-gauche + 335pt

    // Ecrit un type de famille, aligne a droite contre les silhouettes, dans sa couleur
    let type-famille(rang, couleur, contenu) = place(top + left,
      dx: x-gauche * k,
      dy: (y + 170pt + rang * 52pt) * k,
      block(width: 300pt * k, align(right, text(
        size: 38pt * k,
        weight: "semibold",
        fill: couleur,
        top-edge: "ascender",
        bottom-edge: "descender",
        contenu
      ))))

    // Ecrit seulement les types qui ont au moins une silhouette : un mot sans
    // silhouette de sa couleur est omis, et les types suivants remontent d'un rang
    let types = (
      (nb-traditionnelle, couleurs.traditionnelle, [Traditionnelle]),
      (nb-monoparentale, couleurs.monoparentale, [Monoparentale]),
      (nb-recomposee, couleurs.recomposee, [Recomposée]),
    ).filter(t => t.at(0) > 0)
    for (rang, t) in types.enumerate() {
      type-famille(rang, t.at(1), t.at(2))
    }

    // Range les couleurs des dix silhouettes : traditionnelles, monoparentales puis recomposees
    let suite = (
      (couleurs.traditionnelle,) * nb-traditionnelle
        + (couleurs.monoparentale,) * nb-monoparentale
        + (couleurs.recomposee,) * nb-recomposee
    )

    // Dessine les silhouettes de 70 pt sur deux rangees de cinq, espacees de 81 pt et 80 pt,
    // pour laisser la place de la source
    for (i, couleur) in suite.enumerate() {
      let colonne = calc.rem(i, 5)
      let rangee = calc.floor(i / 5)
      place(top + left,
        dx: (x-silhouettes + colonne * 81pt) * k,
        dy: (y + 172pt + rangee * 80pt) * k,
        enfant(couleur, 70pt))
    }
  }

  // Ecrit la source en bas a gauche du bloc
  source-bloc(x, y, hauteur, source-rp)
}

// Dessine le bloc des proprietaires, dans la colonne de droite de la page 2, sous le
// bloc familles : la part des proprietaires parmi les residences principales du
// territoire, en bleu, puis celle de la zone de comparaison, en rouge, sur le modele
// du bloc pauvrete
#let bloc-proprietaires(
  millesime, avec-residences, part, part-comparaison, valeur, valeur-comparaison,
  nom, nom-comparaison, france-seule,
) = {
  let x = x-colonne-droite
  let largeur = largeur-colonne
  // Place le cadre sous le bloc familles
  let y = haut-blocs + 3 * pas-petit-bloc + hauteur-bas + ecart-blocs
  // Arrete le cadre au bas de la grille, au-dessus du QR code : 316,1 pt de haut
  let hauteur = bas-blocs - y
  // Reduit la taille de ce titre a 64 pt pour laisser de la place aux barres
  cadre-bloc(x, y, largeur, hauteur, [Propriétaires en #millesime], taille-titre: 64pt)

  // Ecrit le champ sous le titre
  texte-centre(x, largeur, y + 80pt, 36pt, "regular", black, [parmi les résidences principales])

  // Definit la zone du contenu, avec une marge de 40 pt de chaque cote
  let x-contenu = x + 40pt
  let largeur-contenu = largeur - 80pt

  // Ecrit les noms, les barres et les parts plus petits que dans le bloc pauvrete,
  // pour tenir dans la hauteur du bloc : noms de 5 pt en 5 pt, de 31 a 21 pt
  let tailles-noms = (31pt, 26pt, 21pt)

  // Dessine une barre de longueur proportionnelle a la part, suivie de la part en gras ;
  // la plus grande des deux parts donne la barre la plus longue
  let longueur-max = 760pt
  let valeur-max = calc.max(valeur, valeur-comparaison)
  let barre(y-centre, valeur, texte, couleur) = {
    let longueur = valeur / valeur-max * longueur-max
    place(top + left, dx: x-contenu * k, dy: (y-centre - 14pt) * k,
      rect(width: longueur * k, height: 28pt * k, radius: 14pt * k, fill: couleur))
    texte-ligne(x-contenu + longueur + 18pt, y-centre, "bold", texte, taille: 40pt, hauteur: 52pt)
  }

  if not avec-residences {
    // Ecrit un message a la place des barres quand le territoire ne compte aucune
    // residence principale
    texte-centre(x, largeur, y + 170pt, 46pt, "regular", black, [Aucune résidence principale])
  } else if france-seule {
    // Pour la France, seulement une ligne, sans barre : une barre seule ne comparerait
    // rien ; ~ place une espace insecable avant les deux-points
    contenu-ajuste(x-contenu, y + 128pt, largeur-contenu, 140pt, [#nom~: #strong(part)])
  } else {
    // Ecrit le territoire, en bleu, puis la zone de comparaison, en rouge :
    // chacun son nom sur une ligne, puis sa barre et sa part en dessous
    nom-ajuste(x-contenu, y + 128pt, largeur-contenu, tailles-noms, nom)
    barre(y + 183pt, valeur, part, bleu-b7)
    nom-ajuste(x-contenu, y + 203pt, largeur-contenu, tailles-noms, nom-comparaison)
    barre(y + 258pt, valeur-comparaison, part-comparaison, rouge-r4)
  }

  // Ecrit la source en bas a gauche du bloc
  source-bloc(x, y, hauteur, source-rp)
}

// Dessine la page 2, pour un territoire de 2 000 habitants ou plus
#if deux-pages {
  // Passe a la page 2 et y redessine l'en-tete et le pied de page de la page 1
  pagebreak()
  entete(nom-territoire)
  pied()

  // Dessine les blocs de la page 2
  bloc-entreprises(creations, mot-creations, millesime-creations, creations-ei, mot-creations-ei)
  bloc-pcs(millesime-pcs)
  bloc-emplois(millesime-emplois, total-emplois, mot-emplois)
  bloc-equipements(millesime-equipements, (
    (nb-ecoles, mot-ecoles),
    (nb-colleges, mot-colleges),
    (nb-lycees, mot-lycees),
  ))
  // Nomme la zone du montant par le nom court du territoire
  bloc-salaires(
    titre-salaires,
    salaire,
    salaire-comparaison,
    valeur-salaire,
    valeur-salaire-comparaison,
    nom-court,
    nom-comparaison-salaires,
  )
  // Nomme la zone du taux par le nom court du territoire
  bloc-pauvrete(
    titre-pauvrete,
    taux-pauvrete,
    taux-pauvrete-france,
    valeur-pauvrete,
    valeur-pauvrete-france,
    nom-court,
    nom-comparaison-revenus,
    pauvrete-france-seule
  )
  bloc-familles(
    millesime-familles,
    familles-disponibles,
    nb-traditionnelle,
    nb-monoparentale,
    nb-recomposee,
  )
  bloc-proprietaires(
    millesime-proprietaires,
    avec-residences,
    part-proprietaires,
    part-proprietaires-comparaison,
    valeur-proprietaires,
    valeur-proprietaires-comparaison,
    nom-court,
    nom-comparaison-proprietaires,
    proprietaires-france-seule
  )
}
