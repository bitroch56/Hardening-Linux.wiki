# Utiliser des comptes de service uniques et exclusifs

Indice: R35
Niveau de durcissement: Intermédiaire
Person: Hugo CHAV

# Description

Chaque service métier (nginx, php, mysql, …) ajouté par l’administrateur doit posséder
son propre compte système dédié.

Cette règlementation permet de limiter les droits d'écritures (w), de lecture (r) et d'exécution (x) à certains fichier / dossier pour certains utilisateurs et groupes. Cela permet d'appliquer le principe du moindre privilège en n'autorisant les droits de lecture, de modification et de suppression uniquement aux utilisateurs qui en on besoin. 

# Exemple de mise en place

1. Création d'un utilisateur (usr_srv) dédier à l'utilisation d'un service en particulier (serv_test.service) existant : 
```bash
sudo useradd --system --no-create-home --shell /usr/sbin/nologin usr_sr
```
--service : Étant donné qu'il s'agit d'un compte systeme, l'UID doit être < 1000.

--no-create-home : Dans ce cas, il n'a pas besoin de répertoire personnel étant donné qu'il sert uniquement à utilisé le service "serv_test".

--shell /usr/sbin/nologin : Permet d'interdire la connexion interactive.

2. Création d'un nouveau dossier "acl" par exemple : 
```bash
sudo chown -R usr_srvt:usr_srv /etc/systemd/acl/serv_test.service
```
3. Restriction des droits 
```bash
sudo chmod -R 700 /etc/systemd/acl
```
- 700 : permet d'appliquer les droits d'exécution, de lecture et de modification seulement à l'utilisateur possédant le dossier (usr_srv).


