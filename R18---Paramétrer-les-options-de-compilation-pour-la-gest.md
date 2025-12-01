# Paramétrer les options de compilation pour la gestion des modules noyau

| Indice | Niveau de durcissement | Contrôle Lynis | Principe de sécurité |
|--------|------------------------|----------------|----------------------|
| R18    | Élevé                  | Aucun | Intégrité |

# Objectif
Cette recommandation détaille les paramètres de compilation nécessaires pour sécuriser le chargement et la gestion des modules au sein du noyau Linux.
L'objectif principal est de garantir l'intégrité du système en empêchant l'injection ou le chargement de code malveillant (rootkits) au niveau du noyau via des modules non signés ou non autorisés.

# Mise en place
Ces paramètres doivent être définis dans le fichier de configuration du noyau (généralement `.config`) avant le lancement de la compilation.

# Synthèse des options de compilation
Voici le bloc de configuration à intégrer lors de la compilation du noyau pour respecter les recommandations de sécurité :
```bash
# Activation du support des modules
CONFIG_MODULES=y
# Protection mémoire (Remplace CONFIG_DEBUG_SET_MODULE_RONX pour noyau >=4.11)
CONFIG_STRICT_MODULE_RWX=y
# Signature des modules (Attention : ne pas stripper après signature)
CONFIG_MODULE_SIG=y
# Interdiction de charger des modules non signés ou avec une clé inconnue
CONFIG_MODULE_SIG_FORCE=y
# Signature automatique durant "make modules_install"
CONFIG_MODULE_SIG_ALL=y
# Algorithme de hachage fort (SHA512)
CONFIG_MODULE_SIG_SHA512=y
CONFIG_MODULE_SIG_HASH="sha512"
# Chemin vers la clé privée et le certificat X.509 (relatif à la racine du noyau)
CONFIG_MODULE_SIG_KEY="certs/signing_key.pem"
```

| Option de compilation | Valeur recommandée | Description | Apport |
| :--- | :---: | :--- | :--- |
| `CONFIG_MODULES` | `y` | Active le support du chargement dynamique de modules noyau. | Prérequis nécessaire pour activer les options de sécurité des modules ci-dessous. |
| `CONFIG_STRICT_MODULE_RWX` | `y` | Verrouille les pages mémoire des modules (remplace `CONFIG_DEBUG_SET_MODULE_RONX`). | **Protection mémoire :** Empêche une zone mémoire d'être à la fois modifiable et exécutable (W^X), bloquant l'injection de code malveillant. |
| `CONFIG_MODULE_SIG` | `y` | Active l'infrastructure de vérification de signature des modules. | **Intégrité :** Permet de vérifier que le module n'a pas été altéré. Attention, les modules ne doivent pas être "strippés" après signature. |
| `CONFIG_MODULE_SIG_FORCE` | `y` | Interdit le chargement de modules non signés ou signés avec une clé inconnue. | **Contrôle d'accès :** Empêche le chargement de rootkits ou de drivers non approuvés par l'administrateur. |
| `CONFIG_MODULE_SIG_ALL` | `y` | Signe automatiquement tous les modules lors de l'exécution de `make modules_install`. | **Automatisation :** Évite les erreurs humaines et garantit que tous les modules légitimes sont signés sans intervention manuelle. |
| `CONFIG_MODULE_SIG_SHA512` | `y` | Définit SHA-512 comme algorithme de hachage pour les signatures. | **Robustesse cryptographique :** Utilise un algorithme fort, résistant aux collisions, contrairement à MD5 ou SHA-1. |
| `CONFIG_MODULE_SIG_KEY` | `chemin/vers/cle.pem` | Définit le chemin vers le fichier contenant la clé privée et le certificat X.509. | **Confiance :** Définit l'identité de l'autorité de confiance autorisée à signer les modules pour ce noyau. |
| `CONFIG_PANIC_ON_OOPS` | `y` | Provoque un arrêt complet du système (Kernel Panic) en cas d'erreur "Oops" du noyau. | **Fail-secure :** Empêche le système de continuer à fonctionner dans un état corrompu ou instable potentiellement exploitable. |