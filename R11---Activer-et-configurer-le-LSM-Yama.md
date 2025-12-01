# Activer et configurer le LSM Yama

Indice: R11
Niveau de durcissement: Intermédiaire
Person: Hugo CHAV

Niveau : Intermédiaire

# Description
Il est recommandé de charger le module de sécurité Yama lors du démarrage, par
exemple en passant la directive security=yama au noyau, et d’affecter à l’option de
configuration du noyau kernel.yama.ptrace_scope une valeur au moins égale à 1.

L’option kernel.yama.ptrace_scope permet de restreindre l’usage de l’appel système ptrace :
*  =0, tous les processus peuvent être débogués pourvu qu’ils partagent le même UID (identifiant utilisateur)
* =1, un processus non privilégié (ne possédant pas CAP_SYS_PTRACE) ne peut déboguer que les
processus descendants, sauf si le processus cible l’a explicitement autorisé avec la commande
prctl(PR_SET_PTRACER, pid, ...)
* =2, seul un processus privilégié (possédant CAP_SYS_PTRACE) peut utiliser ptrace
* =3, aucun processus ne peut utiliser ptrace

# Mise en place

En effectuant la commande suivante, on peut vérifier la valeur de la configuration : 
```bash
 cat /proc/sys/kernel/yama/ptrace_scope
```

Sur ma VM Debian, on peut remarquer que de base la valeur est de 0 : 
<img width="614" height="38" alt="image" src="https://github.com/user-attachments/assets/107282af-7f98-4a55-a688-89d1b158942f" />

On peut changer la valeur de la configuration soit de façon permanente, soit de façon temporaire : 


- Façon permanente : 
Créer un fichier dans lequel on affecte la valeur de la configuration au kernel : 

```bash
echo "kernel.yama.ptrace_scope=2" | sudo tee /etc/sysctl.d/10-yama.conf
```



- Façon temporaire : 
```bash
sudo sysctl -w kernel.yama.ptrace_scope=2
```




On peut vérifier la valeur à l'aide de la commande suivante : 
<img width="652" height="40" alt="image" src="https://github.com/user-attachments/assets/5a046fc1-e8f5-4906-9eaa-e2d12bae1617" />





