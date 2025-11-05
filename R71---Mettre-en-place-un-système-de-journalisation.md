# Mettre en place un système de journalisation

Indice: R71
Niveau de durcissement: Renforcé
Person: Rémi Orhon

Il est conseillé d’appliquer les recommandations de la note technique « Recommandations de sécurité pour l’architecture d’un système de journalisation ».

# Mise en place
```
sudo apt update
sudo apt install rsyslog
sudo systemctl enable --now rsyslog
```
Test : 
```
logger "Test journalisation ANSSI"
tail -f /var/log/syslog
```

Journalisation centralisée : 
```sudo useradd --system --no-create-home --shell /usr/sbin/nologin syslog
sudo groupadd syslog_grp

mkdir -p /var/log/remote
chown syslog:syslog_grp /var/log/remote
chmod 750 /var/log/remote
```

Protection et rotation des logs : 
```
chmod 640 /var/log/*.log
chown syslog:syslog_grp /var/log/*.log
```
Modifier /etc/logrotate.d/rsyslog : 
```
/var/log/syslog
{
    rotate 7
    daily
    compress
    missingok
    notifempty
    create 0640 syslog adm
    postrotate
        /usr/lib/rsyslog/rsyslog-rotate
    endscript
}
```
Source : https://blog.stephane-robert.info/docs/observer/logs/rsyslog/