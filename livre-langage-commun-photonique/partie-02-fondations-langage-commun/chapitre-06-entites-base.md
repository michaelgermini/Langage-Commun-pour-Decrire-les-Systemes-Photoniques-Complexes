# Chapitre 06 — Entites de base : PULSE, BEAM, WAVE, FIB, DET, AMP, INTF

Nous definissons ici les briques elementaires du langage. Chaque entite represente un objet physique avec lequel composer des systemes. Les champs presents dans MML-PHO sont concus pour couvrir 80 % des cas d'usage tout en laissant la place a des extensions.

## 6.1 PULSE et BEAM

`PULSE` capture une emission temporelle finie : duree, puissance de crete, rep_rate, forme temporelle. `BEAM` decrit un flux quasi continu avec waist, divergence et polarisation. Ensemble, ils couvrent la plupart des sources lasers modernes, du femtoseconde au cw haute puissance.

Nous recommandons :

- d'utiliser `shape` pour clarifier la distribution (gaussian, sech, rectangle);
- d'ajouter `chirp` ou `phase` si le controle fin est critique;
- d'indiquer `polarization` meme pour un pulse, car de nombreux circuits integres y sont sensibles.

Un exemple complet :

```
PULSE_QKD -> { type:pulse; lambda:1550nm; tau:80ps; shape:gaussian; power:2mW; polarization:linear; }
```

## 6.2 FIB et AMP

`FIB` encode les proprietes de propagation : longueur, type (SMF, MMF, DSF), attenuation alpha, dispersion beta2, coefficient non lineaire gamma. `AMP` decrit EDFA, Raman ou SOA avec gain, noise figure et puissance de saturation. Ces entites suffisent pour modeliser une chaine telecom ou senseur distribue.

Les champs clefs :

- `effects:[SPM,XPM,PMD]` pour signaler les mecanismes dominants;
- `span_id` pour identifier les sections repetees;
- `amp_type`, `pump`, `gain_flatness` pour detailler un amplificateur.

Le couple `FIB` + `AMP` constitue le squelette d'une transmission longue distance ou d'un senseur distribue OTDR.

## 6.3 DET et INTF

`DET` couvre SPAD, APD, PIN, PMT via responsivity, bruit, jitter. `INTF` represente un interferometre (MZI, ring, MMI) avec phases et pertes. En associant `PULSE -> FIB -> INTF -> DET`, on obtient deja un pipeline complet, lisible et exploitable.

Les detecteurs ajoutent souvent `bandwidth`, `dark_count`, `dead_time`, tandis que les interferometres integrent `control` (thermal, carrier), `fsr` et `q`. Cette granularite permet de simuler la sensibilite du systeme aux derivees thermiques ou au bruit de tir.

## 6.4 Entites scene et environnement

Pour representer les scenes (atmosphere, cibles, milieux bio), nous utilisons `SCENE` :

```
SCENE_OCEAN -> { type:scene; env:maritime; turbidity:1.2; visibility:6km; wind:20kt; }
```

Les champs `illum`, `albedo`, `dynamic` (stationnaire vs mobile) aident a simuler les conditions reelles. Coupler `SCENE` a un pipeline clarifie les hypotheses de test.

## 6.5 Entites DSP et controle

`DSP` decrit les blocs electroniques/post-traitement :

```
DSP_LIDAR -> { type:dsp; platform:FPGA; algo:histogramme; latency:40ns; }
```

On peut y associer `firmware_version`, `update_policy` et `resource_usage`. Ainsi, la partie numerique est documentee avec la meme precision que la partie optique, ce qui facilite la collaboration cross-discipline.

