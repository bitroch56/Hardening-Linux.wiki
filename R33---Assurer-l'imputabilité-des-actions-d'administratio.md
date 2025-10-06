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
1.2 Désactivation du compte root
```
# Verrouiller le mot de passe root
sudo usermod -L -e 1 root

# Désactiver le shell de connexion
sudo usermod -s /bin/false root
```

2. Activer la journalisation des commandes sudo
Par défaut, sudo journalise déjà les commandes exécutées dans /var/log/auth.log.
Mais on peut renforcer cette traçabilité avec quelques options dans /etc/sudoers.
```
sudo visudo
```
Si les lignes suivantes ne sont pas présentes, rajoutez-les : 
```
Defaults logfile="/var/log/sudo.log"
Defaults log_input,log_output
Defaults iolog_dir="/var/log/sudo-io"
Defaults timestamp_timeout=0
```
Explications :
- logfile → journal texte lisible facilement ;
- log_input, log_output → capture les entrées/sorties des sessions sudo ;
- timestamp_timeout=0 → redemande le mot de passe à chaque commande.

N'oubliez pas de protéger les journaux !
```
sudo chmod 0600 /var/log/sudo.log
sudo chmod 0700 /var/log/sudo-io
sudo chown root:root /var/log/sudo*
```

3. Journaliser la création de processus avec auditd
Pour une traçabilité encore plus fine, on peut utiliser auditd, le démon d’audit Linux.

Installez les paquets (si nécessaire) : `sudo apt install auditd audispd-plugins`
Activez et lancez le service : 
```
sudo systemctl enable auditd
sudo systemctl start auditd
```

Modifiez le fichier `/etc/audit/rules.d/audit.rules`: 
```
-a exit,always -F arch=b64 -S execve,execveat
-a exit,always -F arch=b32 -S execve,execveat
```

Puis on recharge la configuration : 
```
sudo augenrules --load
sudo systemctl restart auditd
```

Sources : https://www.linuxtricks.fr/wiki/sudo-utiliser-et-parametrer-sudoers
https://cyber.gouv.fr/sites/default/files/document/fr_np_linux_configuration-v2.0.pdf
