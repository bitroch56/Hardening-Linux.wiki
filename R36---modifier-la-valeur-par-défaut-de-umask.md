# R36 - Modifier la valeur par défaut de UMASK

Indice: R36
Niveau de durcissement: Renforcé
Person: Nath'

# Description

La valeur par défaut de UMASK des shells doit être positionnée à 0077 pour permettre un accès au fichier ou au répertoire créé en lecture et écriture uniquement à l’utilisateur propriétaire. Celle-ci peut être spécifiée dans le fichier de configuration `/etc/profile` que la plupart des shells (bash, dash, ksh…) utiliseront.

La valeur par défaut de `UMASK` des services doit être étudiée au cas par cas mais devrait généralement être à `0027` (ou plus restrictif). Ceci permet un accès au fichier ou au répertoire créé en lecture uniquement à l’utilisateur propriétaire et à son groupe et un accès en écriture au propriétaire. Pour les services `systemd`, cette valeur peut être spécifiée dans le fichier de configuration du service avec la directive `UMask=0027`.

# Mise en place
