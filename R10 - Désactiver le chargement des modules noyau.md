# Désactiver le chargement des modules noyau

| Indice | Niveau de durcissement | Personne | Contrôle Lynis |
|--------|------------------------|----------|----------------|
| R10    | Renforcé               | Matthys Ménez | KRNL-6000 — Kernel sysctl values |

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
Le score Lynis pour cette recommandation augmente car elle est concernée par le contrôle KRNL-6000 - Kernel sysctl values.