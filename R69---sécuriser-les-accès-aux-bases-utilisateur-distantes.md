# R69 - Sécuriser les accès aux bases utilisateur distantes

Indice: R69
Niveau de durcissement: Intermédiaire
Person: Matthys Ménez

Lorsque les bases utilisateur sont stockées sur un serveur réseau distant, NSS doit être configuré pour établir une liaison sécurisée permettant au minimum d’authentifier le serveur et de protéger le canal de communication.

## Situation actuelle : pas de service d’authentification distant

Sur notre VM Debian, **aucun service d’authentification distant n’est utilisé**.

- Toutes les informations d’utilisateurs sont **stockées localement** dans `/etc/passwd`, `/etc/shadow` et `/etc/group`.
- Aucun serveur LDAP, NIS ou autre annuaire distant n’est configuré ni accessible.
- Par conséquent, il n’y a **aucun risque lié à l’authentification réseau** ou à l’interception de mots de passe sur un canal distant.

Cette configuration garantit que l’accès utilisateur reste strictement local et sécurisé.

## Cas où un service d’authentification distant serait nécessaire

Si des comptes utilisateur devaient être gérés sur un **serveur distant**, il faudrait :

1. **Choisir un protocole sécurisé**
    - LDAP avec LDAPS ou StartTLS
    - Kerberos/SSSD pour une authentification centralisée
    - Éviter NIS non chiffré sauf encapsulation via VPN ou tunnel sécurisé
2. **Authentifier le serveur distant**
    - Vérifier les certificats SSL/TLS pour s’assurer de l’identité du serveur
    - Configurer le client pour refuser les connexions à des serveurs non fiables
3. **Chiffrer les communications**
    - Utiliser LDAPS ou StartTLS pour LDAP
    - S’assurer que toutes les informations d’authentification transitent de manière sécurisée
4. **Configurer NSS (Name Service Switch)**
    - Modifier `/etc/nsswitch.conf` pour utiliser le service distant :
        
        ```bash
        passwd:     files ldap
        shadow:     files ldap
        group:      files ldap
        ```
        
5. Sécuriser les fichiers de configuration
    
    ```bash
    chmod 600 /etc/ldap/ldap.conf
    chmod 600 /etc/sssd/sssd.conf
    ```
    
6. **Tester avant déploiement**
    - Vérifier que les utilisateurs distants peuvent s’authentifier
    - S’assurer que l’accès local reste fonctionnel

Cette approche permet de centraliser la gestion des comptes tout en garantissant la sécurité et la confidentialité des mots de passe.
