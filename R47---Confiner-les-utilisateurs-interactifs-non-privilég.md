# Confiner les utilisateurs interactifs non privilégiés

Indice: R47
Niveau de durcissement: Élevé
Person: Hugo CHAV

# Description

Les utilisateurs interactifs non privilégiés doivent être associés à un rôle SELinux confiné (user_u). Cela garantit qu’ils sont strictement limités dans leurs actions, même si les permissions Unix leur permettraient certaines opérations. SELinux ajoute une protection MAC empêchant toute action non prévue et réduit la surface d’attaque en cas de compromission d’un compte utilisateur.
# Mise en place


Tout d'abord, il faut vérifier les utilisateur SELinux disponibles : 

```bash
semanage user -l
```
<img width="1090" height="522" alt="image" src="https://github.com/user-attachments/assets/f359858f-ff52-45aa-82ce-a99d595128d6" />


Ensuite, il faut associer un des utilisateurs à un utilisateur SELinux confiné
```bash
sudo semanage login -a -s root test
``````
<img width="848" height="61" alt="image" src="https://github.com/user-attachments/assets/67578dc8-c0f4-485f-aa20-ab676e8a7c09" />



Test (on doit retoruver l'utilisateur ajouté) : 
```bash
semanage login -l
```

<img width="1092" height="246" alt="image" src="https://github.com/user-attachments/assets/5fd177fa-13f2-46a3-93d5-45b478390dc6" />
