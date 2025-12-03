# Chapitre 09 — Representation des systemes lineaires

Les systemes lineaires demeurent la base des filtres, multiplexeurs et reseaux interferometriques. MML-PHO offre une representation concise pour ce regime, ce qui permet de relier directement la specification textuelle a un solveur matriciel ou a un compilateur de circuits photoniques.

## 9.1 Matrices optiques

Un reseau MZI peut etre decrit via une suite de blocs `INTF` relies par des `PIPE`. Nous associons a chaque bloc un identifiant de matrice (U1, U2) et un commentaire sur la fonction (Hadamard, phase shift). Cette approche permet de reconstruire la matrice globale avec une simple multiplication ordonnee.

Exemple :

```
INTF_U1 -> { type:interferometer; intf_type:MZI; phase_a:pi/4; phase_b:0; loss:0.3dB; role:unitary_stage; }
INTF_U2 -> { type:interferometer; intf_type:MZI; phase_a:pi/2; phase_b:pi/2; loss:0.2dB; }
PIPE_MESH -> { steps:[ INTF_U1 -> INTF_U2 -> DET_OUT ]; }
```

Les outils peuvent lire ces blocs, calculer la matrice U = U2*U1 et la confronter a une cible. Cette correspondance directe facilite l'optimisation automatique.

## 9.2 Filtrage spectral

Les filtres, AWG ou FBG, se representent avec des blocs `FILTER` portant des champs `bandwidth`, `order`, `ripple`. Coupler ces blocs avec `LINK` explicite les budgets de pertes. La representation finale tient en quelques lignes et peut etre directement exportee vers un solveur lineaire.

Nous ajoutons souvent :

- `passband`, `stopband`, `group_delay`;
- `temperature_coeff` pour anticiper les derives;
- `reconfig:yes/no` si le filtre est ajustable.

Cette granularite permet a un simulateur d'extraire les parametres de transfert sans interpretation additionnelle.

## 9.3 Stabilite et bruit

La linearite n'exclut pas le bruit. Nous ajoutons des champs `noise_floor`, `temp`, `phase_drift` pour suivre les agregats. Un pipeline linearise ainsi ses risques et documente les conditions d'utilisation (ex : controle thermique, calibrations).

Nous encourageons egalement :

- l'ajout de champs `calibration_ref` pour pointer vers les procedures;
- l'utilisation d'un bloc `MONITOR` qui decrit les senseurs relies au systeme;
- la mention de la plage dynamique (`dynamic_range`) pour eviter la saturation.

Ainsi, meme un systeme lineaire conserve une memoire des conditions experimentales qui garantissent sa performance.

## 9.4 Bibliotheques parametrees

Creer des bibliotheques de blocs lineaires parametres (filtres, reseaux demultiplexeurs) permet de partager des designs reproductibles. Chaque bloc porte `template_id`, `params`, `valid_range`. Les outils peuvent instancier une version specialisee en remplacant simplement les parametres dans le MML.

## 9.5 Integration avec les solveurs matriciels

Une section `solver_hint` peut indiquer comment convertir les blocs en matrices (Ordre, representation, normalisation). Les solveurs generent alors des matrices S ou T en respectant la convention du fichier, ce qui evite les erreurs d'interconnexion lors des co-simulations.

