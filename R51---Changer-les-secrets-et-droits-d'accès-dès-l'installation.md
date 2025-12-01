# Changer les secrets et droits d'accès dès l'installation

Indice: R51
Niveau de durcissement: Renforcé
Person: Nath'

# Objectif

Tous les fichiers sensibles et ceux qui concourent aux mécanismes d’authentification doivent être mis en place dès l’installation du système. Si des secrets par défaut sont préconfigurés, ils doivent alors être remplacés pendant, ou juste après, la phase d’installation du système.

# Procédure
Tous les fichiers sensibles générés ou installés avec le système, ainsi que ceux participant à l’authentification (certificats d’autorité racine, clés publiques, certificats, mots de passe par défaut…), doivent être sécurisés dès l’installation.

Actions à mettre en place :

1. Remplacer les secrets par défaut :
- Mots de passe initiaux des comptes systèmes (ex : root ou comptes de service).
- Clés ou certificats fournis par défaut par le système ou les logiciels installés.
- Mots de passe internes aux services installés.

2. Vérifier les permissions et droits d’accès :
- Tous les fichiers sensibles doivent être lisibles uniquement par les comptes autorisés (souvent root ou le propriétaire).
- Les fichiers d’authentification doivent avoir des permissions restrictives (chmod 600 ou équivalent).

3. Documenter ou consigner :
- L’emplacement des secrets modifiés et leurs droits d’accès.
- Toute action effectuée sur les secrets par défaut.

Voici un exemple de configuration : 
```bash
# Modifier le mot de passe root
sudo passwd root

# Restreindre l’accès à une clé privée générée
chmod 600 /etc/ssl/private/server.key
chown root:root /etc/ssl/private/server.key
```

# Sources
- [Recommandations de sécurité relatives à un système GNU/Linux](https://cyber.gouv.fr/publications/recommandations-de-securite-relatives-un-systeme-gnulinux)
- [Permission de fichiers](https://www.debian.org/doc/manuals/debian-reference/ch01.fr.html#thenumericmodefoinchmodbcommands)