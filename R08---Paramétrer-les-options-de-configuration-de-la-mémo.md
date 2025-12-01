# Paramétrer les options de configuration de la mémoire

Indice: R08
Niveau de durcissement: Intermédiaire
Person: Nath'

# Description

Les listes ci-dessous présentent les options de configuration de la mémoire recommandées.
## Listes des options de configuration de la mémoire recommandées
- l1tf=full,force : active sans possibilité de désactivation ultérieure toutes les contremesures
pour la vulnérabilité L1 Terminal Fault (L1TF) présente sur la plupart
des processeurs Intel (en 2018 tout du moins). À noter que cela désactive
Symmetric MultiThreading (SMT) et peut donc avoir un impact fort sur les performances
du système. Cette option n’est toutefois nécessaire que lorsque le système
est susceptible d’être utilisé comme hyperviseur. Si les machines virtuelles
sont de confiance, c’est-à-dire avec un système d’exploitation invité à la fois de
confiance et protégé contre la vulnérabilité L1TF, cette option n’est pas nécessaire
et peut même être remplacée par l1tf=off pour maximiser les performances ;

- page_poison=on : active le poisoning des pages de l’allocateur de pages (buddy
allocator). Cette fonctionnalité permet de remplir les pages libérées avec des
motifs lors de leur libération et de vérifier les motifs lors de leur allocation. Ce
remplissage permet de réduire le risque de fuites d’informations à partir des données
libérées ;

- pti=on : force l’utilisation de Page Table Isolation (PTI) y compris sur les processeurs
se prétendant non impactés par la vulnérabilité Meltdown ;

- slab_nomerge=yes (équivalent à CONFIG_SLAB_MERGE_DEFAULT=n) : désactive la
fusion de caches slabs (allocations mémoire dynamiques) de taille identique.
Cette fonctionnalité permet de différentier les allocations entre les différents caches slabs, et complique fortement les méthodologies de pétrissage du tas (heap
massaging) en cas de heap overflow ;

- slub_debug=FZP : active certaines options de vérification des caches slabs (allocations
mémoire dynamiques) :
> F active les tests de cohérence des métadonnées des caches slabs,
> Z active le Red Zoning ; dans un cache slab, ajoute une zone rouge après chaque
objet afin de détecter des écritures après celui-ci. Il est important de noter que
la valeur utilisée pour la zone rouge n’est pas aléatoire et qu’il s’agit donc d’un
durcissement bien plus faible que l’utilisation de véritables canaris,
> P active le poisoning des objets et du padding, c’est-à-dire provoque une erreur
lors de l’accès aux zones empoisonnées ;

- spec_store_bypass_disable=seccomp : force le système à utiliser la contre-mesure
par défaut (sur un système x86 supportant seccomp) pour la vulnérabilité Spectre
v4 (Speculative Store Bypass) ;

- spectre_v2=on : force le système à utiliser une contre-mesure pour la vulnérabilité
Spectre v2 (Branch Target Injection). Cette option active spectre_v2_user=on
qui évite les attaques Single Threaded Indirect Branch Predictors (STIBP)
et Indirect Branch Prediction Barrier 12(IBPB) ;

- mds=full,nosmt : force le système à utiliser Microarchitectural Data Sampling
(MDS) pour atténuer les vulnérabilités des processeurs Intel. L’option mds=full,
qui laisse Symmetric MultiThreading (SMT) activé, n’est donc pas une atténuation
complète. Cette atténuation nécessite une mise à jour du microcode Intel
et atténue également la vulnérabilité TSX Asynchronous Abort (TAA) du processeur
Intel sur les systèmes affectés par MDS ;

- mce=0 : force un kernel panic sur les erreurs non corrigées signalées par le support
Machine Check. Sinon, certaines d’entre elles provoquent uniquement l’envoi
d’un SIGBUS, permettant potentiellement à un processus malveillant de continuer
à essayer d’exploiter une vulnérabilité par exemple Rowhammer ;

- page_alloc.shuffle=1 (équivalent à CONFIG_SHUFFLE_PAGE_ALLOCATOR=y) : active
le Page allocator randomization qui améliore les performances pour l’utilisation
du direct-mapped memory-side-cache mais réduit la prévisibilité des allocations
de page et complète ainsi SLAB_FREELIST_RANDOM ;

- rng_core.default_quality=500 : augmente la confiance dans HWRNG du TPM
pour une initialisation robuste et rapide du CSPRNG de Linux en créditant la moitié
de l’entropie qu’il fournit.

# Mise en place

Dans `/etc/default/grub` on modifier la ligne suivante :
```
GRUB_CMDLINE_LINUX_DEFAULT="quiet splash page_poison=on pti=on slab_nomerge=yes slub_debug=FZP spectre_v2=on spec_store_bypass_disable=seccomp mds=full,nosmt mce=0 page_alloc.shuffle=1 rng_core.default_quality=500"
```

Voici les options que nous avons décidé de mettre en place :
- page_poison=on → Active le remplissage des pages libérées avec un motif connu pour protèger contre la fuite de données mémoire.
- pti=on → Active Kernel Page Table Isolation afin de forcer la protection contre les attaques de type Meltdown.
- slab_nomerge=yes → Empêche la fusion de caches slab de tailles proches pour les attaques par corruption de heap.
- slub_debug=FZP → détection précoce de corruptions mémoire (buffer overflow/underflow).
  - F = Fault injection
  - Z = Red zoning
  - P = Poisoning
- spectre_v2=on → Force les mitigations Spectre v2 pour protèger contre les attaques "branch predictor".
- spec_store_bypass_disable=seccomp → Mitigation Spectre v4 appliquée uniquement aux processus l’exigeant via seccomp. Cela permet une mitigation fine sans trop de perte de performance.
- mds=full,nosmt → Mitigations complètes pour MDS/TAA ainsi que la désactivation du SMT. Cela bloque les attaques de microarchitectures CPU par SMT, au prix d’une perte de performance...
- mce=0 : Cette option force un kernel panic immédiat sur certaines erreurs matérielles.
- page_alloc.shuffle=1 : Active la randomisation des allocations de pages mémoire pour rendre les attaques de type "heap grooming" beaucoup plus difficiles.
- rng_core.default_quality=500 : Force le noyau à considérer l’HWRNG (ex : TPM) comme source de haute qualité, améliorant la génération d'entropie initiale.

Voici celles que nous n'avons pas configuré :
- l1tf=full,force : il est utile uniquement pour les hyperviseurs qui exécutent des VM non fiables. Effet secondaire : désactive SMT (HyperThreading), ce qui peut plomber les perfs d’un serveur.

# Source : 
- [RECOMMANDATIONS DE CONFIGURATION D'UN SYSTÈME GNU/LINUX](https://cyber.gouv.fr/sites/default/files/document/fr_np_linux_configuration-v2.0.pdf)