# Utiliser des utilisateurs cibles non-privilégiés pour les commandes sudo

Indice: R40
Niveau de durcissement: Intermédiaire
Person: Nath'

Les utilisateurs cibles d’une règle doivent autant que possible être des utilisateurs
non privilégiés (c’est-à-dire non root).

# Pourquoi cibler des utilisateurs non-privilégiés avec sudo
Voici une liste des principes détaillés :
- Principe du moindre privilège : plutôt que d’accorder l’accès root total, on donne juste les droits nécessaires en faisant exécuter une commande par un compte avec peu de privilèges.
- Réduction de la surface d’élévation : si la commande lancée a une faille, un compte non-privilégié est moins dangereux qu’un shell root.
- Imputabilité et contrôle : plus simple d’auditer/contrôler ce que chaque administrateur fait quand on limite les commandes et le compte cible.