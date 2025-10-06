# Paramétrer les options de configuration du noyau

Indice: R09  
Niveau de durcissement: Intermédiaire  
Person: Rémi Orhon  
Points Lynis: 1

# Description

Le noyau Linux doit être restreint afin de limiter les accès non-autorisés, extraction de données sensibles ou élévation de privilèges.
Le tableau ci-dessous présente les options de configuration du noyau à appliquer, ainsi que leur explication : 

Paramètre | Justification
-- | --
`kernel.dmesg_restrict=1` | Empêche les utilisateurs non privilégiés d’accéder au buffer dmesg, qui peut contenir des informations sensibles sur le système, les modules et les adresses mémoire exploitables pour contourner des protections.
`kernel.kptr_restrict=2` | Cache les adresses du noyau dans /proc afin d’empêcher la fuite d’informations utilisées pour contourner l’ASLR ou développer des exploits ciblant le kernel.
`kernel.pid_max=65536` | Limite la taille de l’espace des PID pour réduire les risques de collisions et compliquer les attaques basées sur la prédiction de numéros de processus.
`kernel.perf_cpu_time_max_percent=1` | Réduit la charge et l’usage du sous-système perf, minimisant les possibilités d’exploitation via les compteurs de performance du processeur.
`kernel.perf_event_max_sample_rate=1` | Diminue la fréquence d’échantillonnage du système de performance pour limiter les risques d’attaques par canaux auxiliaires (side-channels).
`kernel.perf_event_paranoid=2` | Restreint l’accès à perf_event_open() aux seuls utilisateurs privilégiés, empêchant l’observation de données sensibles via les compteurs matériels.
`kernel.randomize_va_space=2` | Active pleinement l’ASLR, rendant la disposition mémoire des processus aléatoire et rendant les attaques par corruption mémoire beaucoup plus complexes.
`kernel.sysrq=0` | Désactive les combinaisons de touches « Magic SysRq » qui permettent d’interagir directement avec le noyau, empêchant un attaquant d’utiliser ces commandes pour compromettre le système.
`kernel.unprivileged_bpf_disabled=1` | Interdit l’utilisation de BPF par des utilisateurs non privilégiés, évitant les exploitations via des filtres BPF malveillants pouvant exécuter du code dans le kernel.
`kernel.panic_on_oops=1` | Force un arrêt ou redémarrage du système en cas d’erreur critique du noyau (oops), afin d’éviter qu’un système dans un état instable ne soit exploité davantage.
`kernel.modules_disabled=1` | Interdit le chargement de nouveaux modules après le démarrage, bloquant toute tentative d’injection de module malveillant pour obtenir un accès privilégié au noyau.

# Contrôle Lynis

Le contrôle Lynis associé fait partie de la catégorie "Kernel" : [KRNL-6000 - Kernel sysctl values](https://cisofy.com/lynis/controls/KRNL-6000/)


# Mise en place

1. Ecrire la configuration recommandée dans un fichier de configuration dédié : 

```bash
nano /etc/sysctl.d/sysctl-kernel.conf
```

```
kernel.dmesg_restrict=1
kernel.kptr_restrict=2
kernel.pid_max=65536
kernel.perf_cpu_time_max_percent=1
kernel.perf_event_max_sample_rate=1
kernel.perf_event_paranoid=2
kernel.randomize_va_space=2
kernel.sysrq=0
kernel.unprivileged_bpf_disabled=1
kernel.panic_on_oops=1
kernel.modules_disabled=1
```

2. Appliquer la configuration : 

```bash
sysctl -p /etc/sysctl.d/sysctl-kernel.conf
```