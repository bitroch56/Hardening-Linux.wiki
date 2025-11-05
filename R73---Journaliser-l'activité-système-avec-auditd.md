# Journaliser l'activité système avec auditd

Indice: R73
Niveau de durcissement: Renforcé
Person: Rémi Orhon

La journalisation de l’activité du système doit être faite au travers du service `auditd`.

# Mise en place
Installer auditd : 
```
sudo apt update
sudo apt install auditd audispd-plugins
sudo systemctl enable --now auditd
```

Modifier /etc/audit/audit.rules
```
# Modules du noyau
-w /sbin/insmod -p x
-w /sbin/modprobe -p x
-w /sbin/rmmod -p x
-w /bin/kmod -p x

# Surveillance du répertoire /etc
-w /etc/ -p wa

# Montage/démontage
-a exit,always -S mount -S umount2

# Appels systèmes sensibles
-a exit,always -S ioperm -S modify_ldt
-a exit,always -S get_kernel_syms -S ptrace
-a exit,always -S prctl

# Création, suppression, renommage de fichiers
-a exit,always -F arch=b64 -S unlink -S rmdir -S rename
-a exit,always -F arch=b64 -S creat -S open -S openat -F exit=-EACCES
-a exit,always -F arch=b64 -S truncate -S ftruncate -F exit=-EACCES

# Chargement et déchargement de modules noyau
-a exit,always -F arch=b64 -S init_module -S delete_module
-a exit,always -F arch=b64 -S finit_module

# Verrouillage de la configuration d’audit
-e 2
```

Charger les règles
```
sudo augenrules --load
sudo systemctl restart auditd
```

Visualiser les event : `ausearch -i`
Rapports synthétiques : 
```
aureport -f      # événements fichiers
aureport -au     # échecs d’authentification
aureport -k      # événements par clé
```
