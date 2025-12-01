# Paramétrer les options de compilation pour les plugins du compilateur

Indice: R21

Niveau de durcissement: Élevé

Person: Hugo CHAV


# Description
Les plugins du compilateur permettent d’ajouter des vérifications de sécurité supplémentaires lors de la compilation du noyau Linux. Ils renforcent la détection de comportements suspects, améliorent la robustesse du code généré et réduisent la surface d’attaque liée aux erreurs de programmation.
Les options suivantes activent différents plugins GCC/Clang intégrés au noyau afin d'augmenter la résilience face à des exploitations potentielles.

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

Pour appliquer ces recommandations, il faut modifier le fichier .config qui se trouvera dans /usr/src/linux-source-6.11/.config.

Mais avant, il faut d'abord le créer à l'aide du noyau actuel : 
```bash
cp /boot/config-$(uname -r) .config
make olddefconfig
```

Ensuite on peut modifier le fichier .config en ajoutant les lignes suivantes : 
```bash
nano /boot/config-$(uname -r) .config
```

```bash
CONFIG_GCC_PLUGINS=y
CONFIG_GCC_PLUGIN_LATENT_ENTROPY=y
CONFIG_GCC_PLUGIN_STACKLEAK=y
CONFIG_GCC_PLUGIN_STRUCTLEAK=y
CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF_ALL=y
CONFIG_GCC_PLUGIN_RANDSTRUCT=y
```

Ensuite, il faut compiler et exécuter le nouveau noyau : 
```bash
make -j$(nproc)
sudo make modules_install
sudo make install
sudo update-grub
sudo reboot
```

# Source 

Guide de l'anssi (version 2) : [fr_np_linux_configuration-v2.0.pdf](https://github.com/user-attachments/files/23850067/fr_np_linux_configuration-v2.0.pdf)
