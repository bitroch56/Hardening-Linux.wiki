# Cloisonner les services réseau

Indice: R78
Niveau de durcissement: Renforcé
Person: Nath'

# Objectif

Les services réseau doivent autant que possible être hébergés sur des environnements distincts.

Cela évite d’avoir d’autres services potentiellement affectés si l’un d’eux se retrouve compromis sous le même environnement.

# Procédure
Chaque service réseau actif sur un système constitue une potentielle porte d’entrée pour un attaquant si ce service est vulnérable ou mal configuré. Exemples :
- Un site web permettant l’exécution de commandes arbitraires.
- Un processus d’administration sans mécanisme d’authentification fiable.
- Un service réseau obsolète avec une vulnérabilité exploitable.

Voici une liste des actions recommandées :
1. Hébergement séparé des services
- Utiliser des machines virtuelles ou des conteneurs distincts pour chaque service critique.
- Éviter de co-héberger plusieurs services réseau sur le même environnement, surtout si leur criticité ou leur exposition est différente.

2. Segmentation réseau
- Placer les services dans des VLANs ou sous-réseaux séparés.
- Restreindre les communications inter-services au strict nécessaire.

3. Supervision et audits
- Surveiller chaque service individuellement.
- Limiter les droits et les ports ouverts pour réduire la surface d’attaque.

# Sources
- [ANSSI - Recommandations pour la mise en place de cloisonnement système](https://cyber.gouv.fr/publications/recommandations-pour-la-mise-en-place-de-cloisonnement-systeme)