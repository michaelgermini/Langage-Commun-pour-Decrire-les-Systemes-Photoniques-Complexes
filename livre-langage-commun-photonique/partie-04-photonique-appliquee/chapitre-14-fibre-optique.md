# Chapitre 14 — Fibre optique : dispersion, SPM/XPM, amplificateurs

Les fibres demeurent l'epine dorsale de l'infrastructure optique. Ce chapitre montre comment exprimer leurs phenomenes clefs dans MML-PHO pour qu'un meme fichier serve au bureau d'etudes, a la supervision reseau et aux simulateurs NLSE.

## 14.1 Dispersion et cartographie

Le bloc `FIB_MAIN` comprend `L`, `alpha`, `beta2`, `beta3`. Pour les lignes longues, on ajoute un bloc `MAP_DISP` qui precise la strategie de compensation (fibres DCF, FBG, DSP). Cette decomposition clarifie les responsabilites : la fibre de production vs les modules correctifs.

Nous pouvons detailler la cartographie comme suit :

```
MAP_DISP -> { type:dispersion_map; spans:[ { span:FIB_MAIN, cd:+17ps/nm/km }, { span:FIB_DCF, cd:-85ps/nm/km } ]; residual:0.2ps/nm; }
```

Les champs `temp_range`, `aging` et `maintenance` permettent de suivre l'evolution du lien dans le temps.

## 14.2 Non-linearites SPM/XPM

Les champs `gamma` et `power` suffisent a evaluer l'impact SPM/XPM. On peut associer un bloc `NONLIN_MONITOR` qui logge l'evolution spectrale. Ainsi, la non-linearite devient un objet documente, et non un phenomene implicite laisse a l'intuition de l'ingenieur.

Nous precisons souvent :

- `channel_plan` pour les systemes WDM afin d'identifier les couples critiques;
- `mitigation` (pre-chirp, digital backprop) pour raconter la strategie;
- `limit` (max power par canal) pour garder la coherence avec les operations reseau.

## 14.3 Amplificateurs et chaines longue distance

Les amplificateurs `AMP` (EDFA, Raman, SOA) incluent `gain`, `NF`, `sat_power`. En combinant `PIPE` et `SPAN`, on decrit une chaine de repetition : `[ TX -> AMP1 -> FIB1 -> AMP2 -> FIB2 -> ... -> RX ]`. Une telle representation sert autant a la documentation qu'a la simulation.

Chaque `SPAN` peut declarer :

- `monitor_points` pour les OTDR ou senseurs integres;
- `maintenance_cycle` pour coordonner les operations terrain;
- `conditional_logic` (ex : `if temp>45C then reduce_gain`).

Le lien devient un organigramme vivant du reseau optique, facilement convertible en scripts d'exploitation.

## 14.4 Senseurs distribues

Les fibres servent aussi de senseurs (DAS, DTS, DSS). On peut introduire des blocs `SENSOR_DAS -> { meas:acoustic; resolution:10m; }` relies a `FIB`. Les champs `interrogator`, `pulse_code`, `processing` documentent la chaine complete, ce qui facilite la comparaison entre plateformes.

## 14.5 Gestion du spectre et WDM

Pour les reseaux WDM, ajoutons `CHANNEL_PLAN -> { lambdas:[..., ...]; guard_band:; power_per_channel:; }`. Couplé aux blocs `FIB` et `AMP`, cela permet de simuler facilement l'OSNR, les interactions XPM et la gestion dynamique des canaux (ajout/suppression, reconfigurations).

## 14.6 Cas d'usage chiffré : lien 400G transcontinental

| Paramètre | Valeur |
|-----------|--------|
| Longueur | 4 800 km (60 spans de 80 km) |
| Fibre | SMF28, 0.18 dB/km |
| Canaux | 80 × 50 GHz, DP-16QAM |
| Puissance canal | 0 dBm |
| Amplification | EDFA hybride Raman distribué |
| OSNR cible | 27 dB (0.1 nm) |
| BER post-FEC | < 1e-15 |

Pipeline abrégé :

```
PIPE_SUBSEA -> {
  steps:[
    TX_SUPERCHANNEL -> AMP_TX -> (SPAN_LOOP * 60) -> RX_COHERENT -> DSP_DBED -> FEC
  ];
  span_loop:{
    FIB_SPAN -> RAMAN_PUMP -> EDFA_SPAN -> MONITOR_OTDR
  };
  monitoring: { otdr:24h, power:5min };
}
```

Marge de conception : 3 dB pour vieillissement fibre + 1 dB pour variations de pompe Raman. La supervision lit les blocs `MONITOR_OTDR` pour anticiper fusions et interventions navires câbliers.

