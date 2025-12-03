# Chapitre 17 — Interferometrie et metrologie optique

La mesure fine d'un front d'onde ou d'une distance sous-micrometrique repose sur des architectures interferometriques. MML-PHO les capture de maniere concise mais riche en metadonnees, afin que la chaine optique, le controle et la metrologie soient relies dans un meme fichier.

## 17.1 Mach-Zehnder Integre

```
MZI_L1 -> {
  type:interferometer;
  intf_type:MZI;
  phase_a:pi/2;
  phase_b:0;
  loss:0.5dB;
  control:thermal;
  controller:PID_01;
}
```

Ce bloc suffit pour decrire le coeur d'un senseur de phase ou d'un reseau ONN. On y ajoute `thermo_optic_coeff`, `heater_power`, `tuning_range` pour rendre la simulation plus fidele. En couplant le bloc a `CTRL_MZI -> { sensor:THERMISTOR_1; update_rate:10kHz; }`, on documente la boucle de regulation.

## 17.2 Anneaux et cavites

Les anneaux resonants requierent `FSR`, `Q`, `coupling`. Les cavites Fabry-Perot utilisent `length`, `mirror_R`. Documenter ces parametres permet aux simulateurs de calculer la reponse spectrale et aux ingenieurs de suivre les sensibilites.

Nous indiquons aussi :

- `tuning` (thermique, porteurs, MEMS);
- `sensing_axis` pour les accelerometres interferometriques;
- `environment` (vide, atmospherique) afin de capturer les contraintes experimentales.

## 17.3 Metrologie et controle

Nous ajoutons des blocs `SENSOR_WF`, `LOOP_AO` pour representer les chaines d'optique adaptative ou de controle actif. Les champs `update_rate`, `actuators`, `sensor_noise` donnent une vision systemique de la boucle.

Exemple :

```
LOOP_AO -> { type:feedback; sensor:SENSOR_WF; actuators:[DM1]; update_rate:2kHz; controller:matrix_reconstructor; }
```

En reliant ces blocs au pipeline principal, on comprend comment le systeme reste stable face aux perturbations atmospheriques ou thermiques.

## 17.4 Chaînes de reference

Les instruments de metrologie incluent souvent des references (laser reference, etalon interferometrique). Nous utilisons `REF_SOURCE`, `REF_PATH` pour decrire ces elements et les relier aux boucles d'asservissement. Documenter la trace de reference garantit la credibilite des mesures.

