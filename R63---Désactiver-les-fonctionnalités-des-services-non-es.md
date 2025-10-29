# Désactiver les fonctionnalités des services non essentielles

Indice: R63
Niveau de durcissement: Intermédiaire
Person: Hugo CHAV

# Objectif
Les fonctionnalités configurées au niveau des services démarrés doivent être limitées au strict nécessaire dans le but de : 

- Réduire la surface d’attaque,
- Minimiser les risques de vulnérabilités,
- Diminuer la complexité de la configuration.

---


## 1. Identifier les services actifs

Lister les services démarrés automatiquement :
```bash
systemctl list-unit-files --type=service | grep enabled
```

Dans notre cas, aucune fonctionnalité non essentielle n’est activée.