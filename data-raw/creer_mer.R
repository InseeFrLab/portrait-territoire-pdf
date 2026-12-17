# Cree data/mer.gpkg : la mer autour de la France metropolitaine et des cinq
# departements d'outre-mer, en Web Mercator (EPSG:3857), la projection de la carte.
# La page (index.qmd) la dessine sous le fond Plan IGN, pour colorer en bleu la mer
# que le Plan IGN laisse en blanc au-dela de sa couverture.
#
# La mer de chaque territoire est un rectangle autour du territoire, moins la terre.
# La terre reunit les departements francais (contours IGN en pleine precision, via
# cartiflette) et les pays etrangers (Natural Earth au 1:50m, via rnaturalearthdata).
# La mer est ensuite reculee d'un kilometre vers le large : le fond IGN la recouvre la
# ou il dessine deja la mer, elle ne sert jamais a dessiner la cote.
#
# A relancer seulement si les contours des departements changent. Demande les
# packages cartiflette et rnaturalearthdata, qui ne servent qu'ici.

## Parametres ----

# Definit le millesime geographique des contours, celui des cartes
annee_geo <- 2026

# Definit l'agrandissement du rectangle autour de chaque territoire, de chaque cote,
# en part de sa plus grande dimension : assez pour couvrir la carte la plus large,
# celle du territoire entier, elargie aux proportions de la carte et a ses marges
agrandissement <- 0.6

# Definit le recul de la mer vers le large, en metres reels
recul_m <- 1000

# Definit les departements d'outre-mer, chacun traite comme un territoire a part
deps_outre_mer <- c(
  guadeloupe = "971", martinique = "972", guyane = "973", la_reunion = "974", mayotte = "976"
)

## Terres ----

# Lit les departements francais en pleine precision, en Web Mercator
cli::cli_alert_info("Lecture des départements en pleine précision ({annee_geo})")
departements <- cartiflette::carti_download(
  values = "France",
  borders = "DEPARTEMENT",
  filter_by = "FRANCE_ENTIERE",
  year = annee_geo,
  simplification = 0
) |>
  sf::st_transform(3857) |>
  sf::st_make_valid() |>
  dplyr::select(INSEE_DEP)

# Verifie que les cinq departements d'outre-mer sont presents
deps_absents <- setdiff(deps_outre_mer, departements$INSEE_DEP)
if (length(deps_absents) > 0) {
  cli::cli_abort("Départements absents des contours\u00a0: {deps_absents}.")
}

# Lit les pays etrangers de Natural Earth : tous les pays sauf la France, deja
# couverte par les departements
pays <- rnaturalearthdata::countries50
if (!"adm0_a3" %in% names(pays)) {
  cli::cli_abort("Colonne {.field adm0_a3} absente des pays de Natural Earth.")
}
pays <- pays |>
  sf::st_as_sf() |>
  dplyr::filter(adm0_a3 != "FRA") |>
  sf::st_make_valid() |>
  dplyr::select(adm0_a3)

## Mer ----

#' Construit la mer autour d'un territoire
#'
#' Trace un rectangle autour des departements du territoire, agrandi de chaque cote,
#' puis lui retire la terre qu'il contient (departements francais et pays etrangers),
#' elargie du recul : la mer s'arrete au recul des cotes.
#'
#' @param deps_territoire Codes des departements du territoire.
#' @return La geometrie de la mer, en EPSG:3857.
construire_mer <- function(deps_territoire) {
  # Agrandit l'emprise du territoire de chaque cote
  emprise <- departements |>
    dplyr::filter(INSEE_DEP %in% deps_territoire) |>
    sf::st_bbox()
  marge <- agrandissement * max(
    emprise[["xmax"]] - emprise[["xmin"]],
    emprise[["ymax"]] - emprise[["ymin"]]
  )
  rectangle <- sf::st_bbox(
    c(
      xmin = emprise[["xmin"]] - marge, ymin = emprise[["ymin"]] - marge,
      xmax = emprise[["xmax"]] + marge, ymax = emprise[["ymax"]] + marge
    ),
    crs = sf::st_crs(3857)
  ) |>
    sf::st_as_sfc()

  # Convertit le recul en unites Web Mercator, a la latitude du centre du rectangle :
  # un metre reel y vaut 1 / cos(latitude) unites
  latitude <- rectangle |>
    sf::st_centroid() |>
    sf::st_transform(4326) |>
    sf::st_coordinates()
  recul <- recul_m / cos(latitude[1, "Y"] * pi / 180)

  # Reunit la terre du rectangle : departements francais et pays etrangers ; la
  # simplifie au cinquieme du recul, pour accelerer le calcul sans changer le resultat
  voisins <- pays |>
    sf::st_filter(sf::st_transform(rectangle, 4326)) |>
    sf::st_transform(3857)
  terre <- c(
    sf::st_geometry(sf::st_filter(departements, rectangle)),
    sf::st_geometry(voisins)
  ) |>
    sf::st_union() |>
    sf::st_simplify(dTolerance = recul / 5)

  # Retire du rectangle la terre elargie du recul, puis separe les morceaux de mer
  mer <- sf::st_difference(rectangle, sf::st_buffer(terre, recul)) |>
    sf::st_cast("POLYGON")

  # Garde les seuls morceaux relies au large, qui touchent le bord du rectangle :
  # retire les fentes laissees a l'interieur des terres la ou les frontieres de
  # Natural Earth et celles de l'IGN ne se superposent pas
  relies <- lengths(sf::st_intersects(mer, sf::st_boundary(rectangle))) > 0
  cli::cli_alert_info("Morceaux de mer gardés\u00a0: {sum(relies)} sur {length(relies)}")
  sf::st_union(mer[relies])
}

# Construit la mer de la metropole (tous les departements hors outre-mer), puis
# celle de chaque departement d'outre-mer
territoires <- c(
  list(metropole = departements$INSEE_DEP[!startsWith(departements$INSEE_DEP, "97")]),
  as.list(deps_outre_mer)
)
mer <- purrr::imap(territoires, \(deps_territoire, nom) {
  cli::cli_alert_info("Construction de la mer\u00a0: {nom}")
  sf::st_sf(territoire = nom, geometry = construire_mer(deps_territoire))
}) |>
  dplyr::bind_rows()

## Enregistrement ----

# Verifie le resultat, puis l'enregistre dans data/
cli::cli_alert_info(
  "Territoires\u00a0: {nrow(mer)}, géométries valides\u00a0: {all(sf::st_is_valid(mer))}"
)
chemin_mer <- here::here("data", "mer.gpkg")
sf::st_write(mer, chemin_mer, delete_dsn = TRUE, quiet = TRUE)
cli::cli_alert_success(
  "Mer enregistrée\u00a0: {.file {chemin_mer}} ({round(file.size(chemin_mer) / 1e6, 1)} Mo)"
)
