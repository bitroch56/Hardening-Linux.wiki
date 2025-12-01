# Paramétrer les options de configuration du réseau IPv4

| Indice | Niveau de durcissement | Contrôle Lynis | Principe de sécurité |
|--------|------------------------|----------------|----------------------|
| R12    | Intermédiaire          | KRNL-6000 - Kernel sysctl values | Intégrité |

# Objectif
Cette recommandation vise à durcir la configuration de la pile réseau IPv4 pour un hôte de type « serveur » qui n’effectue pas de routage et dispose d'une configuration minimaliste (adressage statique).

L'ajustement des valeurs `sysctl` permet de renforcer la sécurité du noyau en limitant certains comportements par défaut (comme le routage source ou les redirections ICMP) qui pourraient être exploités pour des attaques de type *Man-in-the-Middle* (MitM), *IP Spoofing* ou déni de service (DoS).

# Mise en place
Il est recommandé de créer un fichier de configuration dédié dans `/etc/sysctl.d/` afin de persister ces règles proprement.

```bash
sudo nano /etc/sysctl.d/99-anssi-ipv4.conf
```

Insérer la configuration suivante :

```TOML
# Atténuation de l'effet de dispersion du JIT noyau au coût d'un compromis sur
# les performances associées.
net.core.bpf_jit_harden=2
# Pas de routage entre les interfaces.
net.ipv4.ip_forward=0
# Considère comme invalides les paquets reçus de l'extérieur ayant comme source
# le réseau 127/8.
net.ipv4.conf.all.accept_local=0
# Refuse la réception de paquet ICMP redirect (protection contre le détournement de trafic).
net.ipv4.conf.all.accept_redirects=0
net.ipv4.conf.default.accept_redirects=0
net.ipv4.conf.all.secure_redirects=0
net.ipv4.conf.default.secure_redirects=0
# Refus du partage de média.
net.ipv4.conf.all.shared_media=0
net.ipv4.conf.default.shared_media=0
# Refuse les informations d'en-têtes de source routing.
net.ipv4.conf.all.accept_source_route=0
net.ipv4.conf.default.accept_source_route=0
# Empêche le noyau Linux de gérer la table ARP globalement (évite les réponses inter-interfaces).
net.ipv4.conf.all.arp_filter=1
# Ne répond aux sollicitations ARP que si l'adresse source et destination sont sur
# le même réseau et sur l'interface de réception.
net.ipv4.conf.all.arp_ignore=2
# Refuse le routage de paquet dont l'adresse source ou destination est celle de la boucle locale.
net.ipv4.conf.all.route_localnet=0
# Ignore les sollicitations de type gratuitous ARP (protection ARP poisoning).
net.ipv4.conf.all.drop_gratuitous_arp=1
# Vérifie que l'adresse source des paquets reçus aurait bien été contactée via cette même interface (Reverse Path Filtering).
net.ipv4.conf.default.rp_filter=1
net.ipv4.conf.all.rp_filter=1
# Cette option ne doit être mise à 1 que dans le cas d'un routeur.
net.ipv4.conf.default.send_redirects=0
net.ipv4.conf.all.send_redirects=0
# Ignorer les réponses non conformes à la RFC 1122.
net.ipv4.icmp_ignore_bogus_error_responses=1
# Augmenter la plage pour les ports éphémères.
net.ipv4.ip_local_port_range=32768 65535
# Protection contre le TIME-WAIT Assassination (RFC 1337).
net.ipv4.tcp_rfc1337=1
# Utilise les SYN cookies (prévention d'attaque SYN flood).
net.ipv4.tcp_syncookies=1
```

Appliquer les modifications immédiatement :

```bash
sudo sysctl --system
```

# Augmentation du score Lynis
Le score Lynis augmente (constaté de +2 points, passage de 65 à 67) car cette recommandation impacte le contrôle KRNL-6000. Ce contrôle reste visible dans les suggestions tant que l'ensemble des tests sysctl (incluant par exemple l'IPv6) n'est pas entièrement validé.