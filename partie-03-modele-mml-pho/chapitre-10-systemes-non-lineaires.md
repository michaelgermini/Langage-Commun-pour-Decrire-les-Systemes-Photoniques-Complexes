# Chapitre 10 — Representation des systemes non lineaires

La photonique moderne exploite volontairement les non-linearites pour generer de nouveaux spectres, compresser des pulses ou activer des reseaux neuronaux optiques. MML-PHO integre ces phenomenes via des attributs dedies afin que les simulateurs sachent quand quitter les hypotheses lineaires et que les ingenieurs puissent partager les memes hypotheses physiques.

## 10.1 NLSE et propagation

Les blocs `FIB` disposent de champs `beta2`, `beta3`, `gamma`, `Raman` qui permettent d'associer un solveur NLSE a partir du MML. Chaque pipeline peut ainsi annoter la portion ou une integration numerique est requise, facilitant les simulations.

Nous recommandons de preciser :

- `solver_hint` (split-step, finite-difference);
- `step_size` ou `window` pour guider la simulation;
- `pump_power`, `polarization_state` lorsque les effets dependants du mode comptent.

Le MML devient un cahier de laboratoire structure qui indique explicitement les parametres d'integration.

## 10.2 Gestion du spectre

Pour les systemes supercontinuum ou combs, nous attachons aux blocs `PULSE` et `MOD` des champs `chirp`, `dispersion_map`, `spectral_target`. Ces metadonnees aident a suivre l'evolution du spectre et a communiquer les objectifs physiques.

Exemple :

```
PULSE_SUPER -> { type:pulse; lambda:1040nm; tau:150fs; chirp:negatif; spectral_target:400-2400nm; }
```

Les champs `spectral_guard` et `filter_plan` indiquent comment proteger les composants sensibles. On peut egalement decrire des sequences de compression via des blocs `COMP_STAGE` relies par `PIPE`.

## 10.3 Mitigation et controle

Les sous-chapitres precedents permettraient de decrire le phenomene, mais il faut aussi decrire la mitigation : `DSP -> { eq:nonlinear_comp; }`, `FBG_COMP -> { role:dispersion_inverse; }`. MML-PHO documente ainsi l'alliance entre traitement optique et numerique pour tenir les budgets BER.

Une pipeline realiste precise :

- la mesure du regime (`MONITOR_SPM -> { metrics:[spectrum,width]; }`);
- la strategie de controle (pre-chirp, post-compensation, feedback IA);
- les seuils de securite (`safety:eye_hazard`) lorsque les puissances montent.

Cette transparence reduit les surprises lors de la mise en production et facilite la reproductibilite scientifique.

## 10.4 Bibliotheque d'effets

Nous pouvons creer une bibliotheque d'effets non lineaires sous forme de blocs :

- `KERR_CELL -> { gamma:...; medium:SiN; }`
- `RAMAN_STAGE -> { gain_coeff:; pump_power:; }`
- `BRILLOUIN_FILTER -> { linewidth:; delay:; }`

Associer ces blocs aux pipelines permet de recomposer rapidement des experiences complexes sans re-ecrire la physique.

## 10.5 Signatures experimentales

Chaque non-linearite possede une signature distinctive (broadening, shift, comb). Nous recommandons d'ajouter des references vers des donnees experimentales ou des courbes (`data_ref:link`). Les lecteurs peuvent ainsi comparer simulation et realite directement depuis le fichier MML.

