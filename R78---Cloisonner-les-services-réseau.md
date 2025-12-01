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
- Séparer les bases de données des applications pour limiter les impacts en cas de compromission.

2. Segmentation réseau
- Placer les services dans des VLANs ou sous-réseaux séparés.
- Restreindre les communications inter-services au strict nécessaire.
- Mettre en place des pare-feux locaux et des règles d’ACL pour filtrer le trafic entre services.

3. Supervision et audits
- Surveiller chaque service individuellement.
- Limiter les droits et les ports ouverts pour réduire la surface d’attaque.
- Activer les journaux d’accès et analyser les logs pour détecter des comportements anormaux.
- Mettre en place des alertes pour toute tentative de connexion non autorisée.

4. Contrôle des interfaces et ports
- Vérifier que chaque service n’écoute que sur les interfaces réseau nécessaires.
- Éviter l’écoute sur toutes les adresses (0.0.0.0 ou ::) si ce n’est pas indispensable.
- Pour SSH et autres services critiques, spécifier l’adresse IP exacte dans la configuration.

5. Durcissement des services
- Désactiver les fonctionnalités non utilisées des services.
- Appliquer les mises à jour et correctifs de sécurité régulièrement.
- Utiliser des mécanismes de confinement comme AppArmor ou SELinux lorsque disponible.

6. Tests de sécurité réguliers
- Effectuer des scans de vulnérabilités et audits de configuration.
- Tester les services avec des outils comme nmap pour vérifier les ports ouverts et l’exposition réseau.
- Valider que la segmentation et les restrictions d’accès sont effectives.

# Sources
- [ANSSI - Recommandations pour la mise en place de cloisonnement système](https://cyber.gouv.fr/publications/recommandations-pour-la-mise-en-place-de-cloisonnement-systeme)