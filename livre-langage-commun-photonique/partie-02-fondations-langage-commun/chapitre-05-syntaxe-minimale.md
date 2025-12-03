# Chapitre 05 — Syntaxe minimale d'un langage photonic

Une ontologie n'est utile que si elle est ecrite avec une syntaxe claire. Ce chapitre detaille les regles MML-PHO qui garantissent lisibilite humaine et simplicite de parsing. Nous cherchons un equilibre entre concision et expressivite pour que les fichiers puissent voyager par simple texte brut.

## 5.1 Principes de design

La syntaxe adopte des blocs `IDENT -> { cle:valeur; }` sur une a trois lignes. Les clefs sont en snake_case court, les valeurs portent leur unite quand c'est pertinent (nm, ps, dB). Aucune indentation complexe, pas de guillemets inutiles, pas de parentheses opaques. La clarte prime.

Quelques regles pratiques :

- limiter les lignes a 80-100 caracteres pour rester lisible dans tout terminal;
- toujours expliciter les unites plutot que de supposer un contexte;
- conserver l'ordre logique `type`, `lambda`, `power`, `role`, `links` afin de faciliter la lecture diagonale.

Cette discipline transforme chaque bloc en micro-carte mentale du composant.

## 5.2 Tokens et commentaires

Chaque document commence par un en-tete `[MML:PHO 1.0]` suivi de commentaires `#`. Les tokens `type`, `role`, `link`, `scene` sont reserves pour garantir la coherence inter-fichiers. On peut composer de nouveaux tokens via le champ `ext:` pour annoncer des extensions sans casser la compatibilite.

Nous encourageons l'usage de commentaires courts et signifiants, par exemple :

```
# Scene urbaine haute luminosite
SCENE_URB -> { type:scene; env:urban; illum:sunlight; visibility:8km; }
```

Les commentaires servent a contextualiser sans polluer la structure. Les tokens reserves assurent qu'un parseur minimal sait deja interpreter l'essentiel.

## 5.3 Lisibilite et parseurs

Le langage evite les symboles exotiques afin de rester ASCII. Cette decision facilite la transmission, la revue et l'utilisation dans des environnements restrictifs (radios, satellites). Elle simplifie aussi l'ecriture de parseurs en Python, Rust ou C, car la grammaire tient en quelques regles deterministes.

Nous recommandons :

- de verifier les fichiers avec un linter simple (regex) avant commit;
- de garder les blocs courts pour permettre une recherche rapide;
- d'utiliser des identifiants stables pour suivre l'historique des composants.

En consequence, MML-PHO s'integre facilement a Git, aux systemes industriels legacy et aux chaines CI/CD.

## 5.4 Schemas de validation

Pour garantir l'interoperabilite, nous proposons deux niveaux de schema :

- **Schema leger** (regex) pour verifier rapidemment dans un editeur;
- **Schema JSON** complet pour la CI/CD (via `mml-pho.schema.json`).

Chaque projet devrait inclure ces schemas et automatiser leur execution lors des commits.

## 5.5 Style guide collaboratif

Afin d'eviter les divergences, adoptez un style guide :

- un identifiant majuscule pour les entites physiques (`PULSE_TX`);
- camelCase pour les noms de pipelines (`pipeLidarUrban`) si l'on veut differencier des versions;
- commentaires precedes de `#` placés avant le bloc qu'ils decrivent;
- ordre des champs stable (`type`, `role`, `lambda`, `power`, ...).

Ce style guide est fourni dans le dossier `docs/style-guide.md` (a creer lors de l'industrialisation) et sert de reference lors des revues de code photonique.

