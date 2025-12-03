# Chapitre 07 — Relations : propagation, transformation, detection, mesure

La force d'un langage tient a sa capacite a composer les entites de base. Nous definissons quatre familles de relations qui structurent tout pipeline photonic : propager, transformer, detecter, mesurer. Ces relations deviennent des lignes de code dans MML-PHO et racontent l'histoire complete du signal.

## 7.1 Propagation

`LINK` relie deux noeuds via un milieu : fibre, atmosphere, scene. Les attributs `medium`, `L`, `loss`, `effects` precisent la dynamique (dispersion, turbulence, absorption). Cette relation permet de suivre la trace energetique et de calculer les budgets optiques.

Une propagation riche comprend :

- la direction (uni/bidirectionnelle);
- les contraintes d'alignement (polarisation, mode, coherence);
- les evenements potentiels (scintillation, speckle, defections mecanique).

En les consignant, on transforme un simple trait sur un schema en equitation documentee.

## 7.2 Transformation

Les blocs `INTF`, `MOD`, `FILTER` assurent les operations lineaires ou non lineaires : changement de phase, modulation, amplification parametrique. Une relation de transformation se note `A -> B` dans une `PIPE`, avec un commentaire sur la fonction (ex : `# freq_shift`).

Pour clarifier ces operations, nous ajoutons :

- `transform_type` (phase, amplitude, spectre, topologie);
- `control` (analogique, numerique, IA);
- `latency` et `loss` associes.

Les pipelines deviennent ainsi des sequences d'operations explicites comparables a des instructions d'assembleur photonique.

## 7.3 Detection et mesure

La relation `DETECT` associe un bloc `DET` a un convertisseur `DSP`. On y precise la bande, le schema d'echantillonnage, la methode de reconstruction. Documenter explicitement cette relation evite les angles morts entre monde optique et monde numerique, et ouvre la porte a des validations automatiques.

Il est utile de preciser :

- le format de donnees genere (compte photon, tension, flux log);
- la synchronisation (horloge locale, GPS, reference optique);
- les metriques suivies (SNR, BER, residus IA).

La detection devient alors un contrat clair entre la lumiere et l'information.

## 7.4 Boucles de mesure et calibration

De nombreux systemes reinjectent l'information mesurée pour stabiliser ou calibrer l'optique (optique adaptative, reseaux ONN). Nous modelisons ces interactions via des `PIPE` fermee ou des `LINK` de retour portant `role:feedback`. Les champs `update_rate`, `controller`, `error_signal` permettent d'expliciter les lois de commande. Cette formalisation facilite la verification et la reproduction des performances annoncees.

## 7.5 Relations probabilistes

Certains scenarii exigent de documenter la probabilite de detection ou de faux positif. Nous introduisons des champs `prob_model` (ex : `ber_curve`, `poisson_counts`) et `confidence`. Les pipelines multi-senseurs peuvent ainsi propager les incertitudes jusqu'a la decision finale.

## 7.6 Relations inter-langages

Une relation MML-PHO peut pointer vers un bloc MML-DNF ou MULS en utilisant `link_ref`. Exemple :

```
PIPE_FUSION -> { steps:[ LIDAR_TOF -> link_ref:DNF_FUSION_AUDIO -> DSP_DECISION ]; }
```

Cela documente explicitement la transition entre representation optique et representation numerique/morphologique.

