# Activer SELinux avec la politique targeted

Indice: R46
Niveau de durcissement: Élevé
Person: Matthys Ménez

# Description

Il est recommandé d’activer SELinux en mode enforcing et d’utiliser la politique targeted quand la distribution en offre le support et qu’elle n’exploite pas de module de sécurité autre que SELinux.

# Mise en place

# ChatGPT
Voici **comment activer SELinux (policy *targeted*) sur Debian 13**, avec toutes les étapes détaillées et adaptées à ta distribution.

---

# ⚠️ **IMPORTANT : Debian n’utilise PAS SELinux par défaut**

Debian utilise **AppArmor** comme LSM principal.

👉 **SELinux n’est PAS activé par défaut**
👉 **Il n’est pas installé**
👉 **AppArmor doit être désactivé si tu veux SELinux** (les deux ne fonctionnent pas ensemble sur Debian)

C’est pour cela que ta machine **ne montre aucun répertoire `/etc/selinux/`**.

---

# ✔️ **Étapes pour activer SELinux (targeted) sur Debian 13**

---

# **1. Installer SELinux**

```bash
sudo apt update
sudo apt install selinux-basics selinux-policy-default selinux-utils
```

**NOTE :**
Debian ne fournit pas une *policy "targeted"* comme Red Hat.
La politique Debian par défaut s’appelle :

👉 **selinux-policy-default**

Ce n’est pas exactement "targeted", mais c’est son équivalent Debian.

Pour vérifier :

```bash
dpkg -l | grep selinux
```

---

# **2. Activer SELinux**

Exécuter le script officiel Debian :

```bash
sudo selinux-activate
```

Il va :

* modifier `/etc/selinux/config`
* modifier GRUB
* reconfigurer les fichiers
* programmer un *relabel* complet au prochain démarrage

---

# **3. Vérifier le fichier /etc/selinux/config**

```bash
sudo nano /etc/selinux/config
```

Vérifie que tu as :

```
SELINUX=enforcing
SELINUXTYPE=default
```

📌 **Debian → SELINUXTYPE=default**, pas *targeted*

---

# **4. Re-label complet du système**

Debian le fait automatiquement, mais tu peux forcer :

```bash
sudo fixfiles onboot
```

---

# **5. Redémarrer**

```bash
sudo reboot
```

Le premier redémarrage sera très long (jusqu’à 30–60 min selon ton disque), car SELinux doit réétiqueter tout le FS.

---

# **6. Vérifier l’état**

Après redémarrage :

```bash
sestatus
```

Tu dois obtenir :

```
SELinux status:                 enabled
Loaded policy name:             default
Current mode:                   enforcing
Policy MLS status:              enabled (selon config)
```

---

# 📌 Remarque ANSSI

L’ANSSI recommande SELinux **targeted**, mais **Debian ne propose pas "targeted"**.

✔ Debian → SELinux policy = **default**
✖ Debian → pas de "targeted"

Donc **pour Debian 13**, l’application correcte de la reco ANSSI =
👉 *Activer SELinux en enforcing avec la policy default.*

---

# ❓ Tu veux que je t’aide :

* à **désactiver proprement AppArmor** avant d’activer SELinux ?
* à **installer la policy SELinux strict** (plus sécurisée mais très complexe) ?
* ou à **revenir en arrière si ça casse ton système** ?

Je peux t’accompagner étape par étape.
