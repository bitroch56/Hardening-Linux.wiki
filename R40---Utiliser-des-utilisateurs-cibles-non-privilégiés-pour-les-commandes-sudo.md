# Utiliser des utilisateurs cibles non-privilégiés pour les commandes sudo

Indice: R40
Niveau de durcissement: Intermédiaire
Person: Nath'

# Objectif
Les utilisateurs cibles d’une règle doivent autant que possible être des utilisateurs
non privilégiés (c’est-à-dire non root).

# Procédure

Pourquoi cibler des utilisateurs non-privilégiés avec sudo ?
Voici une liste des principes détaillés :
- Principe du moindre privilège : plutôt que d’accorder l’accès root total, on donne juste les droits nécessaires en faisant exécuter une commande par un compte avec peu de privilèges.
- Réduction de la surface d’élévation : si la commande lancée a une faille, un compte non-privilégié est moins dangereux qu’un shell root.
- Imputabilité et contrôle : plus simple d’auditer/contrôler ce que chaque administrateur fait quand on limite les commandes et le compte cible.


Exemple 1 : création d'un utilisateur
```
# compte de service sans shell interactif
sudo useradd -r -s /usr/sbin/nologin -d /nonexistent svc_backup
# (optionnel) créer un répertoire de travail sécurisé
sudo mkdir -p /var/lib/svc_backup
sudo chown svc_backup:svc_backup /var/lib/svc_backup
```

Exemple 2 — exécution d’un script précis en tant qu’utilisateur non-root

Crée un script /usr/local/bin/rotate_backups.sh appartenant à root:root, exécutable, et invocable via sudo :
```bash
sudo chown root:root /usr/local/bin/rotate_backups.sh
sudo chmod 0755 /usr/local/bin/rotate_backups.sh
```

# Sources
- [Sudoers Manual](https://www.sudo.ws/docs/man/sudoers.man/)
- [Recommandations de sécurité relatives à un système GNU/Linux](https://cyber.gouv.fr/publications/recommandations-de-securite-relatives-un-systeme-gnulinux)