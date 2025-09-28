# R54 - Activer le sticky bit sur les répertoires inscriptibles

Indice: R54
Niveau de durcissement: Minimal
Person: Nath'

# Description

Tous les répertoires accessibles en écriture par tous doivent avoir le sticky bit positionné.

# Mise en place

Dans un premier temps il nous faut lister l’ensemble des répertoires modifiables par
tous et sans sticky bit :

```bash
find / -type d \( -perm -0002 -a \! -perm -1000 \) -ls 2>/dev/null
```

Sous WSL la commande diffère légèrement :

![image.png](image%205.png)

A l’heure actuelle, sous Debian 12/13, aucun fichier n’est répertorié sans sticky bit.

Nous pouvons également lister l’ensemble des répertoires modifiables par
tous et dont le propriétaire n’est pas root :

```bash
find / -type d -perm -0002 -a \! -uid 0 -ls 2>/dev/null
```

Si dans votre cas, vous trouvez un répertoire sans sticky bit, activez-le avec la commande suivante :

```bash
chmod +t <PATH>
```

Ce sticky bit permet d’autoriser seulement le propriétaire ou l’utilisateur “root” pour effectuer des modifications ou pour supprimer le dossier.
