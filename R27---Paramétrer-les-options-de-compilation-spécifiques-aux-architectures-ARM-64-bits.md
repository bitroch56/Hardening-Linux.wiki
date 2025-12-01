# Paramétrer les options de compilation spécifiques aux architectures ARM 64 bits

Indice: R27
Niveau de durcissement: Élevé
Person: Nath'

# Objectif

La liste ci-dessous présente les options de compilation du noyau recommandées pour les architectures de type ARM 64 bits.
```
# Interdit l'utilisation d'adresses mémoire en dessous d'une certaine valeur
# (contre -mesure contre les null pointer dereference).
CONFIG_DEFAULT_MMAP_MIN_ADDR =32768
# Rend non prédictible l'adresse de base du noyau , cette option complexifie
# la tâche d'un attaquant. L'entropie nécessaire à la génération de l'aléa
# doit être fournie par l'UEFI ou, à défaut , par le chargeur de démarrage.
CONFIG_RANDOMIZE_BASE=y
# Interdit les accès par le noyau à la mémoire utilisateur (mécanisme
# équivalent sur ARM à SMAP sur 86_64).
CONFIG_ARM64_SW_TTBR0_PAN=y
# Contre mesure à l'attaque Meltdown.
CONFIG_UNMAP_KERNEL_AT_EL0=y
```

# Procédure

Il est possible de vérifier les valeurs via la commande suivante :
```bash 
grep -E 'CONFIG_DEFAULT_MMAP_MIN_ADDR|CONFIG_RANDOMIZE_BASE|CONFIG_ARM64_SW_TTBR0_PAN|CONFIG_UNMAP_KERNEL_AT_EL0' /boot/config-$(uname -r)
```

Si ces valeurs sont activées, vous pouvez modfifier votre noyau en suivant la documentation [HELP01](https://github.com/bitroch56/Hardening-Linux/wiki/HELP01-%E2%80%90-Reconstruire-un-noyau) avec les options désactivées.

# Sources
- [Recommandations de sécurité relatives à un système GNU/Linux](https://cyber.gouv.fr/publications/recommandations-de-securite-relatives-un-systeme-gnulinux).