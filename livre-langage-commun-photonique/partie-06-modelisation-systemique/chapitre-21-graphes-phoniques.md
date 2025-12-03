# Chapitre 21 — Graphes phoniques (NODE/LINK)

Pour orchestrer des systemes complexes, nous passons d'une vision pipeline a une vision graphe. MML-PHO fournit deux blocs centraux : `NODE` et `LINK`. Cette representation donne une vue macroscopique du reseau photonic, utile pour la supervision, l'optimisation et la resilience.

## 21.1 Noeuds et roles

Un `NODE` encapsule un composant ou une fonction : source, splitter, combiner, filtre, detecteur, controleur. Les champs `role`, `ref` et `state` permettent de relier le noeud a un bloc detaille et de preciser son mode (actif, standby, fault). Cette granularite sert a la supervision temps reel.

Nous ajoutons egalement :

- `coords` ou `geo_ref` pour placer le noeud dans l'espace;
- `owner` (equipe, datacenter, satellite) pour la gouvernance;
- `health_metrics` (loss, drift, alarms) pour suivre la performance.

## 21.2 Liens et contraintes

Les `LINK` definissent les connections physiques ou logiques entre noeuds. On y renseigne `from`, `to`, `medium`, `capacity`, `latency`. Les contraintes (polarisation, bande, directionnalite) deviennent explicites, ce qui permet de verifier automatiquement la compatibilite.

Un `LINK` peut porter `protection`, `redundancy`, `routing_policy`. Ainsi, lorsqu'un outil lit le graphe, il comprend aussi les regles de bascule et les marges d'exploitation. On peut indiquer `sensor_hooks` pour lier un lien a un OTDR ou a une telemetrie en continu.

## 21.3 Visualisations systemiques

Une fois les noeuds et liens definis, il est trivial de generer des graphes interactifs ou des exports vers Graphviz, Neo4j ou des jumeaux numeriques. Le MML sert alors de format pivot entre documentation, simulation et outils de supervision.

Les graphes phoniques peuvent etre enrichis avec :

- des couches (optique, electronique, logique) visibles/invisibles;
- des animations de flux pour visualiser la charge;
- des requetes (ex : `MATCH (n)-[link]->(m) WHERE link.latency>50ns`).

MML-PHO devient donc le langage source pour des representations haut niveau capables d'etre manipulees par des IA d'orchestration.

## 21.4 Graphes dynamiques

Les systemes immersifs (vehicules autonomes, reseaux satellitaires) exigent des graphes qui evoluent dans le temps. Nous ajoutons `timebase`, `valid_from`, `valid_to` a chaque `LINK`/`NODE` pour suivre leur existence. Les outils peuvent ainsi rejouer l'historique du reseau ou simuler des scenarii futurs.

## 21.5 Integration avec la supervision

En associant `telemetry_stream` et `control_api` a chaque noeud, on obtient un mapping direct entre le graph MML et les systems de supervision (SCADA, SDN). Une alerte peut pointer vers l'identifiant MML du composant, ce qui rend le diagnostic plus rapide et cohérent.

