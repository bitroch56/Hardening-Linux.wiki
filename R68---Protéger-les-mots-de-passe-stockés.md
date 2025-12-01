# Protéger les mots de passe stockés

Indice: R68
Niveau de durcissement: Minimal
Person: Rémi Orhon

# Description

Tout mot de passe doit être protégé par des mécanismes cryptographiques évitant de les exposer en clair à un attaquant. Pour cela, se référer à la section *4.6 Stockage de mots de passe* du guide *Recommandations relatives à l’authentification multifacteur et aux mots de passe*.

# Mise en place

Debian utilise déjà `yescrypt` par défaut pour chiffrer les mots de passe. Dans `/etc/shadow`.

1. Vérifier que `yescrypt` est bien activé avec `$y` :

```bash
$ grep <username> /etc/shadow
...
<username>:$y$j9T$xxxx:20342:0:99999:7:::
...
```

2. Sauvegarder la configuration par défaut :

```bash
cp /etc/pam.d/common-password /etc/pam.d/common-password.save
```

3. Rajouter un argument `rounds=11` à la ligne suivante du fichier `/etc/pam.d/common-password` pour suivre la recommandation de l'ANSSI :

```bash
$ nano /etc/pam.d/common-password
...
~~~~password [success=1 default=ignore] pam_unix.so obscure yescrypt rounds=11
...
```

Les arguments suivants doivent être présent dans la ligne ci-dessus :
- `yescrypt` : fonction de dérivation memory-hard moderne (recommandée).
- `rounds=11` : augmente la difficulté (par défaut suffisant, mais peut être ajusté).
- `obscure` : applique des vérifications basiques sur la complexité du mot de passe.