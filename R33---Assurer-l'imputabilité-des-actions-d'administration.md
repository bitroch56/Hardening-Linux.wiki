# Assurer l'imputabilité des actions d'administration

Indice: R33
Niveau de durcissement: Intermédiaire
Person: Nath'

# Objectif

Les actions d’administration nécessitant des privilèges doivent être tracées afin de pouvoir identifier l’administrateur à l’origine d’une activité malveillante. 

>Plusieurs approches permettent de répondre à cette problématique. Une première, la plus courante, consiste à utiliser des comptes dédiés pour chaque administrateur et à utiliser sudo pour toute commande privilégiée. Une seconde, plus puissante, consiste à identifier l’utilisateur de manière unique sur le système, puis à journaliser la création de tout processus avec auditd.
Plusieurs approches peuvent également être combinées pour avoir une meilleure traçabilité.

## Usage de comptes d'administration dédiés et de sudo
Chaque administrateur doit disposer d’un ou plusieurs comptes nominatifs d’administration
dédiés (local ou distant) et ne pas utiliser le compte d’administration système
(ou root) comme compte d’accès pour l’administration. Les secrets d’authentification
doivent être différents suivant le compte utilisé.
Le compte d’administration système (ou root) doit être désactivé. Les actions nécessitant
des droits privilégiés devront donc reposer sur sudo qui journalisera les commandes
réalisées.
La désactivation d’un compte peut passer par l’invalidation de ce compte au niveau
de son mot de passe (suppression du champ pw_passwd dans le shadow et shell de
login à /bin/false). Ces mesures n’empêchent cependant pas un administrateur
d’exécuter sudo bash et d’obtenir un shell root. Elles sont donc à combiner avec
une mesure organisationnelle d’interdiction de l’usage du compte root.
- Verrouillage d'un compte
```usermod -L -e 1 <compte >```
- Désactivation du shell de login
```usermod -s /bin/false <compte >```

## Journalisation de la création de tout processus
La journalisation de la création de tout nouveau processus permet de reconstituer
l’enchaînement des opérations effectuées sur le système. Il est donc ensuite possible
d’imputer une action à un administrateur sous réserve que celui-ci ait été identifié
de manière nominative et unique. Cette identification peut se faire entre autres par
l’usage d’un compte dédié ou d’identifiants dédiés (clef SSH utilisée pour la connexion…).
Il faudra journaliser cet événement avec les données d’identification et le
PID du processus initial.
Il est possible de journaliser la création de processus sur le système avec les règles
auditd suivantes :
```-a exit ,always -F arch=b64 -S execve ,execveat```
```-a exit ,always -F arch=b32 -S execve ,execveat```
Il est important de réaliser que le volume de log généré par cette méthode peut
être très important en fonction des tâches effectuées sur le système. Il est donc
conseillé d’utiliser cette méthode en combinaison d’un export de logs régulier
comme conseillé dans le guide Recommandations de sécurité pour l’architecture d’un
système de journalisation [7].

# Procédure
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

# Sources
- [Recommandations de sécurité relatives à un système GNU/Linux](https://cyber.gouv.fr/publications/recommandations-de-securite-relatives-un-systeme-gnulinux)
