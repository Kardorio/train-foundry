# Train Foundry

## Toujours partir d'un repo à jour

Le joueur travaille sur ce projet depuis plusieurs PC. Avant toute tâche (code,
version, changelog, commit, packaging), lancer `git fetch origin` et comparer la
branche locale à `origin/master` :

- en retard sur `origin/master` (pas de modifs locales) : prévenir le joueur et
  faire `git pull --ff-only` avant de commencer ;
- branche divergente ou modifs locales non commitées : s'arrêter et demander
  comment intégrer, sans rien écraser.

**Pourquoi :** un correctif a été préparé sur une base périmée (version 1.4.7)
alors qu'une 1.5.0 avait été poussée depuis un autre PC. Le push a été refusé
et il a fallu rebaser puis renuméroter en 1.5.1.
