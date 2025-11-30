# Paramétrer les options de compilation pour les structures de données du noyau

Indice: R16  
Niveau de durcissement: Élevé  
Person: Rémi Orhon

# Description

La liste ci-dessous présente les options de compilation du noyau recommandées pour protéger les structures de données du noyau.

# Mise en place

## ChatGPT
🎯 Objectif

La R16 vise à renforcer la sécurité du noyau Linux en activant plusieurs options de compilation permettant :

d’empêcher la divulgation de données non initialisées ;

de randomiser l’agencement interne des structures du noyau ;

de renforcer la détection d’erreurs mémoire (déréférencement invalide, UAF, corruption) ;

de protéger les allocations mémoire du noyau contre les attaques avancées.

Ces mécanismes compliquent fortement le travail d’un attaquant exploitant une vulnérabilité mémoire.

🛡️ Options de compilation recommandées
🔹 1. Protection contre les fuites d’informations (STRUCTLEAK)
```bash
CONFIG_GCC_PLUGIN_STRUCTLEAK=y
CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF=y
CONFIG_GCC_PLUGIN_STRUCTLEAK_BYREF_ALL=y
```

Empêche la fuite de zones mémoire non initialisées via des structures noyau.

🔹 2. Randomisation des structures internes (RANDSTRUCT)
```bash
CONFIG_GCC_PLUGIN_RANDSTRUCT=y
```

Randomise l’ordre des champs dans les structures sensibles du noyau pour compliquer les corruptions ciblées.

🔹 3. Fortification des fonctions mémoire (FORTIFY_SOURCE)
```bash
CONFIG_FORTIFY_SOURCE=y
```

Ajoute des vérifications renforcées sur memcpy, memmove, strcpy, etc.

🔹 4. Durcissement du slab allocator
```bash
CONFIG_SLAB_FREELIST_HARDENED=y
CONFIG_SLAB_FREELIST_RANDOM=y
CONFIG_SLAB_HARDENED=y
```

Protège mieux les structures dans le cache slab contre les attaques UAF ou freelist poisoning.

🔹 5. Détection de corruption sur les listes internes
```bash
CONFIG_DEBUG_LIST=y
CONFIG_DEBUG_PLIST=y
CONFIG_DEBUG_SLAB=y
```

Active des vérifications supplémentaires permettant de détecter des corruptions de structures.

🧪 Validation

Pour vérifier que les options sont bien appliquées :
```bash
grep -E "STRUCTLEAK|RANDSTRUCT|FORTIFY|SLAB" /boot/config-$(uname -r)
```

Un redémarrage sur le noyau compilé est nécessaire pour appliquer ces protections.

