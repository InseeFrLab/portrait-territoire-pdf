// Tiles configuration

const SOURCES = {
    RP_IRIS: {
        id: "RP_IRIS",
        tiles_url: [`${TILES_URL}/rp_iris_2023.pmtiles`],
        libelle: "Insee, RP 2023 - Géographie au 01/01/2025",
        // Indicateur systématiquement affiché dans les popup au clic
        indicateur_reference_code: "POP",
        indicateur_reference_libelle: "Population",
        // Texte de groupe dans le menu déroulant
        label: "Recensement de la population 2023 (Iris)",
        avertissement: `
            Les données sont fournies avec un niveau de détail adapté à la finesse du découpage en Iris afin de garantir une assez bonne 
            robustesse.
            <br>
            Cette diffusion est assortie de la fourniture à l'utilisateur d'informations sur la qualité des données.
            Les indications sur la qualité des données fournies aident à connaître les limites de l'utilisation statistique et incitent à procéder, le cas échéant, 
            à des regroupements d'Iris.
            <br>Pour en savoir plus, se référer à la <a href="documentation.html#iris_label" target="_blank">documentation sur le label de qualité</a>
        `,
        champ: ["METRO", "GUADELOUPE", "MARTINIQUE", "REUNION", "GUYANE"],
        // Texte si on sort ce champ
        avertissement_champ: 
            "",
        legende_imputation: false,
        legende_na: true
    },
    FILOSOFI_CARREAUX: {
        id: "FILOSOFI_CARREAUX",
        tiles_url: [`${TILES_URL}/filosofi_2021_carreaux.pmtiles`],
        // Indicateur systématiquement affiché dans les popup au clic
        indicateur_reference_code: "ind",
        indicateur_reference_libelle: "Nombre d'individus au sens fiscal",
        // Libellé en attribution des cartes
        libelle: "Insee, Filosofi 2021",
        // Libellé pour les avertissements sur le champ géographique
        avertissement_champ: "Filosofi 2021",
        // Texte de groupe dans le menu déroulant
        label: "Filosofi 2021 (carreau 200m et 1km)",
        avertissement: `
            Sur certains carreaux, le nombre de ménages fiscaux peut être inférieur à 11, 
            seuil de confidentialité pour la source fiscale. 
            Dans ce cas, les valeurs du carreau ne sont pas diffusées en l'état. 
            Ces carreaux avec valeur imputée sont représentés hachurés.
        `,
        champ: ["METRO", "MARTINIQUE", "REUNION"],
        // Texte si on sort ce champ
        avertissement_champ: 
            "Les données issues de la source Filosofi sont disponibles uniquement pour la France métropolitaine, la Martinique et la Réunion.",
        legende_imputation: true,
        legende_na: false
    },
    RP_CARREAUX: {
        id: "RP_CARREAUX",
        tiles_url: [`${TILES_URL}/rp_2023_carreaux.pmtiles`],
        //tiles_url: [`data/rp_2023_carreaux.pmtiles`],
        libelle: "Insee, RP 2023",
        // Indicateur systématiquement affiché dans les popup au clic
        indicateur_reference_code: "pop",
        indicateur_reference_libelle: "Population municipale",
        // Texte de groupe dans le menu déroulant
        label: "Recensement de la population 2023 (carreau 1km)",
        avertissement: `
            Sur certains carreaux, pour garantir la confidentialité, l'information brute n'est pas diffusée.
            Dans ce cas, le carreau est représenté hachuré et la valeur diffusée est une valeur imputée.
        `,
        champ: ["METRO"],
        // Texte si on sort ce champ
        avertissement_champ: 
            "Les données issues du recensement de la population sont disponibles uniquement pour la France métropolitaine.",
        legende_imputation: true,
        legende_na: false
    }
};

// TODO fichier à part du pmtiles iris?
const COMMUNES_CONTOURS_LIBELLE = "Géographie au 01/01/2025";

// TODO fusionner avec la conf par source?
const TILES_BPE_URL = [`${TILES_URL}/bpe-2025_point_cluster.pmtiles`]

const SOURCES_GEOLOC = {
    BPE: {
        id: "BPE",
        // Libellé en attribution des cartes
        libelle: "Insee, BPE 2025",
        // trop long?
        //libelle: "Base permanente des équipements 2024",
        avertissement: `
            Les données sont référencées au 1er janvier 2025.
        `
    }
};

const DEFAULT_FILL_OPACITY = 0.8;

// Border of each carreau
const GRID_LINE_WIDTH = 0.5;
const EXTRA_TERRITORY_LINE_WIDTH = 3;

// Extra contours commune
const COMMUNE_LINE_WIDTH = 1.5;
const COMMUNE_LINE_COLOR = "#646363";

// Adresse search bar
const ZOOM_RESULT_GEOCODING = 13;
const ZOOM_RESULT_GEOCODING_MUNICIPALITY = 9;

// Color palette
// Nuancier 2024
const INSEE_COLOR_RED_7 = [
    '#FFE2E2', // R1
    '#FFB9BB', // R2
    '#FF848A', // R3
    '#FA5A5A', // R4
    '#E91422', // R5
    '#9E0C16', // R7
    '#520408' // R8
]

const INSEE_2_COLOR_3B4R = [

    '#145cbf', // R1
    '#268dff', // R2
    '#86c6ff', // R3
    '#fdf0c9', // R4
    '#FF848A', // R5
    '#E91422', // R7
    '#9E0C16' // R8
]

// Color for user interface
const INSEE_COLOR_B4 = '#286AC7';
const INSEE_COLOR_B5 = '#0F417A';
const INSEE_COLOR_R5 = '#5D1212';
const INSEE_COLOR_T5 = '#1c4b5f';
const INSEE_COLOR_J23 = '#ffda5a';
const INSEE_COLOR_B12 = '#AACAF1';
const INSEE_COLOR_T12 = '#71c3c7';

// Points
const POINTS_COLOR = '#001E63';
const POINTS_OPACITY = 1;

// NA
const INSEE_NA_COLOR = "#B2B2B2"; // gris 3

// Heatmap
const DEFAULT_COLOR_HEATMAP_5 = [
    'rgb(103,169,207)',
    'rgb(209,229,240)',
    'rgb(253,219,199)',
    'rgb(239,138,98)',
    'rgb(178,24,43)'
]

// 5 classes Insee "si pas de mer ou clair à l'intérieur de la carte"
const INSEE_COLOR_HEATMAP_BLUE_5 = [
    '#B5E1FF',
    '#55AAFF',
    '#2674DD',
    '#174695',
    '#001E63'
]

// 4 classes Insee "si pas de mer ou clair à l'intérieur de la carte"
const INSEE_COLOR_HEATMAP_BLUE_4 = [
    '#55AAFF',
    '#2674DD',
    '#174695',
    '#001E63'
]

// 5 classes Insee
const INSEE_COLOR_HEATMAP_RED_5 = [
    '#FFB9BB',
    '#FB5A5A',
    '#E91422',
    '#C4101D',
    '#78080F',
]

// 2 bornes négatives, 1 autour de 0, 2 positives :
const INSEE_COLOR_HEATMAP_RED_BLUE_5 = [
    '#268DFF',
    '#86C6FF',
    '#fdf0c9',
    '#FFB9BB',
    //'#FB5A5A'    
    '#C4101D'
]

// HEATMAP color choosen for application
const HEATMAP_COLORS = INSEE_COLOR_HEATMAP_BLUE_5;

/* Config points BPE */

const DOMAINES_GEOLOC = {
    BPE_COMMERCES: {
        id: "BPE_COMMERCES",
        label: "Commerces et services pour les particuliers"
    },
    BPE_SANTE: {
        id: "BPE_SANTE",
        label: "Santé"
    }, 
    BPE_ENSEIGNEMENT: {
        id: "BPE_ENSEIGNEMENT",
        label: "Enseignement et culture"
    },
};

const GEOLOC_INDICATORS_CONF = {
    // Commerces
    B104_B105: {
        source: SOURCES_GEOLOC.BPE,
        domaine: DOMAINES_GEOLOC.BPE_COMMERCES,
        libelle: 'Grande surface (hypermarché, supermarché)',
        definition: `
            <strong>Hypermarché et grand magasin (B104)</strong>
            <p>
            Ce sont les commerces de détail non-spécialisés à prédominance alimentaire (hypermarchés) ou 
            sans prédominance alimentaire (grands magasins) avec une surface de vente déclarée égale ou supérieure à 2500 m².            
            <br>(source : Sirus)
            </p>
            <strong>Supermarché et magasin multi-commerce (B105)</strong>
            <p>
            Ce sont les commerces de détail non-spécialisés à prédominance alimentaire avec une surface de vente déclarée entre 400 
            et 2500 m², réalisant un chiffre d’affaires alimentaire supérieur à 65 % des ventes (supermarchés) ou inférieur à 65% 
            (magasins multi-commerces).
            <br>(source : Sirus)
            </p>
        `,
        nb_points: 14000
    },
    B201_B202: {
        source: SOURCES_GEOLOC.BPE,
        domaine: DOMAINES_GEOLOC.BPE_COMMERCES,
        libelle: 'Épicerie, supérette',
        definition: `
            <strong>Supérette (B201)</strong>
            <br>
            <p>
            Ce sont les commerces de détail non spécialisés à prédominance alimentaire avec une surface de vente déclarée entre 120 et 400 m².
            <br>(source : Sirus)
            </p>
            <strong>Épicerie (B202)</strong>
            <br>
            <p>
            Ce sont les commerces de détail non spécialisés à prédominance alimentaire en surface de vente déclarée inférieure à 120 m².
            Les multiservices en zone rurale, à la fois épicerie, café, vente de tabac, vente de journaux, restaurant, etc. 
            n’apparaissent ici que si la déclaration effectuée à SIRENE mentionne l’activité d’épicerie en activité principale. 
        <br>(source : Sirus)
            </p>
        `,
        nb_points: 31000
    },
    B207: {
        source: SOURCES_GEOLOC.BPE,
        domaine: DOMAINES_GEOLOC.BPE_COMMERCES,
        libelle: 'Boulangerie-pâtisserie',
        definition: `
        Ce sont les commerces dédiés à la vente de produits de boulangerie (pain, viennoiserie, confiseries, quiches, tartes salées, etc.), artisanale ou pas, avec ou sans pâtisserie, et sans possibilité de consommer sur place.
        <br>Cette catégorie ne comprend ni la préparation, cuisson ou vente de pizzas à consommer sur place, à emporter ou livrées, ni la fabrication de quiches, tartes salées, tourtes et pizzas surgelées, ni les activités des salons de thé.
        <br>Cette catégorie ne comprend pas les confiseurs spécialisés.
        <br>(source : Sirus)
        `,
        valeur_etalon_heatmap: 100,
        nb_points: 45000
    },
    A501: {
        source: SOURCES_GEOLOC.BPE,
        domaine: DOMAINES_GEOLOC.BPE_COMMERCES,
        libelle: 'Coiffure',
        definition: `       	
        Cette catégorie comprend les salons de coiffure et l’activité de coiffure à domicile.
        <br>(source : Sirus)
        `,
        nb_points: 84000
    },
    B316: {
        source: SOURCES_GEOLOC.BPE,
        domaine: DOMAINES_GEOLOC.BPE_COMMERCES,
        libelle: 'Station-service',
        definition: `
        Ce sont les commerces de détail de carburant ayant vendu au moins 500 000 litres de carburant au cours de l’année n-1. 
        Les plus petites stations ne sont comprises que sur la base du volontariat.
        <br>
        (source : ministère de l’Économie et des Finances – data.gouv.fr pour la métropole - Sirus pour les Dom) 
        `,
        nb_points: 10000
    },
    B326: {
        source: SOURCES_GEOLOC.BPE,
        domaine: DOMAINES_GEOLOC.BPE_COMMERCES,
        libelle: 'Station de recharge de véhicules électriques',
        definition: `
        Il s’agit des stations disposant de bornes de recharges électriques ; chaque borne contenant un ou plusieurs points de recharge.

        La grande majorité des stations recharge sont dites « en itinérance » : elles permettent à l’utilisateur, 
        titulaire d’un contrat ou d’un abonnement avec un opérateur de mobilité, 
        d’accéder aux réseaux de recharge de différents aménageurs sans devoir s’inscrire préalablement auprès de l’opérateur 
        d’infrastructure de recharge du réseau visité. Cette possibilité permet à l’utilisateur de bénéficier des services de 
        recharge et de paiement via son opérateur de mobilité, lorsqu’il utilise occasionnellement un service de recharge d’un réseau
         tiers.
        <br>
        (source : IRVE)
        `,
        nb_points: 20000
    },
    // Santé
    D265: {
        source: SOURCES_GEOLOC.BPE,
        domaine: DOMAINES_GEOLOC.BPE_SANTE,
        libelle: 'Médecin généraliste',
        definition: `       	
        Il s’agit du lieu d’exercice des médecins généralistes. Certains peuvent disposer d’une compétence complémentaire particulière
         (acupuncteurs, homéopathes, allergologues, gynécologues, etc.), mais elle n’est pas reconnue comme leur spécialité dans le 
         RPPS. Ils exercent leur activité principale en libéral (en cabinet individuel ou de groupe ou en société).
        <br>(source : Répertoire partagé des professionnels de santé – RPPS) 
        `,
        nb_points: 31000
    },
    D277: {
        source: SOURCES_GEOLOC.BPE,
        domaine: DOMAINES_GEOLOC.BPE_SANTE,
        libelle: 'Chirurgien dentiste',
        definition: `        	
        Il s’agit du lieu d’exercice libéral des chirurgiens dentistes
        <br>(source : Répertoire partagé des professionnels de santé – RPPS) 
        `,
        nb_points: 21000
    },
    D279: {
        source: SOURCES_GEOLOC.BPE,
        domaine: DOMAINES_GEOLOC.BPE_SANTE,
        libelle: 'Masseur kinésithérapeute',
        definition: `
        Il s’agit du lieu d’exercice des masseurs et kinésithérapeutes exerçant leur activité principale en libéral 
        (en cabinet individuel ou de groupe ou en société).
        <br>(source : Répertoire partagé des professionnels de santé – RPPS) 
        `,
        nb_points: 41000
    },
    D281: {
        source: SOURCES_GEOLOC.BPE,
        domaine: DOMAINES_GEOLOC.BPE_SANTE,
        libelle: 'Infirmier',
        definition: `
        Il s’agit du lieu d’exercice des infirmiers exerçant leur activité principale en libéral (en cabinet individuel ou de groupe ou en société).
        <br>Les infirmiers psychiatriques sont absents de la BPE.
        <br>(source : Répertoire partagé des professionnels de santé – RPPS) 
        `,
        nb_points: 48000
    },
    D250: {
        source: SOURCES_GEOLOC.BPE,
        domaine: DOMAINES_GEOLOC.BPE_SANTE,
        libelle: 'Psychologue',
        definition: `
        Il s’agit du lieu d’exercice libéral des psychologues.
        <br>(source : Répertoire partagé des professionnels de santé – RPPS) 
        `,
        nb_points: 30000
    },
    D307: {
        source: SOURCES_GEOLOC.BPE,
        domaine: DOMAINES_GEOLOC.BPE_SANTE,
        libelle: 'Pharmacie',
        definition: `
        Une pharmacie est un établissement spécialisé dans la vente de médicaments, de produits paramédicaux, d’appareillages, 
        de produits d’hygiène et de produits vétérinaires, tout en offrant des conseils pharmaceutiques aux patients. 
        Ce type d’équipement inclut également les propharmacies.
        <br>(source : Fichier national des établissements sanitaires et sociaux – Finess) 
        `,
        nb_points: 21000
    },
    // Enseignement
    C107_C108_C109: {
        source: SOURCES_GEOLOC.BPE,
        domaine: DOMAINES_GEOLOC.BPE_ENSEIGNEMENT,
        libelle: 'École',
        definition: `
        <strong>École maternelle (C107)</strong>
        <br>
        <p>
        Ce sont les écoles disposant d’au moins une classe maternelle. Elles peuvent assurer tous les niveaux de maternelle 
        ou une partie, y compris les annexes d’ESPE, la maternelle d’application et spécialisée.
        <br>(source : Répertoire académique et ministériel sur les établissements du système éducatif – Ramsese)
        </p>
        <strong>École primaire (C108)</strong>
        <br>
        <p>
        Ce sont les écoles disposant d’au moins une classe maternelle et une classe élémentaire. Elles peuvent assurer tous les 
        niveaux maternelle et élémentaires ou une partie, y compris les annexes d’ESPE, l’école d’application, spécialisée ou 
        régionale.
        <br>(source : Répertoire académique et ministériel sur les établissements du système éducatif – Ramsese)
        </p>
        <strong>École élementaire (C109)</strong>
        <br>
        <p>
        Ce sont les écoles disposant d’au moins une classe élémentaire. Elles peuvent assurer tous les niveaux élémentaires ou une 
        partie, y compris les annexes d’ESPE, l’école élémentaire d’application, spécialisée ou régionale.
        <br>(source : Répertoire académique et ministériel sur les établissements du système éducatif – Ramsese)
        </p>
        `,
        nb_points: 46000
    },
    C201: {
        source: SOURCES_GEOLOC.BPE,
        domaine: DOMAINES_GEOLOC.BPE_ENSEIGNEMENT,
        libelle: 'Collège',
        definition: `
        Ce sont les collèges d’enseignement général, ainsi que les collèges d’enseignement spécialisé.
        <br> (source : Répertoire académique et ministériel sur les établissements du système éducatif – Ramsese)        
        `,
        nb_points: 7000
    },
    C301_C304: {
        source: SOURCES_GEOLOC.BPE,
        domaine: DOMAINES_GEOLOC.BPE_ENSEIGNEMENT,
        libelle: 'Lycée général et/ou technologique',
        definition: `
        <strong>Lycée D’enseignement général et/ou technologique (C301)</strong>
        <br>
        <p>
        Ce sont les lycées d’enseignement général, technologique, les lycées polyvalents et les écoles secondaires spécialisées.
        <br>(source : Répertoire académique et ministériel sur les établissements du système éducatif – Ramsese)   
        </p>
        <strong>Section d’enseignement général et technologique (C304)</strong>
        <br>
        <p>
        Cette catégorie indique la présence d’enseignement général et technologique au sein d’un lycée professionnel.
        <br>(source : Répertoire académique et ministériel sur les établissements du système éducatif – Ramsese)   
        </p>
        `,
        nb_points: 2900
    },
    C302_C303_C305: {
        source: SOURCES_GEOLOC.BPE,
        domaine: DOMAINES_GEOLOC.BPE_ENSEIGNEMENT,
        libelle: 'Lycée d\'enseignement professionnel ou agricole',
        definition: `
        <strong>Lycée d’enseignement professionnel (C302)</strong>
        <br>
        <p>
        Ce sont les lycées d’enseignement professionnel, les écoles de métiers et les écoles professionnelles spécialisées.
        <br>Ces établissements ne sont pas sous la tutelle du ministère de l’agriculture.
        <br>(source : Répertoire académique et ministériel sur les établissements du système éducatif – Ramsese)
        </p>
        <strong>Lycée d’enseignement technique et/ou professionnel agricole (C303)</strong>
        <br>
        <p>
        Ce sont des établissements d’enseignement sous tutelle du ministère de l’agriculture.
        Cette catégorie intègre aussi les maisons familiales et rurales et les autres établissements d’enseignement agricole privé.
        <br>(source : Direction générale de l’enseignement et de la recherche du ministère de l’Agriculture – DGER) 
        </p>
        <strong>SEP section d’enseignement professionnel (C305)</strong>
        <br>
        <p>
        Cette catégorie indique la présence d’enseignement professionnel au sein d’un lycée d’enseignement général et/ou technologique.
        </p>
        <br>(source : Répertoire académique et ministériel sur les établissements du système éducatif – Ramsese)        
        `,
        nb_points: 2900
    },
    F307: {
        source: SOURCES_GEOLOC.BPE,
        domaine: DOMAINES_GEOLOC.BPE_ENSEIGNEMENT,
        libelle: 'Bibliothèque',
        definition: `
        Cette catégorie regroupe l’ensemble des points d’accès au livre (médiathèque, bibliothèque, point lecture, dépôt lecture…) 
        relevant des collectivités territoriales : bibliothèques publiques de statut départemental, municipal, intercommunal et 
        municipal classé (central ou annexe). Ces points d’accès au livre sont ouverts à tous et permettent la consultation sur place
         et le prêt à domicile.
        <br>Cette catégorie ne comprend pas les bibliothèques nationales sous tutelle directe du ministère de la Culture 
        (ex. la Bibliothèque nationale de France, la Bibliothèque publique d’information…).
        <br>(source : ministère de la Culture – DEPSD) 
        `,
        nb_points: 15700
    },
}

const INDICATORS_CONF = {
    // RP Iris
    densite_population: {
        "source": SOURCES.RP_IRIS,
        "libelle": "Densité de population (hab/km²)",
        "definition": `
            Pour les Iris et les communes, la superficie correspond à la surface géométrique issue de l'exploitation des couches cartographiques 
            de la BDTopo founies par l'IGN. 
            Pour les départements, sont ajoutés la partie française du Lac Léman ainsi que celle de l'étang de Berre.
        `,
        "formule": "(population) / (superficie)",
        "numerator": "POP",
        "denominator": "SUPERFICIE",
        "exploitation": "PRINC",
        "classes": [50,100,500,5000,10000,15000],
        "palette": INSEE_COLOR_RED_7
    },
    indice_de_vieillissement: {
        "source": SOURCES.RP_IRIS,
        "libelle": "Indice de vieillissement",
        "definition": `
        Nombre de 65 ans et plus pour 100 personnes âgées de moins de 20 ans.
        Un indice autour de 100 indique que les 65 ans et plus et les moins de 20 ans sont présents dans à peu près les mêmes proportions sur le territoire ; 
        plus l’indice est faible plus le rapport est favorable aux jeunes, plus il est élevé plus il est favorable aux personnes âgées.
        `,
        "formule": "(population des 65 ans ou plus) / (population des moins de 20 ans) * 100",
        "numerator": "POP65P",
        "denominator": "POP0019",
        "exploitation": "PRINC",
        "percentage": true, //TODO buggé si false : revoir si ce param est vraiment utile?
        "classes": [60,75,90,110,135,185],
        "palette": INSEE_2_COLOR_3B4R
    },
    part_des_etrangers: {
        "source": SOURCES.RP_IRIS,
        "libelle": "Part de la population étrangère (%)",
        "definition": "Part de la population étrangère (%)",
        "formule": "(population des étrangers) / (population)",
        "numerator": "POP_ETR",
        "denominator": "POP",
        "exploitation": "PRINC",
        "percentage": true,
        "classes": [2, 5, 10, 20, 30, 70],
        "palette": INSEE_COLOR_RED_7
    },
    part_des_residences_principales: {
        "source": SOURCES.RP_IRIS,
        "libelle": "Part des résidences principales (%)",
        "definition": "Part des résidences principales (%)",
        "formule": "(nombre de résidences principales) / (nombre de logements)",
        "numerator": "RP",
        "denominator": "LOG",
        "exploitation": "PRINC",
        "percentage": true,
        "classes": [20, 40, 60, 75, 80, 90],
        "palette": INSEE_COLOR_RED_7
    },
    part_des_appartements: {
        "source": SOURCES.RP_IRIS,
        "libelle": "Part des appartements parmi les résidences principales (%)",
        "definition": "Part des appartements parmi les résidences principales (%)",
        "formule": "(nombre d'appartements parmi les résidences principales) / (nombre de résidences principales)",
        "numerator": "RPAPPART",
        "denominator": "RP",
        "exploitation": "PRINC",
        "percentage": true,
        "classes": [5, 15, 30, 50, 65, 85],
        "palette": INSEE_COLOR_RED_7
    },
    part_des_menages_emmeng_moins2ans: {
        "source": SOURCES.RP_IRIS,
        "libelle": "Part des ménages ayant emmenagé depuis moins de 2 ans (%)",
        "definition": "Part des ménages ayant emmenagé depuis moins de 2 ans (%)",
        "formule": "(ménages ayant emmenagé depuis moins de 2 ans) / (nombre de ménages)",
        "numerator": "MEN_ANEM0002",
        "denominator": "MEN",
        "exploitation": "PRINC",
        "percentage": true,
        "classes": [4, 7, 11, 17, 26, 67],
        "palette": INSEE_COLOR_RED_7
    },
    part_des_diplomes_du_superieur: {
        "source": SOURCES.RP_IRIS,
        "libelle": "Part des 15 ans ou plus non scolarisés étant diplômés du supérieur (%)",
        "definition": "Part des 15 ans ou plus non scolarisés étant diplômés du supérieur (%)",
        "formule": "(population âgée de 15 ans ou plus non scolarisée ayant au moins un BAC+2) / (population âgée de 15 ans ou plus non scolarisée)",
        "numerator": "NSCOL15P_SUP",
        "denominator": "NSCOL15P",
        "exploitation": "PRINC",
        "percentage": true,
        "classes": [20, 25, 30, 40, 50, 65],
        "palette": INSEE_COLOR_RED_7
    },
    part_des_non_diplomes: {
        "source": SOURCES.RP_IRIS,
        "libelle": "Part des 15 ans ou plus non scolarisés sans diplôme ou avec au plus le CEP (%)",
        "definition": "Part des 15 ans ou plus non scolarisés étant non diplômés ou titulaires au plus du CEP (Certificat d'études primaire) (%)",
        "formule": "(population âgée de 15 ans ou plus non scolarisée, sans diplôme ou avec au plus un CEP) / (population âgée de 15 ans ou plus non scolarisée)",
        "numerator": "NSCOL15P_DIPLMIN",
        "denominator": "NSCOL15P",
        "exploitation": "PRINC",
        "percentage": true,
        "classes": [12, 20, 25, 35, 40, 80],
        "palette": INSEE_COLOR_RED_7
    },
    part_des_familles_monoparentales: {
        "source": SOURCES.RP_IRIS,
        "libelle": "Part des familles monoparentales (%)",
        "definition": "Part des familles monoparentales (%)",
        "formule": "(ménages dont la famille principale est monoparentale) / (nombre de ménages)",
        "numerator": "MENFAMMONO",
        "denominator": "MEN_FCM",
        "exploitation": "COMPL",
        "percentage": true,
        "classes": [5, 10, 15, 20, 25, 30],
        "palette": INSEE_COLOR_RED_7
    },
    part_des_couples_avec_enfants: {
        "source": SOURCES.RP_IRIS,
        "libelle": "Part des couples avec enfants (%)",
        "definition": "Part des couples avec enfants (%)",
        "formule": "(ménages dont la famille principale est un couple avec enfant) / (nombre de ménages)",
        "numerator": "MENCOUPAENF",
        "denominator": "MEN_FCM",
        "exploitation": "COMPL",
        "percentage": true,
        "classes": [10, 20, 25, 35, 45, 75],
        "palette": INSEE_COLOR_RED_7
    },
    part_des_modes_doux: {
        "source": SOURCES.RP_IRIS,
        "libelle": "Part des actifs occupés de 15 ans ou plus utilisant la marche ou le vélo (%)",
        "definition": "Part des actifs occupés de 15 ans ou plus utilisant un mode de transport doux (vélo ou marche) pour aller travailler (%)",
        "formule": "(population active occupée de 15 ans ou plus utilisant le vélo ou la marche pour aller travailler) / (population des actifs occupés de 15 ans ou plus)",
        "numerator": "ACTOCC15P_MAR_VELO",
        "denominator": "ACTOCC15P",
        "exploitation": "COMPL",
        "percentage": true,
        "classes": [4, 10, 15, 25, 35, 70],
        "palette": INSEE_COLOR_RED_7
    },
    part_des_transports_commun: {
        "source": SOURCES.RP_IRIS,
        "libelle": "Part des actifs occupés de 15 ans ou plus utilisant les transports en commun (%)",
        "definition": "Part des actifs occupés de 15 ans ou plus utilisant les transports en commun pour aller travailler (%)",
        "formule": "(population active occupée de 15 ans ou plus utilisant les transports en commun pour aller travailler) / (population des actifs occupés de 15 ans ou plus)",
        "numerator": "ACTOCC15P_TCOM",
        "denominator": "ACTOCC15P",
        "exploitation": "COMPL",
        "percentage": true,
        "classes": [4, 10, 20, 35, 50, 85],
        "palette": INSEE_COLOR_RED_7
    },
    part_des_hommes_actifs: {
        "source": SOURCES.RP_IRIS,
        "libelle": "Part des hommes actifs de 15 à 64 ans (%)",
        "definition": "Part des hommes actifs de 15 à 64 ans (%)",
        "formule": "(population des hommes actifs de 15-64 ans ) / (population hommes 15-64 ans)",
        "numerator": "HACT1564",
        "denominator": "H1564",
        "exploitation": "PRINC",
        "percentage": true,
        "classes": [50, 60, 70, 75, 80, 85],
        "palette": INSEE_COLOR_RED_7
    },
    part_des_femmes_actives: {
        "source": SOURCES.RP_IRIS,
        "libelle": "Part des femmes actives de 15 à 64 ans (%)",
        "definition": "Part des femmes actives de 15 à 64 ans (%)",
        "formule": "(population des femmes actives de 15-64 ans ) / (population femmes 15-64 ans)",
        "numerator": "FACT1564",
        "denominator": "F1564",
        "exploitation": "PRINC",
        "percentage": true,
        "classes": [50, 60, 70, 75, 80, 85],
        "palette": INSEE_COLOR_RED_7
    },
    part_des_salaries_femmes_temps_partiel: {
        "source": SOURCES.RP_IRIS,
        "libelle": "Part des femmes salariées de 15 ans ou plus à temps partiel (%)",
        "definition": "Part des femmes salariées de 15 ans ou plus à temps partiel (%)",
        "formule": "(population des femmes salariées de 15 ans ou plus à temps partiel) / (population des femmes salariées de 15 ans ou plus)",
        "numerator": "FSAL15P_TP",
        "denominator": "FSAL15P",
        "exploitation": "PRINC",
        "percentage": true,
        "classes": [15, 20, 25, 35, 45, 70],
        "palette": INSEE_COLOR_RED_7
    },
    // RP Carreaux
    population: {
        source: SOURCES.RP_CARREAUX,
        libelle: 'Population municipale',
        definition: `Population municipale, à l'exception des personnes résidant habituellement dans des habitations mobiles et des personnes 
        sans abri puisqu'elles n'ont pas de localisation fixe. Sont donc comptabilisées les personnes ayant leur résidence habituelle sur 
        le territoire de la commune dans un logement ordinaire ou une communauté.`,
        formule: 'population',
        numerator: 'pop',
        denominator: null,
        percentage: false,
        classes: [500, 2000, 5000, 10000, 20000, 50000],
        palette: INSEE_COLOR_RED_7,
    },
    population_femme: {
        source: SOURCES.RP_CARREAUX,
        libelle: 'Population municipale (femme)',
        definition: `Population municipale selon le sexe (femme).`,
        formule: 'population (femme)',
        numerator: 'popf',
        denominator: null,
        percentage: false,
        classes: [250, 1000, 2500, 5000, 10000, 25000],
        palette: INSEE_COLOR_RED_7,
    },
    population_homme: {
        source: SOURCES.RP_CARREAUX,
        libelle: 'Population municipale (homme)',
        definition: `Population municipale selon le sexe (homme).`,
        formule: 'population (homme)',
        numerator: 'poph',
        denominator: null,
        percentage: false,
        classes: [250, 1000, 2500, 5000, 10000, 25000],
        palette: INSEE_COLOR_RED_7,
    },
    part_moins_14_ans: {
        source: SOURCES.RP_CARREAUX,
        libelle: 'Part de la population âgée de moins de 15 ans (%)',
        definition: 'Part de la population âgée de moins de 15 ans (%)',
        formule: '(population de moins de 15 ans) / (population)',
        numerator: 'pop0014',
        denominator: 'pop',
        percentage: true,
        classes: [5, 10, 15, 20, 25, 80],
        palette: INSEE_COLOR_RED_7,
    },
    part_plus_65: {
        source: SOURCES.RP_CARREAUX,
        libelle: 'Part de la population âgée de 65 ans ou plus (%)',
        definition: 'Part de la population âgée de 65 ans ou plus (%)',
        formule: '(population de 65 ans ou plus) / (population)',
        numerator: 'pop65p',
        denominator: 'pop',
        percentage: true,
        classes: [10, 20, 25, 30, 35, 85],
        palette: INSEE_COLOR_RED_7,
    },
    part_lieu_naissance_fr: {
        source: SOURCES.RP_CARREAUX,
        libelle: 'Part de la population née en France (%)',
        definition: 'Part de la population née en France (%)',
        formule: '(population née en France) / (population)',
        numerator: 'popfr',
        denominator: 'pop',
        percentage: true,
        classes: [50, 75, 85, 90, 95, 99],
        palette: INSEE_COLOR_RED_7,
    },
    part_lieu_naissance_ue: {
        source: SOURCES.RP_CARREAUX,
        libelle: 'Part de la population née dans un pays de l\'UE autre que la France (%)',
        definition: 'Part de la population née dans un pays de l\'Union européenne autre que la France (%)',
        formule: '(population née dans un pays de l\'Union européenne autre que la France) / (population)',
        numerator: 'popue',
        denominator: 'pop',
        percentage: true,
        classes: [1, 3, 5, 8, 15, 26],
        palette: INSEE_COLOR_RED_7,
    },
    part_lieu_naissance_hors_ue: {
        source: SOURCES.RP_CARREAUX,
        libelle: 'Part de la population née dans un pays hors de l\'UE (%)',
        definition: 'Part de la population née dans un pays hors de l\'Union européenne (%)',
        formule: '(population née dans un pays hors de l\'Union européenne) / (population)',
        numerator: 'pophorsue',
        denominator: 'pop',
        percentage: true,
        classes: [1, 4, 7, 12, 20, 35],
        palette: INSEE_COLOR_RED_7,
    },
    part_residence_anterieure_france: {
        source: SOURCES.RP_CARREAUX,
        libelle: 'Part de la population résidant un an auparavant ailleurs en France (%)',
        definition: 'Part de la population dont le lieu de résidence habituelle un an auparavant a changé en France (%)',
        formule: '(population dont le lieu de résidence habituelle un an auparavant a changé en France) / (population)',
        numerator: 'popmigrfr',
        denominator: 'pop',
        percentage: true,
        classes: [3, 5, 8, 12, 19, 33],
        palette: INSEE_COLOR_RED_7,
    },
    part_residence_anterieure_etranger: {
        source: SOURCES.RP_CARREAUX,
        libelle: 'Part de la population résidant un an auparavant à l\'extérieur de la France (%)',
        definition: 'Part de la population dont le lieu de résidence habituelle un an auparavant était situé à l\'étranger (%)',
        formule: '(population dont le lieu de résidence habituelle un an auparavant était situé à l\'étranger) / (population)',
        numerator: 'popmigrhorsfr',
        denominator: 'pop',
        percentage: true,
        classes: [1, 2, 5, 8, 17, 20],
        palette: INSEE_COLOR_RED_7,
    },
    // Filosofi Carreaux
    niveau_vie_moyen: {
        source: SOURCES.FILOSOFI_CARREAUX,
        libelle: 'Niveau de vie des individus (€)',
        definition: `<a href="https://www.insee.fr/fr/metadonnees/definition/c1890" target="_blank">Niveau de vie</a> 
                    moyen des individus, après traitement des valeurs extrêmes.`,
        formule: '(somme des niveaux de vie des individus) / (nombre d\'individus)',
        numerator: 'ind_snv',
        denominator: 'ind',
        percentage: false,
        classes: [19700, 22300, 24500, 27000, 30300, 36100],
        palette: INSEE_COLOR_RED_7,
    },
    nb_individus: {
        source: SOURCES.FILOSOFI_CARREAUX,
        libelle: 'Nombre d\'individus au sens fiscal',
        definition: 'Nombre d\'individus au sens fiscal qui correspond à la densité de population pour un carreau d\'1 km².',
        formule: 'nombre d\'individus',
        numerator: 'ind',
        denominator: null,
        percentage: false,
        classes: [300, 1300, 3200, 6200, 11800, 22900],
        palette: INSEE_COLOR_RED_7,
    },
    part_familles_monoparentales: {
        source: SOURCES.FILOSOFI_CARREAUX,
        libelle: 'Part des familles monoparentales (%)',
        definition: 'Part des familles monoparentales au sein des ménages.',
        formule: '(nombre de familles monoparentales) / (nombre de ménages)',
        numerator: 'men_fmp',
        denominator: 'men',
        percentage: true,
        classes: [2, 6, 9, 12, 16, 23],
        palette: INSEE_COLOR_RED_7,
    },
    part_logements_sociaux: {
        source: SOURCES.FILOSOFI_CARREAUX,
        libelle: 'Part des logements sociaux (%)',
        definition: 'Part des ménages habitant en logement social.',
        formule: '(nombre de logements sociaux) / (nombre de logements)',
        numerator: 'log_soc',
        denominator: 'log',
        percentage: true,
        classes: [3, 11, 19, 31, 46, 66],
        palette: INSEE_COLOR_RED_7,
    },
    part_menages_pauvres: {
        source: SOURCES.FILOSOFI_CARREAUX,
        libelle: 'Part des ménages pauvres (%)',
        definition: `
        Part des ménages sous le <a href="https://www.insee.fr/fr/metadonnees/definition/c1653" target="_blank">
        seuil de pauvreté</a>.
        `,
        formule: '(nombre de ménages pauvres) / (nombre de ménages)',
        numerator: 'men_pauv',
        denominator: 'men',
        percentage: true,
        classes: [4, 9, 14, 20, 28, 39],
        palette: INSEE_COLOR_RED_7,
    },
    part_menages_proprietaires: {
        source: SOURCES.FILOSOFI_CARREAUX,
        libelle: 'Part des ménages propriétaires (%)',
        definition: 'Part des ménages propriétaires.',
        formule: '(nombre de ménages propriétaires) / (nombre de ménages)',
        numerator: 'men_prop',
        denominator: 'men',
        percentage: true,
        classes: [42, 60, 72, 80, 88, 95],
        palette: INSEE_COLOR_RED_7,
    },
    part_menages_1pers: {
        source: SOURCES.FILOSOFI_CARREAUX,
        libelle: 'Part des ménages d\'une seule personne (%)',
        definition: 'Part des ménages d\'une seule personne dans la population.',
        formule: '(nombre de ménages d\'une seule personne) / (nombre de ménages)',
        numerator: 'men_1ind',
        denominator: 'men',
        percentage: true,
        classes: [11, 19, 25, 31, 39, 49],
        palette: INSEE_COLOR_RED_7,
    },
    part_menages_5pers: {
        source: SOURCES.FILOSOFI_CARREAUX,
        libelle: 'Part des ménages de 5 personnes ou plus (%)',
        definition: 'Part des ménages de 5 personnes ou plus dans la population.',
        formule: '(nombre de ménages de 5 personnes ou plus) / (nombre de ménages)',
        numerator: 'men_5ind',
        denominator: 'men',
        percentage: true,
        classes: [2, 5, 7, 10, 14, 21],
        palette: INSEE_COLOR_RED_7,
    },
    part_moins_18_ans: {
        source: SOURCES.FILOSOFI_CARREAUX,
        libelle: 'Part des personnes âgées de moins de 18 ans (%)',
        definition: 'Part d\'individus âgés de 0 à 17 ans dans la population.',
        formule: 'nombre de personnes âgées de moins de 18 ans / nombre d\'individus',
        numerator: 'ind_0_17',
        denominator: 'ind',
        percentage: true,
        classes: [6, 12, 16, 19, 23, 29],
        palette: INSEE_COLOR_RED_7,
    },
    part_plus_65_ans: {
        source: SOURCES.FILOSOFI_CARREAUX,
        libelle: 'Part des personnes âgées de 65 ans ou plus (%)',
        definition: 'Part d\'individus âgés de plus de 65 ans dans la population.',
        formule: '(nombre de personnes âgées de 65 ans ou plus) / (nombre d\'individus)',
        numerator: 'ind_65p',
        denominator: 'ind',
        percentage: true,
        classes: [12, 18, 23, 29, 37, 48],
        palette: INSEE_COLOR_RED_7,
    },
    surface_moyenne: {
        source: SOURCES.FILOSOFI_CARREAUX,
        libelle: 'Surface moyenne des logements (m²)',
        definition: 'Surface moyenne des logements.',
        formule: '(surface totale des logements) / (nombre de logements)',
        numerator: 'men_surf',
        denominator: 'men',
        percentage: false,
        classes: [80, 100, 110, 120, 130, 150],
        palette: INSEE_COLOR_RED_7,
    }
}

// Selection of default view
// zoom >=11 : 200m
// zoom between 9 and 11 : 1km
// zoom <9 (large) : 20km
const DEFAULT_POSITION_SELECTION = [
    {
        internal_description: "Lyon",
        zoom: 11,
        center: [4.825286463971679, 45.771198443694516],
        indicator: "part_menages_pauvres",
        indicator_geoloc: null,
    },
    {
        internal_description: "Marseille",
        zoom: 11,
        center: [5.385430603058012, 43.30105064770615],
        indicator: "part_menages_pauvres",
        indicator_geoloc: null,
    },
    {
        internal_description: "Paris part des ménages pauvres",
        zoom: 9,
        center: [2.31130903841904, 48.863869526541976],
        indicator: "part_menages_pauvres",
        indicator_geoloc: null,
    },
    {
        internal_description: "Lille Roubaix",
        zoom: 11,
        center: [3.1268207690973213, 50.65047056372978],
        indicator: "part_menages_pauvres",
        indicator_geoloc: null,
    },
    {
        internal_description: "Bordeaux",
        zoom: 11,
        center: [-0.5630054686473613, 44.83065895735248],
        indicator: "part_menages_pauvres",
        indicator_geoloc: null,
    },
    {
        internal_description: "Nantes",
        zoom: 11,
        center: [-1.5661119325915251, 47.20905851055997],
        indicator: "part_menages_pauvres",
        indicator_geoloc: null,
    }
    /* Désactivé pour ne pas conduire à une carte vide avec données du RP
    {
        internal_description: "Martinique Fort de France",
        zoom: 11,
        center: [-61.03938274975741, 14.598876652210976],
        indicator: "part_menages_pauvres",
    },
    {
        internal_description: "Saint Denis Réunion",
        zoom: 11,
        center: [55.480762622583825, -20.906955752229933],
        indicator: "part_menages_pauvres",
    }
    */
]



// Fonds IGN vectoriels :
// https://geoservices.ign.fr/documentation/services/api-et-services-ogc/tuiles-vectorielles-tmswmts/styles
// On recopie en local les styles.json de manière à pouvoir ajouter "attribution IGN",
// et modifier au besoin les styles (couleurs par exemple)

// How to chose "beforeId" : open style.json with maputnik and find which layer is the best to show on top of Insee tiles
const BACKGROUND_LIST = {
    ign_gris: {
        title: 'Plan gris (IGN)',
        // Source : https://data.geopf.fr/annexes/ressources/vectorTiles/styles/PLAN.IGN/gris.json
        // avec juste ajout de attribution IGN
        uri: 'styles/ign-gris.json',
        beforeId: "toponyme - bornes postales haute - chemins",
    },
    ign_gris_no_toponyme: {
        title: 'Plan gris sans toponyme (IGN)',
        // Source : https://data.geopf.fr/annexes/ressources/vectorTiles/styles/PLAN.IGN/sans_toponymes.json
        // avec juste ajout de attribution IGN
        uri: 'styles/ign-gris-sans_toponymes.json',
        beforeId: null,
    },
    // Source : https://geoservices.ign.fr/documentation/services/utilisation-web/affichage-wmts/leaflet-et-wmts
    ign_orthophoto: {
        title: 'Orthophotos (IGN)',
        uri: 'styles/ign-ortho.json',
        beforeId: null, // pas du vectoriel donc on ne peut pas glisser nos données "au milieu"
    },
    ign_bdtopo: {
        title: 'BDTOPO® (IGN)',
        // Source : https://data.geopf.fr/annexes/ressources/vectorTiles/styles/BDTOPO/classique.json
        // avec juste ajout de attribution IGN
        // TODO changer les couleurs vers des niveaux de gris?
        uri: 'styles/ign-bdtopo-classique.json',
        beforeId: "administratif_ou_militaire",
    },
    ign_no_toponyme: {
        title: 'Plan sans toponyme (IGN)',
        // Source : https://data.geopf.fr/annexes/ressources/vectorTiles/styles/PLAN.IGN/sans_toponymes.json
        // avec juste ajout de attribution IGN
        uri: 'styles/ign-sans_toponymes.json',
        beforeId: null,
    },
    // OSM Vectoriel
    etalab_bright: {
        title: 'OpenStreetMap (Etalab)',
        uri: 'https://openmaptiles.geo.data.gouv.fr/styles/osm-bright/style.json',
        beforeId: "place-other",
    },
}
const DEFAULT_BACKGROUND = "ign_gris";

const MAP_STRINGS = {
    'AttributionControl.ToggleAttribution': 'Basculer ',
    'AttributionControl.MapFeedback': 'Map feedback',
    'FullscreenControl.Enter': 'Entrer en mode plein écran',
    'FullscreenControl.Exit': 'Sortir du mode plein écran',
    'GeolocateControl.FindMyLocation': 'Déplacer la carte vers ma position',
    'GeolocateControl.LocationNotAvailable': 'Localisation non disponible',
    'LogoControl.Title': 'Logo',
    'NavigationControl.ResetBearing': 'Réinitialiser l\'orientation au nord',
    'NavigationControl.ZoomIn': 'Zoomer (+)',
    'NavigationControl.ZoomOut': 'Zoomer (-)',
    'ScaleControl.Feet': 'ft',
    'ScaleControl.Meters': 'm',
    'ScaleControl.Kilometers': 'km',
    'ScaleControl.Miles': 'mi',
    'ScaleControl.NauticalMiles': 'nm',
    'TerrainControl.enableTerrain': 'Activer terrain',
    'TerrainControl.disableTerrain': 'Désactiver terrain'
};

const TERRITORIES = [
    {
        id: 'METRO',
        label: 'France métropolitaine',
        bbox: [ -5.142222, 41.303, 9.559444, 51.124444 ],
        centroid: [1.53000, 46.58000],
        default_zoom: 4.5
    },
    {
        id: 'GUADELOUPE',
        label: 'Guadeloupe',
        bbox: [ -61.81, 15.83, -61.00, 16.51 ],
        centroid: [-61.4529, 16.1691],
        default_zoom: 8.5
    },
    {
        id: 'MARTINIQUE',
        label: 'Martinique',
        bbox: [ -61.23, 14.39, -60.81, 14.88 ],
        centroid: [-61.01994, 14.63393],
        default_zoom: 9
    },
    {
        id: 'REUNION',
        label: 'La Réunion',
        bbox: [ 55.22, -21.39, 55.84, -20.87 ],
        centroid: [55.38044, -21.12907],
        default_zoom: 9
    },
    {
        id: 'GUYANE',
        label: 'Guyane',
        bbox: [ -54.61, 2.11, -51.61, 5.76 ],
        centroid: [-53.683799566289906, 3.8160502423628486],
        default_zoom: 6.5
    },
    {
        id: 'MAYOTTE',
        label: 'Mayotte',
        bbox: [ 45.02, -13.00, 45.30, -12.64 ],
        centroid: [ 45.16, -12.82 ],
        default_zoom: 4.5,
        disabled: true // Mayotte n'est pas encore disponible dans les données BPE
    }
];

const GEO_OBJECT_LIB = {
    "COM": "Commune",
    "IRIS": "Iris",
    "COM_IRIS": "Iris",
    "DEP": "Département",
    "C200M": "Carreau 200m",
    "C1000M": "Carreau 1km",
    "C20000M": "Carreau 20km",
};

const TYP_IRIS_LIB = {
    "H": "Iris d'habitat",
    "A": "Iris d'activité",
    "D": "Iris divers",
    "Z": "Commune non irisée"
};