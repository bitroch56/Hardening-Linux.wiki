# R10 - Désactiver le chargement des modules noyau

Indice: R10
Niveau de durcissement: Renforcé
Person: Matthys Ménez

Niveau : Renforcé

Il est recommandé de bloquer le chargement des modules noyau par l’activation de
l’option de configuration du noyau kernel.modules_disabled.

```bash
nano kernel_module.conf
```

```bash
# Interdit le chargement des modules noyau (sauf ceux déjà chargés à ce point)
kernel.modules_disabled=1
```

# Augmentation du score Lynis

KRNL-6000 ?
