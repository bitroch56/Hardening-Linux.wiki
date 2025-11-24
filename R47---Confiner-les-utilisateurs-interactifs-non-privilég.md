# Confiner les utilisateurs interactifs non privilégiés

Indice: R47
Niveau de durcissement: Élevé
Person: Hugo CHAV

# Description

Les utilisateurs interactifs non privilégiés d’un système doivent être confinés en leur associant un utilisateur SELinux confiné.

# Mise en place

## A finir

Tout d'abord, il faut vérifier les utilisateur SELinux disponibles : 

```bash
semanage user -l
```

Ensuite, il faut associer un des utilisateurs à un utilisateur SELinux confiné
```bash
sudo semanage login -a -s test
``````

Test (on doit retoruver l'utilisateur ajouté) : 
```bash
semanage login -l
```