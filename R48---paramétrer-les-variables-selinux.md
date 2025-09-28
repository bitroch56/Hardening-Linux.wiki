# R48 - Paramétrer les variables SELinux

Indice: R48
Niveau de durcissement: Élevé
Person: Matthys Ménez

Il est recommandé d’appliquer les politiques de sécurité suivantes :

- Interdit aux processus de rendre exécutable leur tas - heap - ;
- Interdit aux processus d’avoir une zone mémoire avec des droits en écriture - w - et en exécution - x - ;
- Interdit aux processus le droit de rendre leur pile - stack - exécutable ;
- Interdit le chargement dynamique des modules par n’importe quel processus ;
- Interdit les logins SSH de se connecter directement en rôle sysadmin.
