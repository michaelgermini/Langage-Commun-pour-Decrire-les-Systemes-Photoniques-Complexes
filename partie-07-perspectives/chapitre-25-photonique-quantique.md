# Chapitre 25 — Photonique quantique et extension Q-PHO

Les reseaux quantiques exigent une extension du langage pour decrire les etats intriques et les operations coherentes. L'extension Q-PHO ajoute des champs et des conventions destinees a la coherence, a l'intrication et aux protocoles de distribution quantique.

## 25.1 Extensions Q-PHO

Nous introduisons des champs `state`, `entanglement_length`, `heralding`. Un bloc `[MML:PHO 1.0 | ext:Q-PHO]` precise l'utilisation de l'extension. Cette approche garde la compatibilite ascendante tout en laissant place aux specificites quantiques.

Nous ajoutons aussi :

- `basis` (time-bin, polarization, frequency);
- `qkd_protocol` (BB84, CV, MDI);
- `decoherence_model` pour la simulation.

## 25.2 Etats intriques

Les sources SPDC ou microcombs peuvent etre decrites par `state:bell`, `degeneracy`, `coherence_length`. Les liens mentionnent les pertes et decoherences. Les simulateurs peuvent ainsi estimer directement les fidelites depuis le MML.

On peut attacher `fidelity_target`, `heralding_efficiency`, `pair_rate`. Ces metadonnees facilitent la comparaison entre setups experimentaux et la trace de performances dans le temps.

## 25.3 Interfaces classique-quantique

Nous documentons comment un detecteur classique (SNSPD, SPAD) se connecte a une logique quantique via des blocs `BRIDGE_CQ`. Cela clarifie l'endroit ou l'information quantique devient classique et facilite la coordination entre equipes.

Un bloc type :

```
BRIDGE_CQ -> { type:interface; quantum_side:QMEM_01; classical_side:DSP_TIMING; conversion:time-tagging; jitter:20ps; }
```

Cette explicitation est cruciale pour les systemes hybrides (satellites QKD, reseaux metro quantiques) ou les limites de performance dependent de la cohérence et de la detection classique.

## 25.4 Protocoles et verifications

Les champs `protocol_steps`, `security_assumptions`, `tomography_plan` permettent de relier le MML aux tests de fidelite et aux audits de securite quantique. Une pipeline QKD peut ainsi etre reconstituee et verifiee mathematiquement a partir du fichier.

