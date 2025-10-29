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

##  Principe 

> « Ce qui n’est pas utilisé ne doit pas être activé. »

Un service mal configuré ou trop complet peut exposer :
- Des ports inutiles,
- Des modules ou API non sécurisées,
- Des chemins d’accès ou logs supplémentaires exploitables.

L’ANSSI recommande donc de :
1. **Analyser chaque service installé** ;
2. **Identifier ses fonctionnalités optionnelles** ;
3. **Désactiver tout ce qui n’est pas nécessaire** à la mission du système.

---

## 1. Identifier les services actifs

Lister les services démarrés automatiquement :
```bash
systemctl list-unit-files --type=service | grep enabled
```

Dans notre cas, aucune fonctionnalité non essentielle n’est activée.