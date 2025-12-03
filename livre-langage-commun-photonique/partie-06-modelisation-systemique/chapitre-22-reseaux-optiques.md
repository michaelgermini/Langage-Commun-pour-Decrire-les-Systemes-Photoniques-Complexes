# Chapitre 22 — Reseaux optiques complexes

Les reseaux denses (mesh, ring, WDM) necessitent une notation claire pour decrire routes, boucles et politiques de controle. MML-PHO capture ces topologies afin que l'orchestration, la maintenance et la simulation partagent la meme representation.

## 22.1 Mesh reconfigurable

Les reseaux mesh sont representes par une grille de `NODE` rely via des `LINK` parametres. Chaque noeud comporte des champs `switch_state`, `phase_bias`, `controller`. Cette representation autorise la simulation de reconfigurations temps reel.

Nous ajoutons `policy` (load_balance, shortest_path), `failover_group` et `telemetry` pour suivre en direct l'etat des croisements optiques. Ainsi, un orchestrateur sait quels noeuds peuvent etre modifies et sous quelles contraintes energetiques ou thermiques.

## 22.2 Anneaux et WDM

Les anneaux WDM imposent des regles de routage par longueur d'onde. Nous ajoutons des champs `lambda_set`, `drop_port`, `through_port`. Les `LINK` embarquent leurs plages spectrales, permettant de detecter instantanement les collisions d'usage.

On peut preciser :

- `guard_band`, `channel_spacing`;
- `tuning_range` lorsque les filtres sont ajustables;
- `protection_scheme` (1+1, shared) pour documenter la resilience.

## 22.3 Topologies spatiales

Outre la connectique logique, nous documentons la geometrie spatiale via `coords` ou `placement`. Cette information autorise la synthese de layout physique et l'analyse thermique, indispensable pour les circuits integres.

Pour les reseaux geants (datacenters, constellations), nous rattacherons chaque noeud a une reference geographique (lat, lon, altitude) et a une couche (sol, stratosphere, orbit). Cette approche se combine avec TULC pour generer des cartes 3D interactives.

## 22.4 Observabilite et resiliences

Nous pouvons etiqueter chaque section du reseau avec `observability` (OTDR, senseur thermique, monitoring IA) et `redundancy_level`. Cette information permet aux outils d'audit de determiner quelles parties sont visibles ou vulnerables. Ajouter `test_points` facilite l'automatisation des campagnes OTDR ou ORL.

