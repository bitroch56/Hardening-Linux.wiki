# Activer SELinux avec la politique targeted

Indice: R46
Niveau de durcissement: Élevé
Person: Matthys Ménez

# Description
Cette recommandation décrit l'activation et la configuration du module de sécurité SELinux (Security Enhanced Linux) pour confiner les services et les utilisateurs via la politique "targeted" (ciblée).

# Mise en place
Exécuter la commande suivante pour modifier le fichier de configuration :
```bash
/etc/selinux/config
```

```bash
# Contenu du fichier /etc/selinux/config

# Activation du mode strict (bloque les actions non autorisées)
SELINUX=enforcing

# Choix de la politique ciblée (confine les services réseaux, laisse les utilisateurs tranquilles)
SELINUXTYPE=targeted
```

| Paramètre / Commande | Valeur recommandée | Description | Apport |
| :--- | :---: | :--- | :--- |
| `SELINUX` | `enforcing` | Définit le mode d'opération. `Enforcing` bloque et journalise les actions interdites. `Permissive` ne fait que journaliser (audit). | **Contrôle d'accès obligatoire (MAC) :** Force le respect de la politique de sécurité. Empêche un processus compromis d'accéder à des ressources hors de son périmètre, même s'il est root. |
| `SELINUXTYPE` | `targeted` | Définit le type de politique. "Targeted" cible principalement les services réseaux (démons) tout en laissant une liberté standard aux utilisateurs locaux. | **Équilibre Sécurité/Usabilité :** Protège les services exposés (les plus vulnérables) sans rendre le système inutilisable pour l'administrateur au quotidien. |
| `fixfiles onboot` | - | Commande planifiant la ré-application des étiquettes (labels) de sécurité sur tous les fichiers au prochain redémarrage. | **Intégrité des labels :** SELinux se base sur des étiquettes fichiers étendues. Si elles sont incorrectes, la sécurité est inopérante ou le système peut planter. |
| `usermod -Z` | `user_u` | Associe un compte Linux standard à un contexte utilisateur SELinux restreint (`user_u`). | **Moindre privilège :** Par défaut, les utilisateurs sont `unconfined_u` (non restreints). Cette option permet de brider un utilisateur n'ayant pas besoin de droits d'administration. |

# Quid de Debian 
La recommandation R46 de l'ANSSI mentionne explicitement : "quand la distribution en offre le support et qu’elle n’exploite pas de module de sécurité autre que SELinux."

Debian utilise par défaut AppArmor et non SELinux. Bien qu'il soit techniquement possible d'installer SELinux sur Debian, cela complexifie grandement l'administration et sort des standards de la distribution. Décision : Cette fiche est présente pour la conformité documentaire. Sur notre système cible, nous utiliserons AppArmor (qui répond aux mêmes exigences de confinement obligatoire - MAC).