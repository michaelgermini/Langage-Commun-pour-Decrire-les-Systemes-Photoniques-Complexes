# Chapitre 16 — Capteurs : SPAD, APD, PMT, PIN

La precision d'un systeme photonic depend de ses detecteurs. Ce chapitre evoque les grandes familles et leur representation MML-PHO, en mettant l'accent sur les parametres indispensables pour predire performance, bruit et compatibilite systeme.

## 16.1 SPAD et APD

Les detecteurs a avalanche sont decrits par `detector_type:SPAD` ou `APD`, avec `responsivity`, `dark_count`, `jitter`, `bias`. On peut aussi ajouter `dead_time` pour modeliser les limites histogramme. Cette notation facilite l'analyse SNR et la selection des composants.

Nous suggerons d'inclure :

- `temperature` ou `cooling` pour documenter la gestion thermique;
- `quenching:passive|active` pour les SPAD;
- `gain` et `excess_noise` pour les APD.

Ces champs transforment le detecteur en objet systeme plutot qu'en simple reference catalogue.

## 16.2 PMT

Les photomultiplicateurs exigent des champs `gain_stage`, `voltage`, `rise_time`. Ils sont utiles pour les scenes a faible flux. Documenter ces parametres dans MML-PHO evite les approximations et aligne l'equipe optique avec l'equipe electronique.

On ajoute volontiers :

- `anode_load`, `shielding`, `window_material`;
- `saturation_current` pour prevenir les surcharges;
- `integration_mode` (photon-counting, analog).

Ces informations aident les systemes de mesure scientifique ou medicale a calibrer leurs budgets.

## 16.3 PIN et detecteurs integres

Les detecteurs PIN ou photoniques integres (germanium on silicon) se notent par `detector_type:PIN`, `bandwidth`, `capacitance`. Ajouter `integration:CMOS` permet d'indiquer que le composant est monolithique, utile pour la photonique integree.

Les champs additionnels `footprint`, `contact_resistance`, `packaging` interessent directement les equipes PDK. Mentionner `adc_interface` ou `driver` relie le composant a la chaine d'acquisition electronique. Ainsi, du capteur a l'ADC, tout est trace dans le meme document.

## 16.4 Calibration et aging

Chaque capteur doit documenter sa procedure de calibration (`calib_method`, `frequency`) et ses modeles d'aging (`mtbf`, `drift_per_year`). Ces informations permettent aux systemes critiques d'anticiper les recalibrages et d'automatiser les alarmes de maintenance.

