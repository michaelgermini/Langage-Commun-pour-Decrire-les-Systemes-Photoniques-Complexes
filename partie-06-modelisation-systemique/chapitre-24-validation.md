# Chapitre 24 — Validation, coherence, verification formelle

Un langage commun doit aussi servir la qualite. Ce chapitre decrit les mecanismes de verification associes a MML-PHO, depuis les regles syntaxiques jusqu'aux workflows de certification.

## 24.1 Regles de coherence

Les validateurs s'assurent que les connections `LINK` respectent polarisation, bande, niveau de puissance. Ils verifient la presence des champs obligatoires et l'absence de contradictions (ex : detecteur bande 200 MHz connecte a un flux 40 GHz). Ces regles sont partagees pour maintenir une discipline collective.

Nous distinguons :

- des regles statiques (schema, champs requis, valeurs autorisees);
- des regles physiques (budget optique, compatibilite de mode);
- des regles operationnelles (propriete, acces, maintenance).

Les violations sont retournees directement dans le fichier via `lint_results`.

## 24.2 Tests numeriques

On peut attacher a chaque bloc des tests automatiques (scripts, cas limites) via `tests:[...]`. Les outils CI extraient ces infos et declenchent des simulations rapides. La photonique entre ainsi nativement dans les pipelines DevOps.

Une pipeline de test type :

1. detection d'un changement MML;
2. extraction des blocs touches;
3. execution des scripts associes (NLSE, Monte Carlo, bench labo);
4. ecriture des resultats (pass/fail, metriques) dans le MML.

## 24.3 Certification et securite

Pour les architectures critiques (sante, defense, spatial), nous ajoutons des champs `safety`, `classification`, `eye_hazard`. Les programmes de certification peuvent lire le MML et generer la documentation exigee sans ressaisie.

On peut aller plus loin avec `traceability` (liens vers procedures, rapports) et `authority_signoff`. Ainsi, MML-PHO devient la source unique pour prouver qu'un systeme photonic respecte les normes IEC, FDA ou spatiales.

## 24.4 Verification formelle

Les champs `properties` et `assertions` permettent de formaliser des invariants (ex : "la puissance sur DET_RX ne depasse pas 5 mW"). Des outils peuvent traduire ces assertions en contraintes pour des solveurs SMT/Model Checking. On obtient alors une verification formelle du pipeline optique/numerique, complementaire aux tests numeriques classiques.

