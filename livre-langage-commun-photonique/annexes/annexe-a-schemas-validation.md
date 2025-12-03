# Annexe A — Schémas et validation MML-PHO

Cette annexe décrit les ressources officielles pour vérifier un document MML-PHO et intégrer ces vérifications dans un flux CI/CD.

## A.1 Schéma JSON de référence

Le fichier `schemas/mml-pho.core.schema.json` (à créer dans votre dépôt) doit contenir :

- la définition des blocs (`type`, `role`, `lambda`, etc.);
- les listes de valeurs autorisées (`detector_type`, `fiber_type`);
- les relations possibles (`PIPE`, `NODE`, `LINK`).

Extrait simplifié :

```
{
  "$schema": "http://json-schema.org/draft-07/schema#",
  "title": "MML-PHO Core",
  "definitions": {
    "pulse": {
      "type": "object",
      "required": ["type", "lambda", "tau"],
      "properties": {
        "type": { "const": "pulse" },
        "lambda": { "type": "string", "pattern": "^[0-9]+(nm|um)$" },
        "tau": { "type": "string", "pattern": "^[0-9]+(fs|ps|ns)$" }
      }
    }
  }
}
```

## A.2 Outils de validation

1. **CLI légère** — script Python :
   ```
   python tools/mml_validate.py livre/**/*.md
   ```
   Le script extrait les blocs MML et vérifie la syntaxe via des regex rapides.

2. **Validation JSON Schema** — conversion des blocs en JSON intermédiaire (`tools/mml_to_json.py`) puis validation via `ajv` ou `jsonschema`.

3. **Tests sémantiques** — exécution de scénarios `pytest` qui chargent les fichiers et s’assurent que les relations (`LINK`) sont cohérentes (polarisation, bande, puissance).

## A.3 Pipeline CI/CD recommandé

| Étape | Action | Outil |
|-------|--------|-------|
| 1 | Lint Markdown | `markdownlint` |
| 2 | Vérification syntaxe MML | `tools/mml_validate.py` |
| 3 | Validation JSON schema | `ajv validate -s schema.json -d export.json` |
| 4 | Tests sémantiques | `pytest tests/mml` |
| 5 | Génération rapports | `tools/mml_report.py` |

Chaque rapport doit être archivé dans `reports/YYYY-MM-DD/` pour assurer la traçabilité.

## A.4 Exemple de rapport

```
=== Rapport MML-PHO ===
Fichier : partie-04/.../chapitre-13-lidar.md
Blocs validés : 12
Warnings : 1 (LINK_SCENE_AB sans visibility)
Actions : ajouter visibility ou scene_ref
```

Ce format minimal est suffisant pour informer l’équipe lors des revues.

