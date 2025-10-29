# Séparer les comptes système et d'administrateur de l’annuaire

Indice: R70
Niveau de durcissement: Intermédiaire
Person: Hugo CHAV

Il est recommandé de ne pas avoir de recouvrement de compte entre ceux utilisés par le système d’exploitation et ceux utilisés pour administrer l’annuaire.

L’usage de comptes administrateur d’annuaire pour effectuer des requêtes d’énumération de comptes par  NSS doit être prohibé.

# En pratique

Rien a faire sur notre VM

# ChatGPT
D’accord, cette recommandation vise à **isoler clairement les comptes système et les comptes administrateurs d’annuaire** pour réduire le risque de compromission et limiter l’accès aux informations sensibles. Voici ce que cela signifie et comment l’appliquer :

---

### 1️⃣ Principes

1. **Comptes système**

   * Ce sont les comptes utilisés par les services ou processus du système (ex. `www-data`, `sshd`, `mysql`).
   * Ils ne doivent **jamais** être utilisés pour administrer un annuaire ou pour se connecter à des systèmes critiques.

2. **Comptes d’administrateur d’annuaire**

   * Ces comptes (ex. `ldapadmin`, `adadmin`) servent uniquement à gérer l’annuaire LDAP/Active Directory.
   * Ils ne doivent **jamais** être utilisés pour exécuter des services système ou des tâches locales sur les serveurs normaux.

3. **Pas de recoupement**

   * Un compte système ne doit pas exister dans l’annuaire avec des droits d’administration.
   * Un compte admin d’annuaire ne doit pas être utilisé comme compte normal sur un serveur.

---

### 2️⃣ Pourquoi c’est important

* Si un compte admin d’annuaire est compromis via un service local, l’attaquant pourrait l’utiliser pour lire ou modifier tous les comptes de l’annuaire.
* Inversement, si un compte système avec peu de restrictions est compromis, il ne doit pas pouvoir interroger l’annuaire pour obtenir des informations sur les utilisateurs.

---

### 3️⃣ Comment appliquer cette règle

1. **Lister tous les comptes système locaux**

```bash
awk -F: '($3 < 1000){print $1}' /etc/passwd
```

* Les UID inférieurs à 1000 sont souvent réservés aux comptes système.

2. **Lister les comptes annuaire**

   * Via LDAP :

```bash
ldapsearch -x -LLL -b "dc=example,dc=com" uid
```

* Ou via AD :

```bash
Get-ADUser -Filter * | Select-Object SamAccountName
```

3. **Vérifier qu’il n’y a pas de recoupement**

   * Aucun compte système local ne doit correspondre à un compte admin d’annuaire.

4. **Séparer les rôles dans les groupes**

   * Par exemple, créer un groupe `ldap-admins` pour les admins annuaire et limiter l’accès aux machines et services nécessaires.

---

### 4️⃣ Bonnes pratiques supplémentaires

* Ne jamais inclure les comptes admin d’annuaire dans `/etc/sudoers` sur des machines normales.
* Restreindre la visibilité de ces comptes via NSS (Name Service Switch) si possible.
* Auditer régulièrement les comptes pour s’assurer qu’aucun recoupement n’apparaît.

---

Si tu veux, je peux te proposer **un script rapide pour vérifier automatiquement qu’aucun compte système n’existe dans l’annuaire** afin de faciliter le contrôle de conformité.

Veux‑tu que je fasse ça ?
