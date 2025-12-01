# Modifier la valeur par défaut de UMASK

Indice: R36
Niveau de durcissement: Renforcé
Person: Nath'

# Objectif
La valeur par défaut de UMASK des shells doit être positionnée à 0077 pour permettre un accès au fichier ou au répertoire créé en lecture et écriture uniquement à l’utilisateur propriétaire. Celle-ci peut être spécifiée dans le fichier de configuration `/etc/profile` que la plupart des shells (bash, dash, ksh…) utiliseront.

La valeur par défaut de `UMASK` des services doit être étudiée au cas par cas mais devrait généralement être à `0027` (ou plus restrictif). Ceci permet un accès au fichier ou au répertoire créé en lecture uniquement à l’utilisateur propriétaire et à son groupe et un accès en écriture au propriétaire. Pour les services `systemd`, cette valeur peut être spécifiée dans le fichier de configuration du service avec la directive `UMask=0027`.

# Procédure
La UMASK (User file creation MASK) définit les permissions par défaut appliquées lorsqu’un utilisateur ou un processus crée un fichier ou un répertoire.

Exemple :
- UMASK 0077 → fichiers accessibles uniquement au propriétaire
- UMASK 0027 → fichiers accessibles au propriétaire en lecture/écriture et au groupe en lecture

C’est une mesure simple mais efficace pour éviter les fuites de données locales (par exemple, si un fichier de configuration contient un mot de passe ou une clé privée).

On peut voir la configuration actuelle de l'UMASK en tapant `umask`

## Configuration pour les utilisateurs
Ensuite, pour modifier la valeur, suivez ces instructions : 
1. Modifier les fichiers suivants : `/etc/profile`, `/etc/login.defs`, `/etc/skel/.bashrc`, `/etc/skel/.profile`
2. Modifier la ligne "umask" : `umask 0077`
3. Recharger la configuration : `source /etc/profile`
4. Vérifier la valeur de l'umask : `umask`
<img width="381" height="46" alt="image" src="https://github.com/user-attachments/assets/89ccebee-c21c-4881-9a8b-2dc9fa28372b" />

## Configuration pour systemd
1. On choisit le service à éditer : `sudo systemctl edit nginx.service`
2. On y ajoute le umask : 
```bash
[Service]
UMask=0027
```
3. Puis on recharge le service : 
```bash
sudo systemctl daemon-reexec
sudo systemctl daemon-reload
sudo systemctl restart nginx
```
4. On peut ensuite vérifier via la commande : `systemctl cat nginx.service | grep -i umask

## Sources
- [ArchLinux UMASK](https://wiki.archlinux.org/title/Umask)
- [Redhat Managing file system permissions](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/8/html/configuring_basic_system_settings/managing-file-system-permissions_configuring-basic-system-settings)
- Pour aller plus loin : [IT Connect - configurer le umask pour chaque utilisateur](https://www.it-connect.fr/gestion-de-lumask-sous-linux/#B_Configurer_lumask_des_utilisateurs)