# Cree config/configuration_cartofine.js : copie de la configuration de l'outil
# Cartofine d'insee.fr (indicateurs carroyes, sources des carreaux, couleurs, fonds
# de carte), que la page execute telle quelle. Telecharge le fichier publie avec la
# carte de Cartofine, l'enregistre sans le modifier, avec des fins de ligne LF, et
# signale ce qui manque parmi ce que la page lit. A relancer quand Cartofine change sa
# configuration.
#
# Packages : cli, glue, here, httr2, purrr

# Donne l'adresse du fichier de configuration publie avec la carte de Cartofine
url_configuration <- "https://www.insee.fr/fr/outil-interactif/7737357/js/configuration.js"

# Donne le fichier ecrit dans le projet, lu par index.qmd (chunk donnees-page)
fichier_configuration <- here::here("config", "configuration_cartofine.js")

# Liste les constantes de la configuration lues par la page (cellule cartofine du
# chunk carte-bibliotheques de index.qmd) ; a tenir a jour avec elle
constantes_lues <- c(
  "SOURCES", "INDICATORS_CONF", "TERRITORIES", "BACKGROUND_LIST",
  "DEFAULT_BACKGROUND", "DEFAULT_FILL_OPACITY", "GRID_LINE_WIDTH"
)

# Telecharge la configuration publiee, en 3 essais au plus ; s'arrete si le site ne
# repond pas
texte <- tryCatch(
  httr2::request(url_configuration) |>
    httr2::req_retry(max_tries = 3) |>
    httr2::req_perform() |>
    httr2::resp_body_string(encoding = "UTF-8"),
  error = \(erreur) cli::cli_abort(c(
    "Configuration de Cartofine non téléchargée depuis {.url {url_configuration}}.",
    "x" = conditionMessage(erreur)
  ))
)

# Ramene les fins de ligne a LF
texte <- gsub("\r\n", "\n", texte, fixed = TRUE)

# Signale les constantes lues par la page que la configuration ne definit pas, et
# l'absence de TILES_URL, l'adresse des carreaux donnee par la page ; la
# configuration est enregistree quand meme
definies <- purrr::map_lgl(constantes_lues, \(nom) {
  grepl(glue::glue("\\b(const|let|var)\\s+{nom}\\s*="), texte, perl = TRUE)
})
if (!all(definies)) {
  cli::cli_alert_warning(
    "Constantes lues par la page absentes de la configuration de Cartofine ({paste(constantes_lues[!definies], collapse = ', ')})."
  )
}
if (!grepl("TILES_URL", texte, fixed = TRUE)) {
  cli::cli_alert_warning(
    "Configuration de Cartofine sans {.code TILES_URL}, la page ne pourra plus donner l'adresse des fichiers de carreaux."
  )
}

# Enregistre la configuration telle quelle, en UTF-8, et dit si elle a change depuis
# la copie precedente
empreinte_avant <- if (file.exists(fichier_configuration)) {
  unname(tools::md5sum(fichier_configuration))
} else {
  NA_character_
}
writeBin(charToRaw(enc2utf8(texte)), fichier_configuration)
empreinte_apres <- unname(tools::md5sum(fichier_configuration))

if (is.na(empreinte_avant)) {
  cli::cli_alert_success("Configuration de Cartofine créée dans {.file config/configuration_cartofine.js}.")
} else if (empreinte_avant == empreinte_apres) {
  cli::cli_alert_info("Configuration de Cartofine inchangée depuis la copie précédente.")
} else {
  cli::cli_alert_success("Configuration de Cartofine mise à jour dans {.file config/configuration_cartofine.js}.")
}
