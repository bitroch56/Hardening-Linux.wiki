# Paramétrer les options de configuration de la mémoire

Indice: R08
Niveau de durcissement: Intermédiaire
Person: Nath'

# Description

Les listes ci-dessous présentent les options de configuration de la mémoire recommandées.

# Mise en place

Dans `/etc/default/grub` on modifier la ligne suivante :
`GRUB_CMDLINE_LINUX_DEFAULT="quiet splash page_poison=on pti=on slab_nomerge=yes slub_debug=FZP spectre_v2=on spec_store_bypass_disable=seccomp mds=full,nosmt mce=0 page_alloc.shuffle=1 rng_core.default_quality=500"`

Voici les options que nous avons décidé de mettre en place :
- page_poison=on → protège contre la fuite de données mémoire.
- pti=on → force la protection Meltdown.
- slab_nomerge=yes → empêche les fusions de slabs (heap hardening).
- slub_debug=FZP → durcit contre des corruptions mémoire (tests, red zoning, poisoning).
- spectre_v2=on → atténuation Spectre v2.
- spec_store_bypass_disable=seccomp → atténuation Spectre v4.
- mds=full,nosmt → contre MDS/TAA (mais désactive HyperThreading).
- mce=0 : Cette option force un kernel panic immédiat sur certaines erreurs matérielles.
- page_alloc.shuffle=1 : Active la randomisation des allocations de pages mémoire.
- rng_core.default_quality=500 : Améliore l’utilisation du générateur matériel de nombres aléatoires (HWRNG) via le TPM.

Voici celles que nous n'avons pas configuré :
- l1tf=full,force : il est utile uniquement pour les hyperviseurs qui exécutent des VM non fiables. Effet secondaire : désactive SMT (HyperThreading), ce qui peut plomber les perfs d’un serveur.

Source : https://cyber.gouv.fr/sites/default/files/document/fr_np_linux_configuration-v2.0.pdf