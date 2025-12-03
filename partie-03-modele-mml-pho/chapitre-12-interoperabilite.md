# Chapitre 12 — Interoperabilite avec DNF, MML-Core, MULS, TULC

Un langage vivant dialogue avec les autres dialectes du meme ecosyteme. Ce chapitre precise comment MML-PHO s'aligne avec MML-Core, DNF (Digital Network Fragment), MULS (Morphological Unified Language System) et TULC (Topologie Ultra-Legere Cosmique). L'objectif est d'eviter la fragmentation des outils et de permettre des flux de travail trans-langages.

## 12.1 Ponts MML-Core

MML-Core definit les conventions communes : en-tete, bloc, commentaires. MML-PHO en est une specialization. Ainsi, tout parser MML-Core peut lire un fichier photonique puis router certains blocs vers un module specialise. Ce pont assure la coherence multi-langage.

Pour garantir cette compatibilite :

- nous conservons la meme grammaire de base et les memes separateurs;
- nous documentons les nouveaux champs dans des annexes MML-Core;
- nous fournissons un schema JSON commun pour permettre la validation automatique.

De fait, un outil generique peut charger un fichier MML, identifier `MML:PHO` et activer les extensions photoniques sans recompilation.

## 12.2 Mapping vers DNF

DNF decrit les flux d'information numeriques. Une pipeline MML-PHO peut etre exportee en DNF en remplaçant les blocs optiques par leurs equivalences fonctionnelles (source, canal, decodeur). Cela facilite la co-simulation signal optique + traitement numerique.

Le processus type :

1. selectionner les blocs photoniques qui portent un role informationnel (ex : `LIDAR_TOF_01`);
2. generer les entites DNF `SOURCE`, `CHANNEL`, `DETECTOR` correspondantes;
3. conserver les metadonnees critiques (latence, bruit, bande).

Cette passerelle permet a une equipe reseau de simuler le comportement du systeme sans replonger dans les details optiques, tout en restant fidele au design d'origine.

## 12.3 Synapses MULS et TULC

MULS capture les morphologies (pattern temporels, densites frequentielles). TULC decrit des topologies cosmotechniques. Les blocs MML-PHO peuvent pointer vers des descriptions MULS/TULC via des champs `muls_ref` ou `tulc_ref`, creant des synapses entre representations physiques et symboliques.

Cette interconnexion ouvre plusieurs usages :

- relier un signal optique a une signature morphologique (ex : pattern respiratoire, vortex cosmique);
- ancrer un reseau photonic dans une geographie ou cosmographie (ex : constellation optique);
- permettre aux IA generatives de naviguer d'un domaine a l'autre en suivant les references croisées.

En somme, MML-PHO devient un noeud dans un reseau plus vaste de langages germiniens, tous relies par des references explicites et parseables.

## 12.4 Workflow inter-langages

Un workflow type :

1. Conception optique en MML-PHO;
2. Export vers DNF pour co-simulation signal;
3. Annotation MULS pour les patterns detectes;
4. Mapping TULC pour la topologie globale.

Automatiser ce workflow garantit que chaque equipe consulte la representation optimale tout en restant synchronisee sur une base commune.

