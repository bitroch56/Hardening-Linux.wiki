# Activer et configurer le LSM Yama

Indice: R11
Niveau de durcissement: Intermédiaire
Person: Hugo CHAV

Niveau : Intermédiaire

Il est recommandé de charger le module de sécurité Yama lors du démarrage, par
exemple en passant la directive security=yama au noyau, et d’affecter à l’option de
configuration du noyau kernel.yama.ptrace_scope une valeur au moins égale à 1.

En effectuant la commande suivante, on peut vérifier la valeur de la configuration : 
```bash
 cat /proc/sys/kernel/yama/ptrace_scope
```

Sur ma VM Debian, on peut remarquer que de base la valeur est de 0 : 
<img width="614" height="38" alt="image" src="https://github.com/user-attachments/assets/107282af-7f98-4a55-a688-89d1b158942f" />
