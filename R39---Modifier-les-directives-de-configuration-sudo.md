# Modifier les directives de configuration sudo

| Indice | Niveau de durcissement | Contrôle Lynis | Principe de sécurité |
|--------|------------------------|----------------|----------------------|
| R39    | Intermédiaire          | Configuration Sudo | Moindre privilège |

# Objectif
Il est recommandé de durcir la configuration de `sudo` en activant plusieurs directives de sécurité par défaut. Ces options permettent de restreindre l'environnement d'exécution (masquage de permissions, pseudo-terminal obligatoire) et de limiter la surface d'attaque.

Les directives principales à activer sont :
* **noexec** : Empêche l'exécution de binaires (sauf exception).
* **requiretty** : Impose un terminal de login pour l'utilisateur.
* **use_pty** : Force l'utilisation d'un pseudo-tty (protection contre CVE-2005-4890).
* **umask=0077** : Impose un masque restrictif sur les fichiers créés.
* **ignore_dot** : Ignore le chemin courant « . » dans le `$PATH`.
* **env_reset** : Réinitialise les variables d'environnement.

# Mise en place
Il est impératif d'utiliser `visudo` pour éditer le fichier afin de vérifier la syntaxe avant la sauvegarde.

Sur Debian 13, use_tty est déjà déclarée : 

![image.png](image%201.png)

![image.png](image%202.png)

```bash
bitroch@DESKTOP-L4CTMP4:~$ sudo cat /etc/sudoers
#
# This file MUST be edited with the 'visudo' command as root.
#
# Please consider adding local content in /etc/sudoers.d/ instead of
# directly modifying this file.
#
# See the man page for details on how to write a sudoers file.
#
Defaults        env_reset
Defaults        mail_badpass
Defaults        secure_path="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"

# Recommendation 39 : Modifier les directives de configuration sudo
Defaults noexec,requiretty,umask=0077
Defaults ignore_dot,env_reset

# This fixes CVE-2005-4890 and possibly breaks some versions of kdesu
# (#1011624, https://bugs.kde.org/show_bug.cgi?id=452532)
Defaults        use_pty

# This preserves proxy settings from user environments of root
# equivalent users (group sudo)
#Defaults:%sudo env_keep += "http_proxy https_proxy ftp_proxy all_proxy no_proxy"

# This allows running arbitrary commands, but so does ALL, and it means
# different sudoers have their choice of editor respected.
#Defaults:%sudo env_keep += "EDITOR"

# Completely harmless preservation of a user preference.
#Defaults:%sudo env_keep += "GREP_COLOR"

# While you shouldn't normally run git as root, you need to with etckeeper
#Defaults:%sudo env_keep += "GIT_AUTHOR_* GIT_COMMITTER_*"

# Per-user preferences; root won't have sensible values for them.
#Defaults:%sudo env_keep += "EMAIL DEBEMAIL DEBFULLNAME"

# "sudo scp" or "sudo rsync" should be able to use your SSH agent.
#Defaults:%sudo env_keep += "SSH_AGENT_PID SSH_AUTH_SOCK"

# Ditto for GPG agent
#Defaults:%sudo env_keep += "GPG_AGENT_INFO"

# Host alias specification

# User alias specification

# Cmnd alias specification

# User privilege specification
root    ALL=(ALL:ALL) ALL

# Allow members of group sudo to execute any command
%sudo   ALL=(ALL:ALL) ALL

# Ajout nécéssaire : impossible de sudo apt update, sudo su, ...
Defaults:%sudo !noexec
# See sudoers(5) for more information on "@include" directives:

@includedir /etc/sudoers.d
```