# Configurer un alias de messagerie des comptes de service

Indice: R75
Niveau de durcissement: Intermédiaire
Person: Nath'

# Objectif

Pour chaque service exploité sur le système, ainsi que pour le compte d’administrateur (ou root), un alias vers un compte utilisateur administrateur doit être configuré afin que celui-ci reçoive les notifications et les rapports adressés par messagerie électronique.

# Procédure

## Situation actuelle
Sur notre VM Debian, aucun service de messagerie n’est installé et aucun alias n’est nécessaire.

- Les services ne peuvent donc pas envoyer de notifications par mail.
- Il n’y a aucun risque de perte de messages destinés à un compte administrateur.
- La sécurité du compte root n’est pas compromise par la messagerie locale.

## Cas où un serveur de messagerie serait installé

Si un serveur de messagerie était présent, il est recommandé de rediriger les mails des comptes système et administrateurs pour éviter la perte d’informations importantes :

1. **Désactiver les mails envoyés à root**
    - Conformément à la recommandation R33, le compte root doit rester désactivé pour les connexions directes.
2. **Créer des alias de messagerie**
    - Chaque service du système (cron, exim, postfix, etc.) ainsi que le compte root doit avoir un alias pointant vers un compte administrateur actif.
    - Exemple dans `/etc/aliases` :
        
        ```
        service: utilisateur
        root: debian
        postmaster: debian
        ```
        
3. Puis recharger la base des alias :

```bash
sudo newaliases
```
4. On peut alors tester en envoyant un mail :
`echo "Test alias mail" | mail -s "Test" root`

5. Autre cas : environnement avec relais de messagerie (SMTP relay, service externe)

Si le système est configuré pour envoyer les mails vers un serveur SMTP (ex : entreprise, Gmail, ou serveur interne), tu peux rediriger les alias vers des adresses externes : `root: admin@example.com`

6. **Avantages**
    - L’administrateur reçoit toutes les notifications et rapports importants.
    - Aucun message n’est perdu même si le compte root est désactivé.
    - Améliore la visibilité et le suivi des services critiques.

# Sources 
- [Postfix aliases](https://www.postfix.org/aliases.5.html)