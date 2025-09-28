# R31 - Utiliser des mots de passe robustes

Indice: R31
Niveau de durcissement: Minimal
Person: Rémi Orhon

# Description

Il est conseillé d’appliquer les recommandations de la note technique « Recommandations relatives à l’authentification multifacteur et aux mots de passe ».
Ce mot de passe doit être unique et propre à chaque machine.

# Mise en place

Le guide de l’ANSSI indique donc qu’un mot de passe, pour qu’il soit très robuste, doit : 

- Comporter au moins 15 caractères
- Être “complexe” (caractères spéciaux, nombres, pas d’informations personelles, si possible aléatoire ou passphrase)
- Unique et propre à chaque machine
- …

Pour changer son mot de passe, il faut exécuter la commande suivante : 

```bash
sudo passwd [utilisateur]
```

Pour s’assurer de créer des mots de passe suffisamment complexes et uniques, l’ANSSI recommande l’utilisation d’un générateur de mots de passe (exemple: Keepass).
