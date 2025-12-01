
Indice: R63
Niveau de durcissement: Intermédiaire
Person: Hugo CHAV

# Description
Les services systèmes (daemon) offrent souvent de nombreuses fonctionnalités configurables. Certaines ne sont pas nécessaires au fonctionnement opérationnel du système et peuvent représenter des vecteurs d’attaque si elles restent actives.
Les fonctionnalités configurées au niveau des services démarrés doivent être limitées au strict nécessaire dans le but de : 

- Réduire la surface d’attaque,
- Minimiser les risques de vulnérabilités,
- Diminuer la complexité de la configuration.

---


# Mise en place

Lister les services démarrés automatiquement :
```bash
systemctl list-unit-files --type=service | grep enabled
```

<img width="664" height="775" alt="image" src="https://github.com/user-attachments/assets/32318c7c-86fc-4545-acf8-272e271222c4" />

Dans mon cas, j'ai apperçu que le bluetooth était activé, hors je ne compte pas l'utiliser, je l'ai donc désactiver : 
```bash
sudo systemctl disable bluetooth
```
