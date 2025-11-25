# Paramétrer les options de compilation pour la pile réseau

Indice: R22
Niveau de durcissement: Élevé
Person: Matthys Ménez

# Description
Cette page présente les options de compilation du noyau recommandées pour durcir la couche réseau. L'objectif est de réduire la surface d'attaque (en désactivant les protocoles inutilisés) et de prémunir le système contre certaines attaques par déni de service.

# Synthèse des options de compilation
```bash
# Désactivation du support IPv6 (Si non utilisé par le système cible)
# CONFIG_IPV6 is not set

# Protection contre les attaques par inondation de requêtes (SYN Flood)
CONFIG_SYN_COOKIES=y
```

| Option de compilation | Valeur recommandée | Description | Apport pour la sécurité |
| :--- | :---: | :--- | :--- |
| `CONFIG_IPV6` | `n` (ou `# is not set`) | Désactive le support natif du protocole IPv6 dans le noyau. | **Réduction de la surface d'attaque :** Si le système n'utilise pas IPv6, le désactiver élimine toute une classe de vulnérabilités potentielles liées à la pile IPv6. |
| `CONFIG_SYN_COOKIES` | `y` | Active le mécanisme des "SYN Cookies" pour les connexions TCP. | **Disponibilité (Anti-DoS) :** Permet au serveur de résister aux attaques de type "SYN Flood" (saturation de la table des connexions en attente) en évitant d'allouer des ressources tant que la connexion n'est pas validée. |