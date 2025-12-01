# Désactiver le chargement des modules noyau

| Indice | Niveau de durcissement | Contrôle Lynis | Principe de sécurité |
|--------|------------------------|----------------|----------------------|
| R10    | Renforcé               | KRNL-6000 — Kernel sysctl values | Intégrité |

# Objectif
Il est recommandé de bloquer le chargement des modules noyau par l’activation de
l’option de configuration du noyau kernel.modules_disabled. Cela empêche le chargement de tout module noyau après le démarrage, ce qui peut réduire la surface d’attaque du système (par exemple, en empêchant l’ajout de pilotes réseau ou de systèmes de fichiers non autorisés).

# Mise en place
```bash
nano kernel_module.conf
```

```bash
# Interdit le chargement des modules noyau (sauf ceux déjà chargés à ce point)
kernel.modules_disabled=1
```

# Augmentation du score Lynis
Le score Lynis pour cette recommandation augmente car elle est concernée par le contrôle KRNL-6000 - Kernel sysctl values.