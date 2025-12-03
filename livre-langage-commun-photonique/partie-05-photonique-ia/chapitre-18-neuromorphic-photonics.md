# Chapitre 18 — Neuromorphic Photonics

La photonique neuromorphique cherche a reproduire la dynamique neuronale directement dans la lumiere pour beneficier d'une vitesse quasi instantanee et d'une energie minimale. Ce chapitre montre comment MML-PHO rend explicites les briques neuronales optiques et leurs interconnexions.

## 18.1 Principes neuronaux optiques

Les neurones optiques reposent sur des interferometres, des modulateurs et des effets non lineaires (saturation gain, Kerr). En MML-PHO, on decrit un neurone comme une combinaison `INTF` + `NONLIN` + `DET`. Cela permet de documenter les seuils, latences et fonctions d'activation.

Nous indiquons :

- `activation` (saturable_absorber, SOA, phase_change);
- `fan_in`, `fan_out` pour comprendre la connectique;
- `latency_ps` et `energy_per_op` pour comparer aux architectures electroniques.

## 18.2 Materiaux et composants

Les materiaux cles (LiNbO3, InP, SiN, GST) sont ajoutes via un champ `material` dans les blocs. On peut mentionner `phase_shift_per_volt` ou `index_change` pour orienter les choix de fabrication. Ces informations sont critiques pour les equipes PDK.

On peut egalement inclure :

- `compatibility` (CMOS, InP, hybrid);
- `temperature_window` pour anticiper les derives;
- `reconfig_speed` lorsqu'un element est pilotable (phase changer, modulateur).

## 18.3 Cas d'usage

Nous presentons des pipelines typiques : detection d'evenements ultrarapides, traitement sensoriel embarque, pretraitement pour Lidar. Chaque pipeline illustre comment associer `O-NN` avec des sous-systemes optiques classiques afin d'obtenir une decision a la vitesse de la lumiere.

Exemple :

```
PIPE_EVENT -> { steps:[ SENSOR_SPAD -> WDM_MUX -> O_NEURON_ARRAY -> DET_INTENSITY -> DSP_DECISION ]; }
```

Les champs `tasks`, `dataset`, `training_method` rattacheent l'architecture a son usage reel (classification, regression, filtrage) et facilitent le partage entre laboratoires.

## 18.4 Modeles hybrides

Les architectures neuromorphiques peuvent etre couplees a des neurones electroniques ou memristifs. On peut noter cette hybridation via `hybrid:optical-electronic`, `sync_method`, `conversion_loss`. Cela aide a evaluer la latence et la consommation sur l'ensemble de la chaine.

