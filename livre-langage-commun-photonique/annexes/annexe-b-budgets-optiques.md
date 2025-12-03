# Annexe B — Budgets optiques et cas chiffrés

Cette annexe fournit des tableaux de référence pour estimer rapidement un budget optique ou une performance système typique.

## B.1 Lien fibre 400G (80 km)

| Élément | Valeur | Commentaire |
|---------|--------|-------------|
| Source | 0 dBm | par canal, modulation DP-16QAM |
| FIB_MAIN | 0.2 dB/km | pertes totales 16 dB |
| Connecteurs | 1 dB | deux jonctions |
| EDFA préampli | +20 dB gain, NF 5 dB | positionné à 40 km |
| EDFA booster | +17 dB | en sortie TX |
| Sensibilité Rx | -18 dBm | BER 1e-3 avant FEC |
| OSNR requis | > 26 dB/0.1 nm | valeur après compensation DSP |

Budget : 0 dBm + 17 dB (booster) - 8 dB (premier span) + 20 dB (EDFA) - 8 dB (second span) - 1 dB (connecteurs) = 20 dBm à l’entrée Rx → marge de 2 dB après prise en compte des marges vieillissement et température.

## B.2 Lidar ToF urbain

| Paramètre | Valeur |
|-----------|--------|
| Puissance crête pulse | 15 W |
| Durée pulse | 4 ns |
| Répétition | 150 kHz |
| Efficacité optique | 35 % (optique TX+RX) |
| Détecteur | SPAD, jitter 180 ps |
| Distance max | 180 m (SNR 6 dB) |
| Résolution distance | 0.12 m |

Conseils : maintenir un budget photoniques > 200 photons/pulse sur cible 10 % à 150 m en plein jour → nécessite filtres optiques 1 nm et gating temporel serré.

## B.3 ONN 64×64 pour perception Lidar

| Paramètre | Valeur |
|-----------|--------|
| Dimensions matrice | 64×64 |
| Nombre d’interféromètres | 64×63/2 = 2016 |
| Perte/un MZI | 0.2 dB |
| Perte totale | ~12 dB (incluant routage) |
| Énergie/opération | 40 fJ (optique) |
| Latence | 8 ns |

Marge : placer un amplificateur SOA de 10 dB avant détection pour compenser les pertes, tout en limitant le bruit ASE grâce à un filtrage WDM.

## B.4 Modèle de table à personnaliser

```
| Élément | Valeur | Notes |
|---------|--------|-------|
| ... | ... | ... |
```

Remplacez les valeurs pour vos propres cas et référencez la table via `annexe_ref:B`.

