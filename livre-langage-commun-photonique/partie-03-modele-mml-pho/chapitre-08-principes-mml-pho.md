# Chapitre 08 — Principes de MML-PHO (RFC-GER-PHO-001)

Ce chapitre resume le RFC-GER-PHO-001 et explicite ses choix architecturaux. Nous y rappelons le pourquoi avant de plonger dans le comment : pourquoi un langage minimal, pourquoi tel decoupage, pourquoi tel mecanisme d'extension.

## 8.1 Structure du RFC

Le document debute par les objectifs (human-first, photon-centric), enchaine sur la syntaxe, puis liste les entites et exemples. Chaque section du RFC sert de reference normative pour implementer un parseur ou une bibliotheque. Nous insistons sur l'importance des champs obligatoires vs optionnels.

Les quatre piliers du RFC :

1. **Objectifs** : clarifier que le langage doit etre lisible, modulaire et interopérable;
2. **Syntaxe** : definir la grammaire de base, l'en-tete et les conventions de clefs;
3. **Catalogue** : enumerer toutes les entites officielles avec leurs champs;
4. **Exemples** : fournir des cas concrets couvrant Lidar, fibre, IA photonic.

Cette structure facilite la creation d'implementations independantes tout en conservant un coeur commun.

## 8.2 Classes d'entites

Les entites sont regroupees par role : sources (PULSE, BEAM), vecteurs (WAVE), transport (FIB, SCENE), transformation (INTF, MOD), amplification (AMP), detection (DET) et intelligence (O-NN). Cette classification accelere la comprehension et permet de definir des validations specifiques par classe.

Chaque classe precise :

- les champs obligatoires et leurs unites;
- les relations typiques (ex : `PULSE -> FIB`, `O-NN -> DET`);
- les risques associes (puissance, securite oculaire, bruit).

Les classes servent aussi de base a des bibliotheques de composants : on peut imaginer un catalogue public de `AMP` compatibles evalue par des parseurs automatiques.

## 8.3 Extensions et versioning

Le RFC introduit la notion d'`ext:` pour declarer un bloc experimental (ex : `ext:PHO_Q-1.0`). Les versions majeures suivent le schema `PHO X.Y`, ou X change lors d'une modification de syntaxe, Y lors de l'ajout d'entites. Cette discipline evite les forks et facilite la compatibilite ascendante.

Le processus recommande :

1. proposer une extension en definissant les nouveaux champs;
2. publier un addendum RFC (PHO-00X) pour discussion;
3. integrer l'extension dans la version principale apres validation.

De cette maniere, l'ecosysteme reste coherent et evolutif. Les projets peuvent declarer leurs dependances (ex : `requires:PHO>=1.0, PHO_Q-1.0`) pour garantir la reproductibilite.

## 8.4 Implementations de reference

Le RFC s'accompagne d'implementations minimales :

- `mml-pho-cli` : verifie la syntaxe et genere des rapports.
- `mml-pho-lib` : bibliotheque (Python/Rust) pour manipuler les blocs.
- `mml-pho-visual` : convertit un fichier en graphe Graphviz ou WebGL.

Ces outils permettent de demarrer rapidement et garantissent une interpretation uniforme.

## 8.5 Conformite et etiquettes

Chaque fichier peut declarer son niveau de conformite via `compliance:core`, `compliance:extended`. Les parseurs peuvent refuser les champs non documentes si le niveau core est exige. Cette etiquette aide les integrateurs a savoir s'ils peuvent consommer un fichier sans extensions.

