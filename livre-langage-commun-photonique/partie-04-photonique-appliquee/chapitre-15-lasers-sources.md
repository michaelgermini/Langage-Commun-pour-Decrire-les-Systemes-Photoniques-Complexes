# Chapitre 15 — Lasers et sources specifiques

Les sources determinent la couleur et la dynamique du systeme. Nous couvrons ici les principaux profils et montrons comment les noter. Chaque bloc MML-PHO doit decrire non seulement la puissance mais aussi la stabilite, la coherence et la strategie de controle.

## 15.1 Sources impulsionnelles

Les lasers femtosecondes ou picosecondes se decrivent avec `tau`, `shape`, `rep_rate`, `chirp`. On explicite egalement la stabilisation (CEP, lock). Exemple :

```
PULSE_FEMTO -> { type:pulse; lambda:1030nm; tau:80fs; shape:sech; rep_rate:100MHz; chirp:0; cep_lock:yes; }
```

Nous ajoutons souvent `stability`, `pump`, `compressor` pour garder trace de l'ecosysteme complet. Cela permet a une equipe instrument de savoir comment remplacer ou ajuster la source sans perdre la coherence.

## 15.2 Lasers continus et coherence

Pour les lasers cw, nous mettons l'accent sur `linewidth`, `power_mode`, `polarization`. La coherence influence la capacite a alimenter un reseau interferometrique; elle devient donc un champ documente plutot qu'une note de bas de page.

Des champs tels que `rms_noise`, `relative_intensity_noise`, `stability:ppm` permettent de specifier les performances. On peut aussi rattacher un bloc `LOCK_LOOP` pour decrire le controle actif (Pound-Drever-Hall, injection locking).

## 15.3 Sources specifiques

Les OPO, microcombs ou sources a etats quantiques sont identifies via `type:opo`, `type:microcomb`, `type:quantum_source`. On ajoute des metadonnees telles que `pump`, `phase_matching`, `state`. MML-PHO reste ainsi extensible aux sources les plus innovantes.

Par exemple :

```
MICROCOMB_01 -> { type:microcomb; pump:laser_cw_1550; line_spacing:10GHz; span:1200-2000nm; soliton_mode:single; }
```

Documenter ces sources rend plus simple la collaboration entre equipes de recherche et d'industrialisation, et offre aux simulateurs toutes les cles pour reproduire ou optimiser la generation spectrale.

## 15.4 Gestion thermique et securite

Les blocs sources peuvent inclure `thermal_control` (TEC, water), `safety_interlock`, `eye_class`. Ces informations permettent de generer automatiquement les instructions d'installation et de maintenance.

## 15.5 Sources hybrides et synthetiques

Les IA photoniques exploitent parfois des sources synthetiques (supercontinuum + filtre programmables). On peut representer ces architectures en combinant `PULSE`, `FILTER`, `O-NN` et en ajoutant `synth_source:true`. Le MML capture alors l'origine reelle du spectre (naturel vs synthetique) pour les chaines de confiance.

