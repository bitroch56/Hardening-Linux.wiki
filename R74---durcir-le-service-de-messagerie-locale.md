# R74 - Durcir le service de messagerie locale

Indice: R74
Niveau de durcissement: Intermédiaire
Person: Rémi Orhon

Quand un service de messagerie est installé sur la machine, il doit être configuré pour n’accepter que :

- les messages à destination d’un compte utilisateur local à la machine;
- les connexions sur l’interface réseau de la boucle locale, les connexions distantes au service de messagerie doivent être rejetées.

## Situation actuelle : pas de serveur de messagerie local

Sur notre VM Debian, aucun serveur de messagerie **n’est installé**.

Cela signifie que :

- Nous ne recevons ni n’envoyons de mails directement depuis la machine.
- Il n’existe aucun service SMTP exposé sur les interfaces réseau.
- La surface d’attaque liée aux relais ouverts ou aux vulnérabilités de messagerie est donc **nulle**.

En résumé, pour cette VM, **la messagerie locale ne pose aucun risque**.

## Cas où un serveur de messagerie serait installé

Si un serveur comme Exim4 ou Postfix était installé, il faudrait le durcir rapidement pour éviter qu’il devienne un relais ouvert :

1. **Limiter la réception aux mails locaux**
    - Accepter uniquement les messages destinés à des comptes utilisateurs de la machine.
    - Ne pas accepter de mails pour des destinataires externes.
2. **Restreindre l’écoute réseau**
    - Configurer le serveur pour écouter uniquement sur l’interface de boucle locale (`127.0.0.1` ou `lo`).
    - Vérifier avec :
        
        ```
        ss -tlnp | grep :25
        ```
        
        pour s’assurer qu’aucune interface externe n’est exposée.
        
3. **Option alternative légère**
    - Installer `ssmtp` si la VM n’a besoin que d’envoyer des mails vers un serveur SMTP externe.
    - Cela élimine tout risque de relais ouvert et réduit la complexité.

En appliquant ces étapes, un serveur de messagerie local peut être utilisé **de manière sécurisée** sans exposer la VM à des attaques par mail relay.
