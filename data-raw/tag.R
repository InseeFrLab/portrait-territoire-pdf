# Fabrique data/tag_<millesime>.rds : la table d'appartenance geographique des
# communes et des arrondissements municipaux, telechargee sur insee.fr et mise au
# format long. Chaque ligne relie une commune ou un arrondissement municipal (GEO) a
# un de ses territoires d'appartenance (GEO_END : departement, EPCI, region...),
# avec leurs libelles. La page (index.qmd) en tire la liste des territoires proposes,
# leurs libelles, le departement et l'EPCI des communes et les departements de chaque
# region.
#
# A relancer pour une nouvelle geographie, en changeant le millesime ci-dessous.
# Demande les packages httr2 et readxl.

## Parametres ----

# Definit le millesime de la table : celui de la geographie des donnees de Melodi
millesime_geo <- "2026"

## Telechargement ----

# Telecharge la table d'appartenance sur insee.fr, puis extrait le fichier Excel du zip
zip <- tempfile(fileext = ".zip")
httr2::request(glue::glue(
  "https://www.insee.fr/fr/statistiques/fichier/7671844/table-appartenance-geo-communes-{millesime_geo}.zip"
)) |>
  httr2::req_perform(path = zip)
fichiers_zip <- utils::unzip(zip, exdir = tempdir())
xlsx <- fichiers_zip[endsWith(fichiers_zip, ".xlsx")]
if (length(xlsx) != 1) {
  cli::cli_abort("Le zip doit contenir un seul fichier Excel\u00a0: {length(xlsx)} trouvé(s).")
}

## Lecture ----

# Lit les arrondissements municipaux et les communes, avec leurs territoires
# d'appartenance en colonnes ; ajoute a chaque commune sa propre commune (colonne COM),
# comme les arrondissements municipaux, et note le niveau de chaque ligne
tag_arm <- readxl::read_excel(xlsx, skip = 5, sheet = "ARM") |>
  dplyr::mutate(GEO_COM_ARM = "ARM")
tag_com <- readxl::read_excel(xlsx, skip = 5, sheet = "COM") |>
  dplyr::mutate(COM = CODGEO, GEO_COM_ARM = "COM")
tag_large <- dplyr::bind_rows(tag_arm, tag_com)

# Prepare le libelle des communes, absentes de la feuille des zones supra-communales
libelles_communes <- tag_com |>
  dplyr::count(CODGEO, LIBGEO, name = "NB_COM") |>
  dplyr::mutate(NIVGEO = "COM", VAR_LIB = "Commune", VAR_LIB_LONG = "Code géographique de la commune")

# Lit le libelle des territoires d'appartenance et celui de leur niveau, puis y ajoute
# les communes
niveaux <- readxl::read_excel(xlsx, skip = 5, sheet = "Variables")
libelles_territoires <- readxl::read_excel(xlsx, skip = 5, sheet = "Zones_supra_communales") |>
  dplyr::left_join(niveaux, by = c("NIVGEO" = "VAR_ID")) |>
  dplyr::bind_rows(libelles_communes) |>
  dplyr::select(
    GEO_OBJECT = NIVGEO, GEO = CODGEO, GEO_LIB = LIBGEO, GEO_OBJECT_LIB = VAR_LIB,
    GEO_OBJECT_LIB_LONG = VAR_LIB_LONG, NB_COM
  )

## Mise au format long ----

# Passe les territoires d'appartenance des colonnes aux lignes : une ligne par commune
# ou arrondissement municipal et par territoire d'appartenance, avec leurs libelles
tag_long <- tag_large |>
  dplyr::select(COM_ARM = CODGEO, LIB_COM_ARM = LIBGEO, GEO_COM_ARM, COM, dplyr::everything()) |>
  tidyr::pivot_longer(
    cols = -c(COM_ARM, LIB_COM_ARM, GEO_COM_ARM),
    names_to = "GEO_OBJECT",
    values_to = "GEO"
  ) |>
  dplyr::left_join(libelles_territoires, by = c("GEO_OBJECT", "GEO")) |>
  dplyr::select(
    GEO = COM_ARM, GEO_LABEL = LIB_COM_ARM, GEO_OBJECT = GEO_COM_ARM,
    GEO_OBJECT_END = GEO_OBJECT, GEO_END = GEO, GEO_END_LABEL = GEO_LIB,
    GEO_OBJECT_END_LABEL = GEO_OBJECT_LIB, GEO_OBJECT_END_LABEL_LONG = GEO_OBJECT_LIB_LONG
  )

## Enregistrement ----

# Enregistre la table dans data/, sous son millesime, puis supprime les fichiers
# telecharges
chemin_tag <- here::here("data", glue::glue("tag_{millesime_geo}.rds"))
saveRDS(tag_long, chemin_tag)
unlink(c(zip, fichiers_zip))
cli::cli_alert_success("Table d'appartenance enregistrée\u00a0: {.file {chemin_tag}}")
