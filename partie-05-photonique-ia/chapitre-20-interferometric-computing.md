# Chapitre 20 — Reseaux de calcul interferometriques et matrices optiques

Les reseaux interferometriques generalisent le concept d'ONN pour realiser toute operation matricielle ou convolutionnelle a vitesse light-speed. Ils deviennent des coprocesseurs photoniques capables de multiplier des vecteurs, d'appliquer des filtres ou d'executer des transformees.

## 20.1 Decomposition matricielle

Toute matrice unitaire peut etre factorisee en reseaux MZI. MML-PHO capture cette decomposition via des blocs ordonnes et des champs `role:unitary_stage`. Un script peut lire le MML et reconstruire automatiquement les matrices de controle pour le silicium.

Nous pouvons indiquer :

- `target_matrix` (Fourier, Hadamard, random);
- `approx_error` pour les matrices quasi-unitaires;
- `hardware_constraints` (nombre de MZI max, pertes totales).

## 20.2 Operations convolutionnelles

Les reseaux interferometriques peuvent realiser des convolutions spatiales ou spectrales. Nous introduisons des blocs `CONV_OPT` avec `kernel_size`, `stride`, `domain` (spatial, spectral). Ces metadonnees rendent explicite la fonction algorithmique de la chaine photonic.

Le champ `implementation` (time-lens, AWG, acousto-optic) permet d'identifier la technologie utilisee. On peut ajouter `padding`, `dilation`, `groups` pour decrire des architectures proches de celles des CNN classiques.

## 20.3 Chaines perceptron photonic

En combinant `O-NN`, `CONV_OPT`, `DET` et `DSP`, on obtient un perceptron photonic complet : entree analogique, multiplication optique, activation non lineaire, quantification. MML-PHO decrit la chaine, tandis que les outils logiciels generent les stimuli et mesurent les performances.

Un exemple :

```
PIPE_PERCEPTRON -> {
  steps:[
    SENSOR_CAM -> CONV_OPT_L1 -> O_NN_CORE -> NONLIN_SOA -> DET_ARRAY -> DSP_CLASSIFIER
  ];
  latency_target:5ns;
  energy_per_inference:50pJ;
}
```

Cette description textuelle suffit a connecter un simulateur electromagnetique, un outil d'optimisation et un banc de test experimental.

## 20.4 Protocoles de reconfiguration

Les reseaux interferometriques doivent souvant charger de nouvelles matrices. Nous documentons `reconfig_time`, `interface` (I2C, SPI, photonic link) et `calibration_sequence`. Cette transparence est cruciale pour estimer les temps de switch lors d'un usage dynamique (edge computing, IA adaptative).

