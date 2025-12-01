# Configurer les privilèges des services

Indice: R64
Niveau de durcissement: Renforcé
Person: Hugo CHAV

# Description

Les services système (daemons) s’exécutent souvent avec des privilèges élevés, parfois en tant que root par défaut. Cette pratique est risquée, car toute vulnérabilité dans le service peut être exploitée pour obtenir un accès privilégié au système. La recommandation R64 consiste à réduire les privilèges des services au strict nécessaire, en appliquant le principe du moindre privilège.

# Mise en place

Créer un utilisateur dédié pour le service
```bash
sudo adduser --system --no-create-home --group test
```

Configurer le service pour utiliser cet utilisateur

Avec systemd, éditez le fichier d’unité (.service) :
```bash
sudo nano service_test.service

[Service]
User=<service_user>
Group=<service_user>
NoNewPrivileges=true
CapabilityBoundingSet=CAP_NET_BIND_SERVICE CAP_CHOWN
PrivateTmp=true
ProtectSystem=full
ProtectHome=yes
```
Vérifier les droits et le confinement 
```bash
systemctl daemon-reload 
systemctl restart <service> 
ps -u <service_user>
```