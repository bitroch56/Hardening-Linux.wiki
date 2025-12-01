# Protéger la base de données des scellés

Indice: R77
Niveau de durcissement: Élevé
Person: Nath'

# Objectif

La base de données de scellement doit être protégée de tout accès frauduleux par des mécanismes de signature cryptographique (avec la clé utilisée pour la signature non enregistrée localement en clair), ou être éventuellement stockée sur une machine distincte de celle sur laquelle le scellement est réalisé.

# Procédure
Empêcher tout accès frauduleux aux informations de scellement, en particulier la signature des données, afin d’assurer l’intégrité et l’authenticité des scellés.

1. Signature cryptographique sécurisée
- Les entrées de la base doivent être signées pour garantir leur authenticité.
- La clé privée utilisée pour la signature ne doit jamais être stockée en clair sur la machine qui fait le scellement.

2. Séparation physique ou logique
- La base de données peut être hébergée sur une machine distincte de celle qui réalise le scellement.
- Cette séparation réduit les risques d’accès direct à la base en cas de compromission de la machine de scellement.

3. Gestion des clés
- Utiliser un module matériel de sécurité (HSM) ou un service de gestion de clés pour stocker la clé privée.
- La signature doit se faire via le HSM ou le service, de manière à ce que la clé ne quitte jamais le dispositif sécurisé.

4. Contrôles d’accès
- Restreindre les droits d’accès à la base uniquement aux services et utilisateurs autorisés.
- Auditer les accès et tenir un journal sécurisé des opérations.

5. Bonnes pratiques supplémentaires
- Chiffrer la base de données au repos pour réduire les risques si le stockage est compromis.
- Si une machine distante est utilisée pour stocker la base, sécuriser les communications (TLS mutualisé, VPN, etc.).
- Mettre en place des tests d’intégrité réguliers pour détecter toute modification non autorisée des scellés.

# Sources
- [Recommandations de sécurité relatives à un système GNU/Linux](https://cyber.gouv.fr/publications/recommandations-de-securite-relatives-un-systeme-gnulinux)
- [NIST - Recommendation for Key Management](https://csrc.nist.gov/pubs/sp/800/57/pt1/r5/final)