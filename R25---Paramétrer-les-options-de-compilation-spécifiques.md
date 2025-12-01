# Paramétrer les options de compilation spécifiques
aux architectures x86_64 bits

Indice: R25
Niveau de durcissement: Élevé
Person: Hugo CHAV

# Description
Cette recommandation vise à activer un ensemble d’options de compilation supplémentaires permettant de renforcer la sécurité du noyau Linux. Ces options ne relèvent pas directement des mécanismes de durcissement mémoire ou des plugins GCC, mais offrent des protections complémentaires contre les attaques logicielles, les comportements indéfinis ou les opérations dangereuses à la compilation.

# Configuration
La liste ci-dessous présente les options de compilation du noyau recommandées pour les architectures de type x86_64 bits. Elles ne sont pas toutes pertinentes sur des architectures 32 bits.

Permet d'activer le mode 64 bits afin d'avoir accès à certaines protections (ASLR dans notre cas par exemple).
```bash
CONFIG_X86_64=y
```

Configuration par défaut pour les architectures x86 et amd64, qui définit l'adresse minimale qu'un processus est autorisé à mapper à l'aide de mmap.
```bash
CONFIG_DEFAULT_MMAP_MIN_ADDR=65536
```

Rend l’adresse de base du noyau imprévisible à chaque démarrage. Permet de rendre plus complexe les attaques de basées sur des adresses statiques.
```bash
CONFIG_RANDOMIZE_BASE=y
```

Pour randomiser l’emplacement de plusieurs structures internes du noyau : 
```bash
CONFIG_RANDOMIZE_MEMORY=y
```

Il est également conseillé de configurer une séparation stricte entre l’espace mémoire noyau / utilisateur.
```bash
CONFIG_PAGE_TABLE_ISOLATION=y
```

Pour réduire la surface d'attaque, il faut désactivé le mode 32 bits, et interdire la modification de la LDT (Local Descriptor Table) par les processus.
```bash
# CONFIG_IA32_EMULATION is not set
# CONFIG_MODIFY_LDT_SYSCALL is not set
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
CONFIG_X86_64=y
CONFIG_DEFAULT_MMAP_MIN_ADDR=65536
CONFIG_RANDOMIZE_BASE=y
CONFIG_RANDOMIZE_MEMORY=y
CONFIG_PAGE_TABLE_ISOLATION=y
# CONFIG_IA32_EMULATION is not set
# CONFIG_MODIFY_LDT_SYSCALL is not set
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
