Indice: R17

Niveau de durcissement: Élevé

Person : Hugo CHAVENEAU 

# Description

L’objectif de la recommandation R17 est de renforcer la sécurité de l’allocateur mémoire du noyau Linux (SLAB/SLUB). L’allocateur mémoire gère la création, la mise en cache et la libération de nombreux objets internes — une zone fréquemment ciblée par les attaques (overflow, use-after-free, corruption des métadonnées…). Activer ces options permet au noyau d’appliquer : de la randomisation, de l’intégrité renforcée, du nettoyage systématique de la mémoire, une détection plus complète des anomalies.

# Configuration
La liste ci-dessous présente les options de compilation du noyau recommandées pour
durcir l’allocateur mémoire.

Positionne les informations de chaînage des blocs libres de l'allocateur de manière aléatoire.
```bash
CONFIG_SLAB_FREELIST_RANDOM=y
```
La vairiable CONFI_SLAB est une dépendance de CONFIG_SLAB_FREELIST_RANDOM
```bash
CONFIG_SLUB=y
```
Protège les métadonnées de l'allocateur en intégrité.
```bash
CONFIG_SLAB_FREELIST_HARDENED=y
```
A partir de la version 4.13 du noyau , cette option désactive le merge des caches SLAB
```bash
CONFIG_SLAB_MERGE_DEFAULT=n
```
Active la vérification des structures de l'allocateur mémoire et réinitialise à zéro les zones allouées à leur libération (nécessite l'activation de l'option de configuration de la mémoire page_poison=on ajoutée à la liste des paramètres du noyau lors du démarrage). Il est préférable d'utiliser l'option de configuration slub_debug de la mémoire ajoutée à la liste des paramètres du noyayau lors du démarrage car elle permet une gestion plus fine du slub debug.
```bash
CONFIG_SLUB_DEBUG=y
```
Nettoie les pages mémoire au moment de leur libération.
```bash
CONFIG_PAGE_POISONING=y
```
Nettoyage en profondeur désactivé. Cette option a un coût important, cependant si l'impact en performance est compatible avec le besoin opérationnel de l'équipement il est recommandé de l'activer (<=5.10)
```bash
CONFIG_PAGE_POISONING_NO_SANITY=y
```
Le nettoyage des pages mémoire est effectué avec une réécriture de zéros en lieu et place des données (<=5.10)
```bash
CONFIG_PAGE_POISONING_ZERO=y
```
Désactive la rétrocompatibilité avec brk() qui rend impossible une implémentation de brk() avec l'ASLR.
```bash
CONFIG_COMPAT_BRK is not set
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
CONFIG_SLUB=y
CONFIG_SLAB_FREELIST_RANDOM=y
CONFIG_SLAB_FREELIST_HARDENED=y
CONFIG_SLAB_MERGE_DEFAULT=n
CONFIG_PAGE_POISONING_ZERO=y
CONFIG_SLUB_DEBUG=y
CONFIG_COMPAT_BRK is not set #mettre yes lors de la compilation
```

Ensuite, il faut compiler et exécuter le nouveau noyau : 
```bash
make -j$(nproc)
sudo make modules_install
sudo make install
sudo update-grub
sudo reboot
```

Vérification 
```bash
uname -r
grep -E 'SLUB|SLAB_FREELIST_RANDOM|SLAB_FREELIST_HARDENED' /boot/config-$(uname -r)
```
<img width="1003" height="252" alt="image" src="https://github.com/user-attachments/assets/b82f4db4-4017-41e8-bac2-13bd83f0caf6" />


# Source 

Guide de l'anssi (version 2) : [fr_np_linux_configuration-v2.0.pdf](https://github.com/user-attachments/files/23850067/fr_np_linux_configuration-v2.0.pdf)

