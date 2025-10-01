# Limiter l'utilisation de commandes nécessitant la directive EXEC

Indice: R41
Niveau de durcissement: Renforcé
Person: Matthys Ménez

# Description

Les commandes nécessitant l’exécution de sous-processus, directive EXEC doivent être explicitement listées et réduites autant que possible au strict minimum.

# Mise en place
Pour l'exemple, j'ai créé un utilisateur test et un group master autorisé uniquement à faire des mises à jour. 
Pour cela, il faut créer l'entrée dans le fichier "/etc/sudoers" via la commande `sudo visudo` :
<img width="2292" height="980" alt="image" src="https://github.com/user-attachments/assets/8dee2f5a-72f5-4e84-8433-1870b564bb5b" />
Puis se connecter à "testuser" pour essayer une commande, en tant qu'admin, pour faire une MAJ (fonctionne, attendu), et pour lire un fichier (ne fonctionne pas) :
<img width="2322" height="838" alt="image" src="https://github.com/user-attachments/assets/653c5726-977f-4754-8c29-6093b038ed81" />
