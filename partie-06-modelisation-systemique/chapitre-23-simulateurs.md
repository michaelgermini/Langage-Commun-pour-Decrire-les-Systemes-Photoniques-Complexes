# Chapitre 23 — MML-PHO pour simulateurs

La puissance du langage se realise lorsqu'il alimente directement des simulateurs multi-physiques. Un fichier MML-PHO devient alors une entree unique pour generer des netlists, des scripts NLSE, des scenes FDTD ou des tests hardware-in-the-loop.

## 23.1 Workflow MML vers simulation

Un workflow type lit un fichier MML-PHO, genere des descriptions pour un solveur NLSE, un outil FDTD ou un simulateur de circuits. Les blocs sont convertis en JSON ou en netlists selon les besoins. Ce flux automatise remplace des jours de transcription manuelle.

Etapes typiques :

1. parsing du document pour extraire entites et relations;
2. enrichissement par des bibliotheques materiaux ou PDK;
3. generation d'un jeu de fichiers pour chaque simulateur cible;
4. retour des resultats dans le MML via des champs `sim_results`.

## 23.2 Cofabrication numerique

En ajoutant des champs `fab:foundry`, `fab:process`, `fab:tolerance`, on relie le MML au monde PDK. Les simulateurs peuvent alors prendre en compte les variations de fabrication et produire des statistiques de performance directement depuis la specification textuelle.

On peut aussi lier `mask_id`, `lot`, `wafer` pour suivre la version physique associee a chaque fichier. Les setups de test peuvent ainsi etre regenes automatiquement avec les bons parametres de fabrication.

## 23.3 Boucles d'optimisation

Les parseurs peuvent retourner des gradients ou des couts aux algorithmes d'optimisation (ML, genetic). Ainsi, MML-PHO devient le format d'echange entre moteur d'optimisation et simulateurs, permettant une boucle fermee de conception.

Nous ajoutons `objective`, `constraints`, `optimization_state` dans les blocs pertinents. Les outils d'IA peuvent alors modifier certains champs (ex : phases d'un reseau MZI) et renvoyer un delta MML qui sera directement testable.

## 23.4 Jumeaux numeriques operationnels

Lorsque le MML est connecte aux flux de telemetrie temps reel, on obtient un jumeau numerique : le fichier devient la description vivante du systeme. Les champs `telemetry_binding` et `state_estimator` associent chaque bloc a sa mesure correspondante. Les simulateurs peuvent ainsi executer des analyses what-if ou des projections predictive maintenance sans reconstruire le modele.

