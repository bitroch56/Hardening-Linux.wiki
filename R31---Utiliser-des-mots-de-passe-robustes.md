# Utiliser des mots de passe robustes



# Objectif

Il est conseillé d’appliquer les recommandations de la note technique « Recommandations relatives à l’authentification multifacteur et aux mots de passe ».
Ce mot de passe doit être unique et propre à chaque machine.

# Classification

Indice: R31  
Niveau de durcissement : Minimal  
Principes : Comptes d'accès, Authentification

# Sources

* _Recommandations de configuration d'un système GNU/Linux_, ANSSI, rubrique _Comptes d'accès_, [https://www.ssi.gouv.fr/reco-securite-systeme-linux](https://www.ssi.gouv.fr/reco-securite-systeme-linux)
* _Authentification multifacteurs et mots de passe_, ANSSI, [https://www.ssi.gouv.fr/mots-de-passe/](https://www.ssi.gouv.fr/mots-de-passe/)

# Procédure

Le guide de l’ANSSI indique donc qu’un mot de passe, pour qu’il soit très robuste, doit : 

- Comporter au moins 15 caractères
- Être “complexe” (caractères spéciaux, nombres, pas d’informations personelles, si possible aléatoire ou passphrase)
- Unique et propre à chaque machine

Pour changer son mot de passe, il faut exécuter la commande suivante : 

```bash
sudo passwd [utilisateur]
```

Pour s’assurer de créer des mots de passe suffisamment complexes et uniques, l’ANSSI recommande l’utilisation d’un générateur de mots de passe (exemple: Keepass).