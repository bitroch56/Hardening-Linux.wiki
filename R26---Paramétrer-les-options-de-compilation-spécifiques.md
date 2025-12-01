# Paramétrer les options de compilation spécifiques (ARM)

| Indice | Niveau de durcissement | Contrôle Lynis | Principe de sécurité |
|--------|------------------------|----------------|----------------------|
| R26    | Élevé                  | KRNL-58xx (Check Kernel Config) | Isolation / Anti-Exploitation |

# Objectif
Cette section couvre les options de sécurité spécifiques aux processeurs de la famille **ARM**.
L'objectif est de tirer parti des fonctionnalités matérielles et logicielles de l'architecture pour protéger la mémoire, empêcher l'exécution de code arbitraire et renforcer l'isolation entre l'espace utilisateur (Userland) et l'espace noyau (Kernel land).

# Mise en place
Ces paramètres doivent être définis dans le fichier de configuration du noyau (généralement `.config`) avant le lancement de la compilation.

# Synthèse des options de compilation

Voici le bloc de configuration recommandé :

```bash
# Protection contre le déréférencement de pointeurs nuls (interdit les adresses basses)
CONFIG_DEFAULT_MMAP_MIN_ADDR=32768

# Maximisation de l'espace d'adressage utilisateur (3Go User / 1Go Kernel)
CONFIG_VMSPLIT_3G=y

# Protection mémoire stricte : Interdiction des pages simultanément inscriptibles et exécutables
CONFIG_STRICT_MEMORY_RWX=y

# Protection d'accès : Le noyau ne doit pas accéder à la mémoire utilisateur (PAN)
CONFIG_CPU_SW_DOMAIN_PAN=y

# Désactivation de la compatibilité avec l'ancienne ABI (Obsolète et dangereuse)
# CONFIG_OABI_COMPAT is not set
```
| Option de compilation | Valeur recommandée | Description | Apport pour la sécurité |
| :--- | :---: | :--- | :--- |
| `CONFIG_DEFAULT_MMAP_MIN_ADDR` | `32768` | Définit l'adresse mémoire virtuelle minimale qu'un processus utilisateur peut allouer. | **Anti-Exploit :** Empêche les attaquants de mapper la page zéro (NULL). Cela neutralise une classe d'attaques ("Null pointer dereference") où le noyau tenterait d'exécuter du code placé à l'adresse 0. |
| `CONFIG_VMSPLIT_3G` | `y` | Configure le partage de la mémoire virtuelle : 3 Go pour l'espace utilisateur, 1 Go pour le noyau. | **Renforcement ASLR :** En augmentant la taille de l'espace utilisateur, on augmente l'entropie (le hasard) de l'ASLR, rendant la prédiction des adresses mémoire plus difficile pour un attaquant. |
| `CONFIG_STRICT_MEMORY_RWX` | `y` | Applique des permissions strictes sur la mémoire noyau (W^X). | **Protection mémoire :** S'assure qu'aucune zone mémoire du noyau n'est à la fois inscriptible et exécutable, bloquant l'injection de code. |
| `CONFIG_CPU_SW_DOMAIN_PAN` | `y` | Active l'émulation logicielle de "Privileged Access Never" (PAN). | **Isolation :** Empêche le noyau d'accéder par inadvertance (ou via exploitation) aux données de l'espace utilisateur. C'est l'équivalent ARM de la protection SMAP sur x86. |
| `CONFIG_OABI_COMPAT` | `n` (ou `# is not set`) | Désactive la compatibilité avec l'ancienne interface binaire (Old ABI). | **Réduction de surface :** L'ancienne ABI (OABI) est obsolète et connue pour introduire des vecteurs d'attaques (notamment via les appels système). Seule l'EABI (Embedded ABI) doit être utilisée. |