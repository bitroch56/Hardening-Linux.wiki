# Paramétrer les variables SELinux

Indice: R48
Niveau de durcissement: Élevé
Person: Matthys Ménez

# Description
Cette recommandation vise à configurer les booléens du module de sécurité SELinux pour renforcer le confinement des processus et réduire les vecteurs d'exploitation mémoire.

# Synthèse des recommendations 
Il est recommandé d’appliquer les politiques de sécurité suivantes :
```bash
# Interdiction de rendre le tas (heap) exécutable
setsebool -P allow_execheap 0

# Interdiction de rendre la pile (stack) exécutable
setsebool -P allow_execstack 0

# Interdiction des zones mémoire à la fois inscriptibles et exécutables (W^X)
setsebool -P allow_execmem 0

# Interdiction du chargement de module par des processus non autorisés
setsebool -P secure_mode_insmod 1

# Interdiction de se connecter directement en SSH avec le rôle sysadmin
setsebool -P ssh_sysadm_login 0
```
| Politique de sécurité | Variable SELinux associée | Description | Apport pour la sécurité |
| :--- | :--- | :--- | :--- |
| **Interdiction tas exécutable** | `allow_execheap=off` | Empêche un processus d'exécuter du code situé dans sa mémoire dynamique (tas/heap). | **Anti-Exploit :** Bloque les attaques par dépassement de tas (Heap Overflow) visant à injecter et exécuter un shellcode. |
| **Interdiction pile exécutable** | `allow_execstack=off` | Empêche l'exécution de code situé dans la pile (stack) du processus. | **Anti-Exploit :** Bloque les attaques classiques par dépassement de tampon (Stack Buffer Overflow). |
| **Interdiction mémoire W+X** | `allow_execmem=off` | Applique le principe W^X (Write XOR Execute) : une page mémoire ne peut être à la fois modifiable et exécutable. | **Protection Mémoire :** Empêche un attaquant d'écrire du code malveillant en mémoire puis de l'exécuter. |
| **Verrouillage modules noyau** | `secure_mode_insmod=on` | Empêche la plupart des processus de charger dynamiquement des modules noyau, même s'ils sont root (hors contexte spécifique). | **Intégrité Noyau :** Limite le risque d'installation de rootkits noyau (LKM) en cas de compromission d'un service. |
| **Restriction SSH Sysadmin** | `ssh_sysadm_login=off` | Empêche un utilisateur d'obtenir directement les privilèges d'administration maximale via SSH. | **Contrôle d'accès :** Force l'administrateur à se connecter avec un compte standard puis à escalader ses privilèges (sudo/su), assurant une meilleure traçabilité. |

# Quid de Debian
Puisque nous sommes sur Debian, la stratégie de remplacement pour se conformer à l'esprit de cette recommandation est de l'effectuer via AppArmor :
* AppArmor : Activé par défaut. Il confine les programmes (profils) en limitant leurs accès fichiers et capacités (capabilities), bloquant implicitement le chargement de modules ou l'exécution de mémoire suspecte si le profil est bien fait.
* Sysctl & Systemd : La protection contre les piles/tas exécutables est gérée nativement par le noyau (NX bit) et renforcée par les options de compilation vues précédemment (CONFIG_STRICT_...).
* Les unités systemd peuvent être durcies individuellement (ex: MemoryDenyWriteExecute=yes).