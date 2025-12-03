# Chapitre 13 — Lidar (ToF, FMCW, multistatique)

Les systemes Lidar sont la manifestation la plus visible de la photonique embarquee. Nous montrons comment MML-PHO decrit leurs variantes principales, depuis les architectures ToF simples jusqu'aux reseaux multistatiques synchronises avec d'autres senseurs.

## 13.1 Time-of-Flight

Un Lidar ToF se resume a un pulse court, une scene et un detecteur rapide. En MML-PHO :

```
PULSE_TX -> { type:pulse; lambda:905nm; tau:5ns; power:10W; rep_rate:100kHz; safety:eye_safe; }
DET_RX -> { type:detector; detector_type:APD; jitter:200ps; bandwidth:200MHz; }
PIPE -> { steps:[ PULSE_TX -> TX_OPTICS -> SCENE_URB -> RX_OPTICS -> DET_RX -> DSP_HISTO -> MAP_3D ]; }
```

On peut ainsi specifier les limites (max_range, range_res) et brancher des modules DSP pour compenser la lumiere ambiante. Les champs `ambient_filter`, `multi_echo` ou `confidence` permettent de documenter les strategies anti-bruit. Ajouter `calibration:reflective_target` indique comment la chaine est calibree in-situ.

## 13.2 FMCW

Les Lidar FMCW utilisent un chirp et exploitent la frequence de battement pour extraire distance et vitesse. MML-PHO ajoute des champs `bandwidth`, `chirp_time`, `mixing`. La presence d'un bloc `FFT_CORE` dans la pipeline documente le traitement spectral. Cette representation facilite la comparaison entre differents slopes et budgets optiques.

Nous precison aussi :

- `coherent_mixing:yes/no` pour signifier l'architecture heterodyne;
- `laser_phase_noise`, `rx_lo_power` pour suivre les contributions de bruit;
- `velocity_res`, `range_res` derives automatiquement.

Ces informations suffisent a generer des scripts de calibration et a simuler le SNR dans divers scenarii.

## 13.3 Multistatique et fusion

Les architectures multistatiques combinent plusieurs emetteurs/detecteurs. Nous les modelisons avec des noeuds `NODE_TX_i`, `NODE_RX_j` relies par des `LINK_SCENE` partageant la meme scene. Ajouter des champs `sync` et `timebase` permet de capturer l'alignement temporel, critique pour la fusion avec radar ou camera.

Un schema type :

```
NODE_TX_A -> { type:node; role:lidar_tx; ref:PULSE_TX_A; position:(0,0,1.5); timebase:GPSDO; }
NODE_RX_B -> { type:node; role:lidar_rx; ref:DET_SPAD_B; position:(2,0,1.5); sync:ptp; }
LINK_SCENE_AB -> { type:link; from:NODE_TX_A; to:NODE_RX_B; scene:SCENE_CITY; }
```

On peut ensuite ajouter `FUSION_CORE -> { inputs:[LIDAR,FUSION_RADAR,CAMERA]; method:kalman; }` pour documenter la fusion intersenseurs. Le langage capture alors la dimension spatiale, temporelle et algorithmique du systeme.

## 13.4 Protocoles de calibration

Les Lidar exigent des calibrations de puissance, d'horloge, d'alignement. Nous proposons des blocs `CALIB_STAGE` :

```
CALIB_RANGE -> { target:diffuse_panel; distance:50m; tolerance:2cm; frequency:daily; }
```

Associer ces blocs a la pipeline garantit que chaque equipe connait la procedure pour maintenir la performance.

## 13.5 Securite et compliance

Documenter `safety_class`, `max_eye_power`, `region_regulation` (FDA, IEC) permet de partager un Lidar en respectant les contraintes legales. Les champs `safety_hooks` peuvent pointer vers des interlocks ou des limites logicielles directement relies aux blocs optiques.

## 13.6 Cas d'usage chiffré : navette autonome

| Paramètre | Valeur |
|-----------|--------|
| Mode | FMCW 1550 nm |
| Puissance chirp | 18 dBm |
| Bande chirp | 4 GHz |
| Temps chirp | 50 µs |
| Résolution distance | 0.0375 m |
| Résolution vitesse | 0.09 m/s |
| Champ de vue | 120° × 20° |
| Points/s | 2,5 Mpts |

Pipeline associé :

```
PIPE_SHUTTLE -> {
  steps:[
    PULSE_FMCW -> TX_OPTICS -> SCENE_CITY -> RX_OPTICS ->
    DET_COHERENT -> MIXER -> FFT_CORE -> DSP_TRACK ->
    FUSION_CORE (inputs:[LIDAR,CAMERA,RADAR])
  ];
  safety_class:1;
  annexe_ref:B.2;
}
```

On fixe une marge de 6 dB sur le budget photonique pour tolérer la pluie fine et les pertes sur pare-brise chauffant. Les résultats de détection sont alignés avec le radar via `sync:ptp` et injectés dans un filtre PHD pour le suivi multi-cibles.

