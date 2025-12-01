# Paramétrer les options de compilation pour les plugins du compilateur

Indice: R21

Niveau de durcissement: Élevé

Person: Hugo CHAV


# Description

# Configuration
La liste ci-dessous présente les options de compilation du noyau recommandées pour configurer les plugins du compilateur.

Active le support des plugins du compilateur (implique l'usage de GCC).
```
CONFIG_GCC_PLUGINS=y
```
Amplifie la génération d'entropie au démarrage de l'équipement pour ceux ayant des sources d'entropie inappropriées
```bash
CONFIG_GCC_PLUGIN_LATENT_ENTROPY=y
```
Nettoie le contenu de la pile au moment de l'appel système exit.
```bash
CONFIG_GCC_PLUGIN_STACKLEAK=y
```
Impose l'initialisation des structures en mémoire pour éviter la fuite de données par superposition avec une ancienne structure.
```bash
CONFIG_GCC_PLUGIN_STRUCTLEAK=y
```
Globalisation de l'option précédente au cas du passage de structure par référence entre fonction si celles -ci ont des champs non initialisés.
```
CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF_ALL=y
```
Construit un plan mémoire aléatoire pour les structures système du noyau. Cette option a un impact fort sur les performances. 
L'option :  CONFIG_GCC_PLUGIN_RANDSTRUCT_PERFORMANCE=y est à utiliser en substitution si cet impact n'est pas acceptable.
```bash
CONFIG_GCC_PLUGIN_RANDSTRUCT=y
```
# Mise en place


