# Utiliser des comptes de service uniques et exclusifs

Indice: R35
Niveau de durcissement: Intermédiaire
Person: Hugo CHAV

# Description

Chaque service métier (nginx, php, mysql, …) ajouté par l’administrateur doit posséder
son propre compte système dédié.

Cette règlementation permet de limiter les droits d'écritures (w), de lecture (r) et d'exécution (x) à certains fichier / dossier pour certains utilisateurs et groupes.

# Mise en place