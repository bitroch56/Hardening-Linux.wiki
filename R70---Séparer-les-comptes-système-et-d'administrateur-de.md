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

## Description
Dans un système sécurisé, il est essentiel de distinguer clairement les différents types de comptes et leurs usages. Les comptes systèmes (comme www-data, sshd ou mysql) sont exclusivement destinés à l’exécution de services et de processus systèmes. Ils ne doivent en aucun cas être utilisés pour administrer un annuaire ou permettre une connexion interactive sur des systèmes sensibles. À l’inverse, les comptes d’administration d’annuaire (tels que ldapadmin ou adadmin) sont uniquement destinés à la gestion de l’annuaire LDAP / Active Directory et ne doivent pas exécuter des services ou des tâches locales sur des serveurs standards.

Pour garantir une séparation stricte des privilèges, il est impératif d’éviter tout recoupement entre ces deux catégories : un compte système ne doit pas exister dans l’annuaire avec des droits d’administration, et un compte administrateur d’annuaire ne doit jamais être utilisé comme un simple compte d’accès sur un serveur. Cette séparation fonctionnelle permet de réduire considérablement les risques de compromission et d’escalade de privilèges en cas d’incident de sécurité. 


## Mise en place 

1. **Lister tous les comptes système locaux**

```bash
awk -F: '($3 < 1000){print $1}' /etc/passwd
```

* Les UID inférieurs à 1000 sont réservés aux comptes système.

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

## Source 
