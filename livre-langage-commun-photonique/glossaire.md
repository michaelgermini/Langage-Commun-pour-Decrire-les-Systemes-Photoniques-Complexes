# Glossaire MML-PHO

Ce glossaire rassemble les principaux termes utilisés dans l’ouvrage. Chaque entrée mentionne le rôle dans le langage ou la pratique photonique.

- **AMP** : bloc d’amplification optique (EDFA, Raman, SOA) avec `gain`, `NF`, `sat_power`.
- **Annexe** : documents complémentaires apportant schémas, budgets ou procédures (cf. dossiers `annexes/`).
- **Calibration** : ensemble de blocs `CALIB_*` décrivant les procédures de réglage, leurs fréquences et tolérances.
- **DNF** : Digital Network Fragment, dialecte compagnon décrivant les flux numériques issus d’un pipeline MML-PHO.
- **DSP** : composant de traitement numérique ou analogique post-détection (`type:dsp; algo:FFT`).
- **FIB** : entité fibre optique avec paramètres de pertes, dispersion et non-linéarités.
- **Glossaire** : ce document, référencé via `glossaire_ref`.
- **INTF** : bloc d’interféromètre (MZI, anneau, MMI) servant aux filtrages, matrices ou mesures de phase.
- **LIDAR** : système combinant `PULSE`, `SCENE`, `DET`, `DSP` pour mesurer distances/vitesses.
- **MML-PHO** : dialecte photonique du Minimal Markup Language ; syntaxe `IDENT -> { cle:valeur; }`.
- **MULS** : Morphological Unified Language System, utilisé pour décrire les patterns temporels/frequenciels complémentaires.
- **NODE / LINK** : blocs de graphe permettant de représenter une architecture complète et ses flux.
- **O-NN** : Optical Neural Network, assemblage d’interféromètres et de non-linéarités pour exécuter des matrices.
- **PIPE** : pipeline séquentiel décrivant un flux du photon à la décision.
- **SCENE** : description d’un environnement (urbain, atmosphérique, océanique) traversé par la lumière.
- **SPAD / APD / PIN / PMT** : principaux types de détecteurs optiques, chacun avec ses champs dédiés (`responsivity`, `jitter`, `dark_count`…).
- **TULC** : Topologie Ultra-Légère Cosmique, langage compagnon pour les cartographies cosmotechniques.

Utilisez ce glossaire comme référence rapide et contribuez-y dès qu’un terme nouveau apparaît dans une extension ou une annexe.

