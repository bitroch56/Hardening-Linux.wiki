# Réduire la surface d'attaque des services réseau

Indice: R80
Niveau de durcissement: Minimal
Person: Nath'

# Objectif

Tous les services réseau doivent être en écoute sur les interfaces réseau adéquates.
>Information: La commande suivante permet de lister l’ensemble des services en écoute sur le réseau :
```# sockstat```

# Procédure

Dans un premier temps, il faut regarder quels sont les services qui écoutent sur le réseau.

```bash
ss -tulpen
```

- `t` = TCP
- `u` = UDP
- `l` = listening (en écoute)
- `p` = processus associé
- `n` = adresses/ports numériques
- `e` = infos supplémentaires

Voici alors notre sortie :

```bash
Netid     State      Recv-Q     Send-Q                               Local Address:Port            Peer Address:Port     Process
udp       UNCONN     0          0                                          0.0.0.0:52995                0.0.0.0:*         users:(("systemd-timesyn",pid=458,fd=17))      uid:991 ino:50263 sk:1001 cgroup:/system.slice/systemd-timesyncd.service <->
udp       UNCONN     0          0                                        10.0.2.15:68                   0.0.0.0:*         users:(("dhcpcd",pid=1156,fd=3))               ino:5998 sk:1 cgroup:/system.slice/ifup@enp0s3.service <->
udp       UNCONN     0          0                       [fd00::a00:27ff:fe5e:4814]:546                     [::]:*         users:(("dhcpcd",pid=1174,fd=3))               ino:6521 sk:2 cgroup:/system.slice/ifup@enp0s3.service v6only:1 <->
udp       UNCONN     0          0                      [fd00::f93f:516d:4457:91d2]:546                     [::]:*         users:(("dhcpcd",pid=1106,fd=3))               ino:5986 sk:3 cgroup:/system.slice/ifup@enp0s3.service v6only:1 <->
udp       UNCONN     0          0               [fe80::2cc5:4b9a:b2f2:3259]%enp0s3:546                     [::]:*         users:(("dhcpcd",pid=1088,fd=3))               ino:8582 sk:4 cgroup:/system.slice/ifup@enp0s3.service v6only:1 <->
tcp       LISTEN     0          128                                        0.0.0.0:22                   0.0.0.0:*         users:(("sshd",pid=819,fd=6))                  ino:8515 sk:5 cgroup:/system.slice/ssh.service <->
tcp       LISTEN     0          128                                           [::]:22                      [::]:*         users:(("sshd",pid=819,fd=7))                  ino:8517 sk:6 cgroup:/system.slice/ssh.service v6only:1 <->
```

On remarque une écoute sur le port SSH mais sur toutes les adresses (0.0.0.0). Il est nécessaire de limiter cette accès seulement à l’adresse souhaité. Pour cela, il faut modifier `/etc/ssh/sshd_config` avec l’adresse de notre VM :

```bash
nano /etc/ssh/sshd_config
...
# Limiter à IPv4 uniquement
AddressFamily inet
# Limiter à une IP précise (IP NAT de la VM)
ListenAddress 10.0.2.15
...
```

Ensuite on peut redémarrer le service :

```bash
systemctl restart ssh
```

Puis on regarde les IPs et ports d’écoute :

```bash
Netid   State    Recv-Q   Send-Q                          Local Address:Port     Peer Address:Port   Process
udp     UNCONN   0        0                                   10.0.2.15:68            0.0.0.0:*       users:(("dhcpcd",pid=1156,fd=3))    ino:5998 sk:1 cgroup:/system.slice/ifup@enp0s3.service <->
udp     UNCONN   0        0                  [fd00::a00:27ff:fe5e:4814]:546              [::]:*       users:(("dhcpcd",pid=1174,fd=3))    ino:6521 sk:2 cgroup:/system.slice/ifup@enp0s3.service v6only:1 <->
udp     UNCONN   0        0                 [fd00::f93f:516d:4457:91d2]:546              [::]:*       users:(("dhcpcd",pid=1106,fd=3))    ino:5986 sk:3 cgroup:/system.slice/ifup@enp0s3.service v6only:1 <->
udp     UNCONN   0        0          [fe80::2cc5:4b9a:b2f2:3259]%enp0s3:546              [::]:*       users:(("dhcpcd",pid=1088,fd=3))    ino:8582 sk:4 cgroup:/system.slice/ifup@enp0s3.service v6only:1 <->
tcp     LISTEN   0        128                                 10.0.2.15:22            0.0.0.0:*       users:(("sshd",pid=35310,fd=6))     ino:50392 sk:1004 cgroup:/system.slice/ssh.service <->
```

Nous écoutons bien sur 10.0.2.15 et sur le port 22. Notre surface d’écoute SSH est alors réduite.

Nous vous conseillons de faire de même avec vos autres services (apache, nginx, ftp, ...).

# Sources
- [CIS Benchmark - Hardening SSH](https://www.cisecurity.org/cis-benchmarks)
- [Apache - Bind IP and port](https://httpd.apache.org/docs/2.4/bind.html)