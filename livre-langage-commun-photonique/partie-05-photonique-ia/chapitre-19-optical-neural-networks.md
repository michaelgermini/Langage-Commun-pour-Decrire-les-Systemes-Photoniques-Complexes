# Chapitre 19 — Optical Neural Networks

Les ONN sont la version systemique des architectures neuromorphiques : ils implementent des matrices completes et des couches profondes directement dans l'optique. MML-PHO permet de documenter ces reseaux avec la meme rigueur qu'un modele logiciel.

## 19.1 Topologies mesh et Reck

Les reseaux de type Clements ou Reck se decrivent par une grille d'interferometres `MZI_i_j`. Chaque bloc porte `phase_a`, `phase_b`, `loss`, `control`. L'ordre des blocs dans la pipeline permet de reconstruire la matrice globale U. Cette representation textualisee est plus compacte qu'un schema CAO.

Nous ajoutons souvent :

- `mesh_rows`, `mesh_cols` pour donner la topologie globale;
- `calibration_port` pour indiquer les chemins reserves a l'alignement;
- `symmetry` ou `constraints` pour faciliter la synthese automatique.

## 19.2 Activation et non linearite

Les ONN necessitent des non-linearites. Nous ajoutons des blocs `SOA_ACT`, `KERR_CELL`, `EOM` avec des champs `saturation`, `bias`, `latency`. Cela permet de choisir la technologie selon la bande, la consommation ou la compatibilite CMOS.

Les parametres critiques :

- `dynamic_range`, `noise`, `footprint`;
- `control_mode` (optique pur, electro-optique);
- `reset_strategy` pour les materiaux a memoire (PCM, nanophotonics).

## 19.3 Entrainement hybride

La formation d'un ONN se fait souvent hors ligne avec un modele numerique. Nous documentons ce lien via `training_model:python` et `calibration:in_situ`. Les fichiers MML-PHO peuvent ainsi servir de source de verite pour generer les sequences d'activation lors de l'alignement experimental.

Les champs `weights_source`, `bit_depth`, `update_protocol` garantissent la tracabilite entre le modele et le circuit physique. On peut aussi lier un bloc `CALIB_RUN` qui liste les sequences de mesure a effectuer apres chaque reconfiguration.

## 19.4 Scenarios d'utilisation

1. **Inference ultra-rapide pour Lidar** : un ONN traite les nuages de points directement dans le domaine optique avant conversion numerique, reduisant la latence a quelques dizaines de nanosecondes.
2. **Filtrage d'anomalies spectrales** : un reseau inference-multiplex applique une matrice calibrée pour isoler les signatures d'interet dans un flux hyperspectral.
3. **Accélérateurs de chiffrement** : des ONN executes des operations matricielles reoccurentes pour des protocoles quantiques ou photoniques securises.

Chaque scenario peut etre encode dans un fichier MML complet, facilitant la reproduction et la comparaison.

## 19.5 Boucles de maintenance

Les ONN necessitent des mises a jour frequentes pour compenser derives thermiques ou fabrication :

- `MONITOR_ONN` mesure la reponse optique a un pattern de reference.
- `FEEDBACK_CTRL` ajuste les phases a l'aide de heuristiques ou d'IA.
- `LOGBOOK` consigne chaque calibration pour tracer la derive.

Documenter ces boucles directement dans MML-PHO transforme l'ONN en composant maintenable autant qu'un FPGA ou un DSP.

## 19.6 Cas d'usage chiffré : classification de scènes Lidar

| Paramètre | Valeur |
|-----------|--------|
| Entrées | 128 canaux (intensité + distance) |
| Taille ONN | 128×128 (2 couches) |
| Energies | 35 fJ/op |
| Latence | 12 ns |
| Précision | 92 % sur 8 classes d’objets urbains |
| Consommation totale | 20 mW (optique) + 80 mW (ADC/DSP) |

Pipeline :

```
PIPE_ONN_LIDAR -> {
  steps:[
    SENSOR_LIDAR -> WDM_MUX -> O_NN_LAYER1 -> NONLIN_SOA ->
    O_NN_LAYER2 -> DET_ARRAY -> DSP_DECODER -> DECISION_MAP
  ];
  dataset:GER-LIDAR-URB;
  latency_budget:20ns;
  annexe_ref:B.3;
}
```

Les matrices sont apprises hors ligne via un modèle PyTorch puis transférées avec une quantification 6 bits. Un recalibrage thermique automatique (`CALIB_RUN` toutes les 6 heures) maintient la précision malgré les variations de température de ±5 °C.

