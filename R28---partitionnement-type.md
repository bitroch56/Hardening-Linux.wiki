# R28 - Partitionnement type

Indice: R28
Niveau de durcissement: Intermédiaire
Person: Hugo CHAV

# Description

Le partitionnement type recommandé est le suivant :

| **Point de montage** | **Options** | **Description** |
| --- | --- | --- |
| / | *(sans option)* | Partition racine, contient le reste de l’arborescence |
| /boot | nosuid,nodev,noexec (noauto opt) | Contient le noyau et le chargeur de démarrage. Pas d’accès nécessaire une fois le boot terminé (sauf mise à jour) |
| /opt | nosuid,nodev (ro opt) | Packages additionnels au système. Montage en lecture seule si non utilisé |
| /tmp | nosuid,nodev,noexec | Fichiers temporaires. Ne doit contenir que des éléments non exécutables. Nettoyé après redémarrage ou préférablement de type tmpfs |
| /srv | nosuid,nodev (noexec,ro opt) | Contient des fichiers servis par un service type Web, FTP… |
| /home | nosuid,nodev,noexec | Contient les répertoires HOME des utilisateurs |
| /proc | hidepid=2 | Contient des informations sur les processus et le système |
| /usr | nodev | Contient la majorité des utilitaires et fichiers système |
| /var | nosuid,nodev,noexec | Partition contenant des fichiers variables (mails, PID, bases de données…) |
| /var/log | nosuid,nodev,noexec | Contient les logs du système |
| /var/tmp | nosuid,nodev,noexec | Fichiers temporaires conservés après extinction |
