# Mettre en place des journaux d'activité de service dédiés

Indice: R72
Niveau de durcissement: Renforcé
Person: Hugo CHAV

Chaque service doit posséder un journal d’événements dédié sur le système. Ce journal ne doit être accessible que par le serveur `syslog`, et ne doit pas être lisible, modifiable ou supprimable par le service directement.


# Objectifs

Journal dédié par service : chaque service écrit ses événements dans un fichier séparé.

Protection des logs : seuls le serveur syslog et les administrateurs doivent pouvoir lire ou modifier ces journaux.

Traçabilité complète : en cas d’incident, il est possible de savoir exactement quelles actions un service a effectuées.

Audit avancé : auditd peut compléter les logs syslog pour surveiller accès, modifications ou appels systèmes sensibles.

Exemple de mise en place pour un service (ex : nginx)
a) Créer le répertoire de logs dédié : 
```bash
sudo mkdir -p /var/log/nginx
sudo chown syslog:adm /var/log/nginx
sudo chmod 750 /var/log/nginx
```

L’utilisateur syslog peut écrire dans le répertoire.

L’utilisateur www-data (nginx) n’a pas d’accès direct.

b) Configurer rsyslog pour écrire les logs du service

Créer le fichier /etc/rsyslog.d/nginx.conf :

# Récupérer tous les messages avec tag nginx
```bash
if $programname == 'nginx' then /var/log/nginx/nginx.log
& stop
```

stop empêche le message de se propager vers d’autres fichiers généraux.

Redémarrer rsyslog :
```bash
sudo systemctl restart rsyslog
```

c) Faire écrire le service via syslog

Dans la configuration du service (nginx.conf), activer syslog comme destination des logs.

Ou, pour scripts et commandes shell :
```bash
logger -t nginx "Service démarré"
```

-t nginx : tag du programme, correspond à la règle rsyslog.
d) Protection des fichiers
```bash
ls -ld /var/log/nginx
# drwxr-x--- 2 syslog adm 4096 Nov 5 09:00 /var/log/nginx
```

syslog peut écrire

adm peut lire si nécessaire

www-data n’a aucun droit

3️⃣ Complément : auditd pour actions critiques

Installation :
```bash
sudo apt install auditd audispd-plugins
sudo systemctl enable --now auditd
```

Exemple de règle pour surveiller /etc/nginx :
```bash
-w /etc/nginx -p wa -k nginx_config
```

Enregistre les modifications (w) et accès (a) sur les fichiers de configuration.

Les événements peuvent être envoyés vers syslog via audispd.

Recherche dans les logs :
```bash
ausearch -k nginx_config
```