# Limiter l'utilisation de commandes nécessitant la directive EXEC

| Indice | Niveau de durcissement | Contrôle Lynis | Principe de sécurité |
|--------|------------------------|----------------|----------------------|
| R41    | Renforcé               | Configuration Sudo | Moindre privilège |

# Objectif
Les commandes nécessitant l’exécution de sous-processus (directive EXEC) doivent être explicitement listées et réduites autant que possible au strict minimum. Cette restriction permet d'appliquer le principe de moindre privilège en limitant les actions que les administrateurs ou processus délégués peuvent effectuer via `sudo`.

# Mise en place
Pour illustrer cette mesure, nous allons créer un groupe spécifique (`master`) autorisé uniquement à effectuer des mises à jour système, interdisant toute autre commande. Pour cela, il faut créer l'entrée dans le fichier "/etc/sudoers" via la commande `sudo visudo` :
```bash
Cmnd_Alias MAJ = /usr/bin/apt update, /usr/bin/apt upgrade, /usr/bin/dpkg
%master ALL=(ALL) MAJ
Defaults:%master !noexec
```
Puis se connecter à "testuser" pour essayer une commande, en tant qu'admin, pour faire une MAJ (fonctionne, attendu), et pour lire un fichier (ne fonctionne pas) : 
```bash
bitroch@DESKTOP-L4CTMP4:~$ sudo su testuser
$ sudo apt update
[sudo] password for testuser:
Hit:1 http://deb.debian.org/debian trixie InRelease
Get:2 http://security.debian.org/debian-security trixie-security InRelease [43.4 kB]
Get:3 http://ftp.debian.org/debian trixie-backports InRelease [53.8 kB]
Get:4 http://deb.debian.org/debian trixie-updates InRelease [47.3 kB]
Get:5 http://ftp.debian.org/debian trixie-backports/main arm64 Packages.diff/Index [63.3 kB]
Get:6 http://ftp.debian.org/debian trixie-backports/main Translation-en.diff/Index [39.8 kB]
Get:7 http://ftp.debian.org/debian trixie-backports/main arm64 Packages T-2025-10-01-0205.57-F-2025-09-29-0832.51.pdiff [2,672 B]
Get:7 http://ftp.debian.org/debian trixie-backports/main arm64 Packages T-2025-10-01-0205.57-F-2025-09-29-0832.51.pdiff [2,672 B]
Get:8 http://ftp.debian.org/debian trixie-backports/main Translation-en T-2025-09-29-0204.42-F-2025-09-29-0204.42.pdiff [707 B]
Get:8 http://ftp.debian.org/debian trixie-backports/main Translation-en T-2025-09-29-0204.42-F-2025-09-29-0204.42.pdiff [707 B]
Fetched 251 kB in 1s (184 kB/s)
All packages are up to date.
$ sudo cat /etc/group
Sorry, user testuser is not allowed to execute '/usr/bin/cat /etc/group' as root on DESKTOP-L4CTMP4.localdomain.
$ exit
```