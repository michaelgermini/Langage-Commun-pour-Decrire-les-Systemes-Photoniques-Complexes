# Chapitre 02 — Les limites des notations actuelles

Les notations classiques ont servi la photonique pendant des decennies, mais elles sont trop dispersees pour soutenir des systemes hybrides ou la lumiere voyage de l'onde au code en quelques nanosecondes. Ce chapitre inventorie les fractures terminologiques et les obstacles techniques qui rendent indispensable une grammaire moderne. Nous montrons comment l'absence de langage commun bloque autant la recherche que l'industrie.

## 2.1 Eclatement terminologique

Chaque sous-discipline de la lumiere a forge son dialecte : matrices ABCD pour l'optique geometrique, NLSE pour les fibres, diagrammes constellation pour les telecoms, histogrammes de photons pour les Lidar, matrices MZI pour l'IA optique. Ce feuilletage lexical rend les transferts de connaissances lents et fragiles : la signification d'un meme symbole varie selon la reference bibliographique.

Dans la pratique, trois consequences emergent :

- les articles scientifiques deviennent indecodables sans un glossaire annexe;
- les outils logiciels ne savent pas mapper automatiquement les parametres;
- les equipes mixtes perdent du temps a recreer des dictionnaires maison.

Un langage commun ne remplace pas les notations historiques mais sert de couche d'alignement : tout terme specifique retrouve son equivalence dans MML-PHO.

## 2.2 Multiplicite des conventions

Une meme grandeur peut etre exprimee par duree tau, largeur T0, FWHM ou RMS; la dispersion devient D, beta2 ou PMD; un chirp se mesure en slope, delta f ou densite spatiale. Cette abondance est utile pour l'expert mais desastreuse pour la collaboration inter-metier. Un langage commun doit proposer un vocabulaire pivot qui relie ces conventions et permet des correspondances automatiques.

Avec MML-PHO, nous proposons :

- une cle canonique par grande famille de parametres (ex : `pulse_duration`);
- des champs de meta-conversion (ex : `unit_ref:FWHM` pour preciser la convention d'origine);
- la possibilite d'ajouter des alias pour conserver les symboles locaux.

Ainsi, les simulateurs et copilotes peuvent convertir ou verifier les valeurs sans interpreter des paragraphes de contexte.

## 2.3 Freins a l'automatisation

Les documents PDF, schemas vectoriels et notes labo sont difficiles a parser. Les outils IA ne peuvent pas extraire automatiquement un pipeline photonic pour le simuler ou le verifier. Sans representation machine-friendly, impossible d'alimenter un validateur, un configurateur ou un copilote d'ingenierie. La photonique reste bloque dans une logique artisanale alors qu'elle exige une approche logiciel-systeme.

On observe deja les symptomes :

- duplication des modeles d'une plateforme logicielle a l'autre;
- absence de tests continus car la description ne peut pas etre injectee dans une CI;
- difficulte a capitaliser sur les experiences passees faute de representation normalisee.

Un langage textuel minimal et structurable resout ces freins et ouvre la voie aux bibliotheques de composants photoniques partagees.

## 2.4 Photonique integree comme catalyseur

La photonique integree assemble sur une meme puce des reseaux de guides, d'interferometres, de modulateurs et de detecteurs. Chaque acteur industriel decrit aujourd'hui ses blocs avec une nomenclature proprietaire, rendant l'ecosysteme opaque et non interoperable. Un langage ouvert et minimal est indispensable pour echanger des bibliotheques, generer la documentation et brancher les simulateurs PDK.

La convergence avec le monde des circuits electroniques impose :

- des netlists optiques lisibles par les foundries;
- des fichiers de configuration partages entre travaux académiques et lignes de production;
- une documentation vivante qui accompagne chaque revision de masque.

MML-PHO fournit cette couche intermediaire : il reste suffisamment simple pour voyager dans un e-mail mais assez structuré pour etre traduit en formats proprietaires.

## 2.5 Moment charniere

Nous entrons dans une ere ou la photonique rencontre les vehicules autonomes, les constellations spatiales, les IA embarquees et les reseaux quantiques. Sans langage partage, chaque projet repart de zero et reproduit les memes erreurs. Cette decennie est le bon moment pour stabiliser une norme germinienne : simple, ouverte, scalable, capable de faire dialoguer humains, IA et machines de fabrication.

Les signaux faibles convergent :

- explosion des investissements dans les Lidar, ONN et fibres spatiales;
- democratisation des outils CAD photoniques accessibles via APIs;
- attente croissante de transparence et de verification formelle.

Unifier le langage aujourd'hui garantit que les prochaines plateformes seront natives MML-PHO, donc cooperatives par construction.

## 2.6 Cartographie des notations existantes

Pour planifier la transition, il faut inventorier les notations actuellement utilisees :

- **Optique geometrique** : matrices ABCD, polaires, indexation des surfaces.
- **Telecom** : Poincare, constellations I/Q, parametres OSNR/BER.
- **Photonique integree** : netlists proprietaires, scripts Python propres a chaque PDK.
- **IA** : descriptions JSON ou YAML des topologies ONN.

La traduction systematique de ces notations vers MML-PHO permet de construire des bibliotheques d'equivalences prêtes a l'emploi.

## 2.7 Programme de migration

Une migration reussie passe par :

1. **Wrappers** : scripts qui convertissent les fichiers legaux (SPICE, Lumerical) en MML-PHO.
2. **Guides** : checklists pour les equipes afin de remplir les champs minimaux.
3. **Formations** : ateliers pour expliquer la philosophie germinienne et la valeur pour les projets.
4. **Outillage** : connecteurs Git, validateurs, visualiseurs.

Ce programme transforme un objectif abstrait ("unifier") en plan d'action concret et mesurable.

