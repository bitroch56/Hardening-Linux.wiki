# R57 - Éviter l'usage d'exécutables avec les droits spéciaux setuid root et setgid root

Indice: R57
Niveau de durcissement: Renforcé
Person: Rémi Orhon

# Description

Les exécutables avec les droits spéciaux `setuid root` et `setgid root` doivent être le moins nombreux possible.
Lorsqu’il est attendu que seuls les administrateurs les exécutent, il faut leur retirer ces droits spéciaux (`setuid` ou `setgid`) et leur préférer les commandes comme `su` ou `sudo`, qui peuvent être surveillées.

# Mise en place
