# Effectuer des mises à jour régulières

Indice: R61
Niveau de durcissement: Minimal
Person: Nath'

# Objectif

Il est recommandé d’avoir une procédure de mise à jour de sécurité régulière et réactive.

# Classification

Indice : R61
Niveau de durcissement : Minimal
Principe : Mise à jour

# Sources

* Periodic Updates, [https://wiki.debian.org/PeriodicUpdates](https://wiki.debian.org/PeriodicUpdates)
* Fréquence des mises à jour debian, [https://www.debian.org/doc/manuals/securing-debian-manual/ch10.en.html#keep-up-to-date](https://www.debian.org/doc/manuals/securing-debian-manual/ch10.en.html#keep-up-to-date)

# Procédure

## Bonnes pratiques

1. **Séparer sécurité et mises à jour générales** :
    - Sécurité : automatique
    - Autres paquets : manuel ou planifié périodiquement
2. **Tester les mises à jour sur un clone ou VM snapshot** avant de les appliquer sur un serveur critique.
3. **Surveiller les alertes CVE** si il y a une gestion des services exposés.
4. **Planifier un redémarrage régulier** pour appliquer les mises à jour du noyau si nécessaire

## Vérification des mises à jour disponibles

Pour lister les mises à jour disponibles :

```
apt update
apt list --upgradable
```

- `apt update` : synchronise la liste des paquets avec les dépôts configurés.
- `apt list --upgradable` : montre les paquets qui ont une version plus récente disponible.

## Installer les mises à jour manuellement

Pour mettre à jour tous les paquets :

```bash
apt upgrade
```

## Automatiser les mises à jour de sécurité

Debian propose un paquet dédié : `unattended-upgrades`.

1. Installation

```bash
apt install unattended-upgrades apt-listchanges
```

2. Activer les mises à jour automatiques

```bash
dpkg-reconfigure unattended-upgrades
```
3. Copier les configurations du fichier `/etc/apt/apt.conf.d/50unattended-upgrades` :
```
cp /etc/apt/apt.conf.d/50unattended-upgrades /etc/apt/apt.conf.d/52unattended-upgrades-local
```

4. Modifier le fichier `/etc/apt/apt.conf.d/52unattended-upgrades-local` et décommentez les lignes que vous souhaitez pour mettre à jour les paquets automatiquements

5. (Optionnel) Vous pouvez également être notifié par mail lors des mises à jours via la ligne suivante :
`Unattended-Upgrade::Mail "admin@example.com";`

6. Pour configurer la fréquence des màj, rendez-vous dans `/etc/apt/apt.conf.d/10periodic
` et modifier les paramètres suivants : 
```
APT::Periodic::Update-Package-Lists "1";     // Met à jour la liste des paquets tous les jours
APT::Periodic::Download-Upgradeable-Packages "1"; 
APT::Periodic::AutocleanInterval "7";       // Nettoyage automatique des anciens paquets chaque semaine
APT::Periodic::Unattended-Upgrade "1";      // Appliquer les mises à jour automatiques tous les jours
```

7. On peut alors lancer un test avec la commande suivante : `sudo unattended-upgrades --dry-run --debug`

# Commentaires

Voici un aperçu du fichier `` :

<img width="1093" height="807" alt="2025-12-01_12-55" src="https://github.com/user-attachments/assets/f5d14b24-d1bd-4738-9687-dad191642f53" />
