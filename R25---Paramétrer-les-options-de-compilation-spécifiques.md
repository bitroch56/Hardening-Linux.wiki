# Paramétrer les options de compilation spécifiques
aux architectures x86_64 bits

Indice: R25
Niveau de durcissement: Élevé
Person: Hugo CHAV

# Description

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

