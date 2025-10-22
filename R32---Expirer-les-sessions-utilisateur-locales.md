# Expirer les sessions utilisateur locales

Indice: R32
Niveau de durcissement: Intermédiaire
Person: Matthys Ménez

# Description

Les sessions utilisateur locales (console TTY, session graphique) doivent être verrouillées au bout d’un certain délai d’inactivité.

# Mise en place

Premièrement, il n’y a pas de session graphique sur l’ensemble de nos VM, ce qui ne nécessite donc aucune action concernant cette recommendation.

Pour les consoles TTY, il est nécéssaire d’ajouter un script avec la variable TMOUT (timeout) et sa valeur associées. Pour cela, il faut créer un fichier “timeout.sh” dans /etc/profile.d :  

![image.png](image%209.png)

![image.png](image%2010.png)

![image.png](image%2011.png)

Puis faire : `source /etc/profile.d/timeout.sh`