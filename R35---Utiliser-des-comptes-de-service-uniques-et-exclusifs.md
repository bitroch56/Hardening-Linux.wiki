# Utiliser des comptes de service uniques et exclusifs

Indice: R35
Niveau de durcissement: Intermédiaire
Person: Hugo CHAV

# Description

Chaque service métier (nginx, php, mysql, …) ajouté par l’administrateur doit posséder
son propre compte système dédié.

Cette règlementation permet de limiter les droits d'écritures (w), de lecture (r) et d'exécution (x) à certains fichier / dossier pour certains utilisateurs et groupes. Cela permet d'appliquer le principe du moindre privilège en n'autorisant les droits de lecture, de modification et de suppression uniquement aux utilisateurs qui en on besoin. 

# Exemple de mise en place

- Création d'un nouveau dossier "acl" par exemple.
- Vérification des acl : 
<img width="399" height="139" alt="image" src="https://github.com/user-attachments/assets/cee203e0-14ea-4ac7-a972-c453481ccf1b" />

