A sample command-line application with an entrypoint in `bin/`, library code
in `lib/`, and example unit test in `test/`.

# Task Manager CLI en Dart

Projet de gestionnaire de tâches en ligne de commande, développé en **Dart** (sans Flutter).  
Ce projet valide les compétences requises pour la certification (score ≥ 70/100).

---

## Fonctionnalités
- Ajouter une tâche (titre, priorité : low/medium/high, échéance optionnelle)
- Lister toutes les tâches (tri par priorité ou date)
- Marquer une tâche comme terminée
- Supprimer une tâche
- Persistance des données dans un fichier JSON (`tasks.json`)

---

## Exigences techniques respectées
- Classes abstraites et héritage (`Task` → `UrgentTask`)
- Interface (`Printable`)
- Génériques (`Repository<T>`)
- Exceptions personnalisées (`TaskNotFoundException`)
- Tests unitaires avec le package `test` (≥ 5)

---


