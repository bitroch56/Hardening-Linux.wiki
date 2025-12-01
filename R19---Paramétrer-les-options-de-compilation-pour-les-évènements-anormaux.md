# Paramétrer les options de compilation pour les évènements
anormaux

Indice: R19
Niveau de durcissement: Élevé
Person: Nath'

# Objectif

La liste ci-dessous présente les options de compilation du noyau recommandées pour réagir aux évènements anormaux.
```
# Émet un rapport sur les conditions d'appel à la macro noyau BUG()
# et tue le processus à l'origine de l'appel. Ne pas positionner cette variable
# peut passer sous silence un certain nombre d'erreurs critiques.
CONFIG_BUG=y
# Arrête le système en cas d'erreur critique pour couper court à tout comportement
# erroné.
CONFIG_PANIC_ON_OOPS=y
# Empêche le redémarrage de la machine suite à un panic ce qui coupe court à
# toute tentative d'attaque par force brute. Ceci a évidemment un impact fort
# sur des serveurs en production.
CONFIG_PANIC_TIMEOUT=-1
```
# Procédure
Il est possible de vérifier les valeurs via ces commandes :
```
grep CONFIG_BUG /boot/config-$(uname -r)
grep CONFIG_PANIC_ON_OOPS /boot/config-$(uname -r)
grep CONFIG_PANIC_TIMEOUT /boot/config-$(uname -r)
```

Si ces valeurs ne sont pas activées, vous pouvez créer un noyau en vous aidant de la documentation [HELP01](https://github.com/bitroch56/Hardening-Linux/wiki/HELP01-%E2%80%90-Reconstruire-un-noyau). Ainsi vous pourrez modifier les valeurs conseillées.