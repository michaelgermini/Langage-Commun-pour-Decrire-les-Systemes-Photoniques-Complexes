# Chapitre 04 — Ontologie de la lumiere : objets fondamentaux

Avant de decrire une architecture, il faut nommer les objets du monde lumineux. Ce chapitre construit l'ontologie germinienne : un ensemble de concepts stables qui capturent la nature duale de la lumiere et ses interactions avec la matiere. L'objectif est de disposer d'un dictionnaire commun que chaque bloc MML-PHO pourra invoquer.

## 4.1 Objets fondamentaux

Nous distinguons trois categories : les sources (lasers, LED, combs), les vecteurs (pulses, beams, ondes) et les milieux (fibre, scene, atmospheres). Chaque objet dispose d'attributs minimaux : type, longueur d'onde, geometrie spatiale, niveau d'energie. Cette taxonomie evite les ambiguites et facilite la composition de systemes heterogenes.

Pour chaque categorie nous precison :

- **Sources** : mode d'emission (cw, pulse), bande spectrale, stabilite, modulation;
- **Vecteurs** : profil temporel/spatial, polarisation, coherence;
- **Milieux** : longueur, indice, pertes, effets dynamiques (turbulence, non-linearite).

Cette separation clarifie les roles : une meme fibre peut transporter plusieurs vecteurs issus de plusieurs sources sans que la description se melange.

## 4.2 Quanta vs champs

La lumiere est a la fois faisceau classique et flot de quanta. L'ontologie germinienne prevoit des attributs pour les deux regimes : densite energetique continue pour les calculs classiques, et occupation photonique ou etats quantiques pour les architectures sensibles (detectors SPAD, QKD). On peut donc decrire un systeme mixte sans changer de langage.

Nous introduisons les champs :

- `regime:classique|quantique|hybride`;
- `n_photons`, `state`, `coherence_length` pour les applications quantiques;
- `amplitude`, `phase`, `spectral_density` pour le regime onde.

Cette compatibilite evite la creation d'un dialecte parallele pour le quantique : il suffit d'activer les attributs pertinents.

## 4.3 Perception et information

Un signal optique n'a de sens que s'il est capte et interprete. Nous definissons des objets `DET` pour la detection et des objets `DSP` pour la conversion en information utile. L'ontologie encode explicitement ces transitions, permettant de documenter ou se situe la valeur informative d'un pipeline photonic.

Chaque transition porte :

- les conditions de detection (bande, jitter, gain);
- la nature du traitement (analogique, numerique, IA);
- le format de sortie (bits, decisions, cartes).

Ainsi, lorsqu'on lit un MML-PHO, on comprend immediatement ou le flux d'energie devient flux de donnees, et quelles hypotheses de traitement sont associees.

## 4.4 Hierarchie et modularite

L'ontologie s'organise sur trois niveaux :

1. **Primitive** (PULSE, FIB, DET) : composants atomiques;
2. **Module** (LIDAR_TOF, O-NN_LAYER) : ensemble de primitives;
3. **Systeme** (PIPE_GLOBAL, NODE/ LINK) : articulation de modules.

Cette hierarchie s'exprime dans MML via les champs `ref`, `subblocks` ou `pipeline`. Elle permet de re-employer des modules entiers, de versionner des sous-systemes et de documenter leurs dependances.

## 4.5 Metadonnees contextuelles

Chaque objet peut transporter des metadonnees communes :

- `safety` (eye_safe, radiation_sensitive);
- `ownership` (team, vendor);
- `lifecycle` (design, proto, prod, retired);
- `doc_ref` (liens vers fiches techniques, rapports).

Ces metadonnees ne changeant pas la physique mais facilitent la gouvernance, la securite et la traçabilite sur toute la chaine.

