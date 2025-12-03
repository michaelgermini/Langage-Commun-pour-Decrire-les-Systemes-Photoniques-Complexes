# Chapitre 11 — Decrire un pipeline complet

L'interet du langage repose sur la capacite a decrire un flux entier, du photon source a la decision logicielle. Un pipeline MML-PHO est donc une narration structuree du voyage de la lumiere, parseable en graphe et directement exploitable par des simulateurs ou des copilotes d'ingenierie.

## 11.1 Etapes de reference

Un pipeline canonique suit : emission -> shaping -> propagation -> detection -> DSP -> decision. Dans MML-PHO, cela devient un bloc `PIPE` avec liste ordonnee. Chaque etape reference un bloc deja defini, ce qui favorise la reutilisation et la coherence documentaire.

```
PIPE_LIDAR -> {
  type:pipeline;
  steps:[
    PULSE_TX -> TX_OPTICS -> SCENE_URB -> RX_OPTICS -> DET_SPAD -> DSP_TOF -> DECISION_MAP
  ];
}
```

On peut ajouter des champs `latency_budget`, `power_budget`, `ownership` pour suivre qui gere chaque etape.

## 11.2 Pipelines branches

Les architectures modernes comportent des branches (splitters, reseaux MIMO). Nous autorisons des structures imbriquees dans `PIPE` avec la notation `[ A -> { B1, B2 } -> C ]`. Les parseurs peuvent ainsi construire un graphe et non une simple chaine.

Nous conseillons :

- de nommer les branches (`branch:wide_fov`, `branch:long_range`);
- d'indiquer les criteres de fusion (`fusion:kalman`, `fusion:bayes`);
- de preciser les delais relatifs pour maintenir la coherence temporelle.

Cette notation garde la lisibilite humaine tout en exprimant des architectures complexes.

## 11.3 Couplage optique-electronique

La pipeline se termine rarement dans l'optique pure. Nous integrons des blocs `ADC`, `FPGA`, `DSP` pour documenter la conversion et les algorithmes associes (Wiener, Kalman, ML). Cette transparence evite les trous entre equipes photoniques et numeriques.

Il est utile d'ajouter :

- `clk_ref` pour indiquer l'horloge de reference;
- `compute_platform` (FPGA, ASIC, GPU, ONN);
- `safety_hooks` pour les verrous de securite logiciel.

Le pipeline devient ainsi un contrat complet qui va jusqu'a la decision finale, facilitant les revues inter-disciplinaires.

## 11.4 Pipelines redundants

Pour les applications critiques, on peut definir des pipelines paralleles (`PIPE_MAIN`, `PIPE_BACKUP`) reliés par des blocs `SWITCH` ou `VOTE`. Documenter ces redundances dans MML-PHO permet aux analyseurs de fiabilite de calculer automatiquement la disponibilite.

## 11.5 Journaux de pipeline

Chaque pipeline peut associer un bloc `PIPE_LOG -> { events:[...] }` listant les tests, calibrations, incidents. Cette memoire embarquee facilite les post-mortems et la capitalisation. Les evenements peuvent pointer vers des rapports externes via `ref_url`.

