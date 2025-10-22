# Assurer l'imputabilité des actions d'administration

Indice: R33
Niveau de durcissement: Intermédiaire
Person: Nath'

# Description

Les actions d’administration nécessitant des privilèges doivent être tracées afin de pouvoir identifier l’administrateur à l’origine d’une activité malveillante. 

Plusieurs approches permettent de répondre à cette problématique. Une première, la plus courante, consiste à utiliser des comptes dédiés pour chaque administrateur et à utiliser sudo pour toute commande privilégiée. Une seconde, plus puissante, consiste à identifier l’utilisateur de manière unique sur le système, puis à journaliser la création de tout processus avec auditd.

Plusieurs approches peuvent également être combinées pour avoir une meilleure traçabilité.

# Mise en place
1. Utiliser des comptes d’administration nominatifs
Chaque administrateur doit avoir un compte personnel (ex : admin_pierre, admin_claire, etc.), différent de son compte utilisateur standard.
Ces comptes :
- ont accès au serveur uniquement pour l’administration,
- utilisent sudo pour exécuter des actions privilégiées,
- ne se connectent jamais directement en root.

1.1 Création d'un compte nominatif
```
sudo adduser admin_pierre
sudo usermod -aG sudo admin_pierre
```

2. Activer la journalisation des commandes sudo
Par défaut, sudo journalise déjà les commandes exécutées dans /var/log/auth.log.

Pour une traçabilité encore plus fine, on peut utiliser auditd, le démon d’audit Linux.

Installez les paquets (si nécessaire) : `sudo apt install auditd audispd-plugins`
Activez et lancez le service : 
```
sudo systemctl enable auditd
sudo systemctl start auditd
```

Modifiez le fichier `/etc/audit/rules.d/admin.rules`: 
```
# Audit des changements sur /etc/sudoers
-w /etc/sudoers -p wa -k sudoers_modif
-w /etc/sudoers.d/ -p wa -k sudoers_modif

# Audit des accès root
-w /bin/su -p x -k root_access
-w /usr/bin/sudo -p x -k sudo_exec

# Audit des fichiers critiques
-w /etc/passwd -p wa -k account_changes
-w /etc/shadow -p wa -k account_changes

# Journaliser la création de processus
-a exit,always -F arch=b64 -S execve,execveat
-a exit,always -F arch=b32 -S execve,execveat
```

Puis on recharge la configuration : 
```
sudo systemctl restart auditd
```

Sources : https://www.linuxtricks.fr/wiki/sudo-utiliser-et-parametrer-sudoers
https://cyber.gouv.fr/sites/default/files/document/fr_np_linux_configuration-v2.0.pdf
