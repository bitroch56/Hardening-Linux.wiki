# R33 - Assurer l'imputabilité des actions d'administration

Indice: R33
Niveau de durcissement: Intermédiaire
Person: Nath'

# Description

Les actions d’administration nécessitant des privilèges doivent être tracées afin de pouvoir identifier l’administrateur à l’origine d’une activité malveillante. 

Plusieurs approches permettent de répondre à cette problématique. Une première, la plus courante, consiste à utiliser des comptes dédiés pour chaque administrateur et à utiliser sudo pour toute commande privilégiée. Une seconde, plus puissante, consiste à identifier l’utilisateur de manière unique sur le système, puis à journaliser la création de tout processus avec auditd.

Plusieurs approches peuvent également être combinées pour avoir une meilleure traçabilité.

# Mise en place
