# Chapitre 27 — Vers un Internet optique entierement modelise

Un Internet optique complet (core, edge, spatial) a besoin d'un langage commun pour relier capteurs, fibres, satellites, data centers. MML-PHO peut jouer ce role systemique en devenant la source de verite des assets optiques, de leur etat et de leurs interconnexions.

## 27.1 Architecture globale

Nous illustrons une architecture composee de segments terrestres, subsea, spatiaux. Chaque segment est un graphe MML-PHO relie par des interfaces definies (longueur d'onde, cadence, protocole). Cette representation favorise la planification et la resilience.

Les segments peuvent etre etiquetes `layer:core`, `layer:edge`, `layer:space` pour faciliter les requetes. Les interfaces documentent `lambda_range`, `protocol` (OTN, free-space), `handshake`. Les outils de planification peuvent alors simuler des extensions de reseau en modifiant simplement les fichiers MML.

## 27.2 Automatisation et orchestration

Les operations (provisionnement, reroutage, maintenance) peuvent etre automatisees si les controleurs lisent la meme grammaire que les ingenieurs. Les champs `state`, `policy`, `telemetry` d'un bloc MML-PHO permettent a un orchestrateur de planifier des actions sans ambiguites.

On peut relier des workflows type GitOps : un changement MML propose un nouvel itineraire optique, les tests et validations sont lances, puis le controleur applique la configuration si tout est vert. La trace des decisions est conservee dans l'historique du fichier.

## 27.3 Resilience et maintenance

Documenter les chaines optiques dans MML-PHO permet d'identifier rapidement les points uniques de defaillance, de simuler des incidents, de definir des plans de reparation. On passe d'une documentation statique a un jumeau vivant.

Les champs `mttr`, `sla`, `spares` peuvent etre associes a chaque `LINK` ou `NODE`. Les simulateurs d'incidents utilisent ces donnees pour evaluer l'impact d'une coupure et recommander des routes alternatives. MML-PHO devient ainsi la colonne vertébrale d'un Internet optique conscient de lui-meme.

## 27.4 Federation et souverainete

Chaque region peut definir ses regles (`policy:eu`, `policy:us`) et partager uniquement certaines parties du graphe via des `views`. Cette federation controlee permet d'echanger des informations critiques (capacite, maintenance) sans exposer toute l'architecture. MML-PHO devient un langage diplomatique pour les infrastructures optiques planetaires.

