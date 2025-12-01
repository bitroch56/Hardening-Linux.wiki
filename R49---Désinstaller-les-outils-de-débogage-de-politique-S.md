# Désinstaller les outils de débogage de politique
SELinux

Indice: R49
Niveau de durcissement: Élevé
Person: Hugo CHAV

# Description

Les outils de débogage de politique (SELinux, AppArmor, audit) permettent d’analyser, tracer et modifier le comportement des politiques de sécurité. Bien qu’utiles en phase de développement ou de test, ces outils représentent un risque en production :

ils exposent des informations détaillées sur les politiques de sécurité,

ils peuvent faciliter la contournement des restrictions,

ils augmentent la surface d’attaque et la probabilité d’une escalade de privilèges.

La règle R49 consiste donc à désinstaller tous les outils de débogage non nécessaires sur un système en production.
# Mise en place
1. Lister les paquets installés
```bash
apt list --installed | grep -E "setools|policycoreutils|dbg"
```
2. Désinstaller les paquets
```bash
sudo apt remove setools policycoreutils-dev auditd-dbg -y
```
3. Vérification
Vérifier que les outils ne sont plus accessibles :
```bash
which seinfo sesearch apol
```