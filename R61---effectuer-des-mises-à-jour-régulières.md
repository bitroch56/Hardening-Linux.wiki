# R61 - Effectuer des mises à jour régulières

Indice: R61
Niveau de durcissement: Minimal
Person: Nath'

# Description

Il est recommandé d’avoir une procédure de mise à jour de sécurité régulière et réactive.

# Mise en place

## Bonnes pratiques

1. **Séparer sécurité et mises à jour générales** :
    - Sécurité : automatique
    - Autres paquets : manuel ou planifié périodiquement
2. **Tester les mises à jour sur un clone ou VM snapshot** avant de les appliquer sur un serveur critique.
3. **Surveiller les alertes CVE** si tu gères des services exposés.
4. **Planifier un redémarrage régulier** pour appliquer les mises à jour du noyau si nécessaire

## Vérification des mises à jour disponibles

Pour lister les mises à jour disponibles :

```
sudo apt update
sudo apt list --upgradable
```

- `apt update` : synchronise la liste des paquets avec les dépôts configurés.
- `apt list --upgradable` : montre les paquets qui ont une version plus récente disponible.

## Installer les mises à jour manuellement

Pour mettre à jour tous les paquets :

```bash
sudo apt upgrade
```

## Automatiser les mises à jour de sécurité

Debian propose un paquet dédié : `unattended-upgrades`.

### Installation

```bash
sudo apt install unattended-upgrades apt-listchanges
```

## Activer les mises à jour automatiques

```bash
sudo dpkg-reconfigure --priority=low unattended-upgrades
```
