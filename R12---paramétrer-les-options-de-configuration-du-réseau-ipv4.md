# R12 - Paramétrer les options de configuration du réseau IPv4

Indice: R12
Niveau de durcissement: Intermédiaire
Person: Matthys Ménez

# Description

La liste ci-dessous présente les options de configuration du réseau IPv4 pour un hôte
« serveur » typique qui n’effectue pas de routage et ayant une configuration IPv4 minimaliste (adressage statique).

# Contrôle Lynis associé

[**KRNL-6000: Kernel sysctl values](https://cisofy.com/lynis/controls/KRNL-6000/) :** Grâce aux valeurs sysctl, nous pouvons ajuster les paramètres liés au noyau. Beaucoup d'entre eux concernent le renforcement de la pile réseau, la façon dont le noyau gère les processus ou les fichiers. Ce contrôle est un test générique comportant plusieurs variables sysctl (configurées par le profil d'analyse).

# Mise en place

Pour mettre en place cette règle, il faut créer un fichier de configuration contenant les différentes règles proposées par l’ANSSI avec la commande suivante et le contenu ci-dessous : 

```bash
touch [nom_de_fichier]
```

```
# Atténuation de l'effet de dispersion du JIT noyau au coût d'un compromis sur
# les performances associées.
net.core.bpf_jit_harden=2
# Pas de routage entre les interfaces. Cette option est spéciale et peut
# entrainer des modifications d'autres options. En plaçant cette option au plus
# tôt, on s'assure que la configuration des options suivantes ne change pas.
net.ipv4.ip_forward=0
# Considère comme invalides les paquets reçus de l'extérieur ayant comme source
# le réseau 127/8.
net.ipv4.conf.all.accept_local=0
# Refuse la réception de paquet ICMP redirect. Le paramétrage suggéré de cette
# option est à considérer fortement dans le cas de routeurs qui ne doivent pas
# dépendre d'un élément extérieur pour déterminer le calcul d'une route. Même
# pour le cas de machines non-routeurs , ce paramétrage prémunit contre les
# détournements de trafic avec des paquets de type ICMP redirect.
net.ipv4.conf.all.accept_redirects=0
net.ipv4.conf.default.accept_redirects=0
net.ipv4.conf.all.secure_redirects=0
net.ipv4.conf.default.secure_redirects=0
net.ipv4.conf.all.shared_media=0
net.ipv4.conf.default.shared_media=0
# Refuse les informations d'en-têtes de source routing fournies par le paquet
# pour déterminer sa route.
net.ipv4.conf.all.accept_source_route=0
net.ipv4.conf.default.accept_source_route=0
# Empêche le noyau Linux de gérer la table ARP globalement. Par défaut , il peut
# répondre à une requête ARP d'une interface X avec les informations d'une
# interface Y. Ce comportement est problématique pour les routeurs et les
# équipements d'un système en haute disponibilité (VRRP...).
net.ipv4.conf.all.arp_filter=1
# Ne répond aux sollicitations ARP que si l'adresse source et destination sont sur
# le même réseau et sur l'interface sur laquelle le paquet a été reçu. Il est à
# noter que la configuration de cette option est à étudier selon le cas d'usage.
net.ipv4.conf.all.arp_ignore=2
# Refuse le routage de paquet dont l'adresse source ou destination est celle de la
# boucle locale. Cela interdit l'émission de paquet ayant comme source 127/8.
net.ipv4.conf.all.route_localnet=0
# Ignore les sollicitations de type gratuitous ARP. Cette configuration est
# efficace contre les attaques de type ARP poisoning mais ne s'applique qu'en
# association avec un ou plusieurs proxy ARP maîtrisés. Elle peut également être
# problématique sur un réseau avec des équipements en haute disponibilité (VRRP...)
net.ipv4.conf.all.drop_gratuitous_arp=1
# Vérifie que l'adresse source des paquets reçus sur une interface donnée aurait
# bien été contactée via cette même interface. À défaut , le paquet est ignoré.
# Selon l'usage , la valeur 1 peut permettre d'accroître la vérification à
# l'ensemble des interfaces , lorsque l'équipement est un routeur dont le calcul de
# routes est dynamique. Le lecteur intéressé est renvoyé à la RFC3704 pour tout
# complément concernant cette fonctionnalité.
net.ipv4.conf.default.rp_filter=1
net.ipv4.conf.all.rp_filter=1
# Cette option ne doit être mise à 1 que dans le cas d'un routeur , car pour ces
# équipements l'envoi de ICMP redirect est un comportement normal. Un équipement
# terminal n'a pas de raison de recevoir un flux dont il n'est pas destinataire et
# donc d'émettre un paquet ICMP redirect.
net.ipv4.conf.default.send_redirects=0
net.ipv4.conf.all.send_redirects=0
# Ignorer les réponses non conformes à la RFC 1122
net.ipv4.icmp_ignore_bogus_error_responses=1
# Augmenter la plage pour les ports éphémères
net.ipv4.ip_local_port_range=32768 65535
# RFC 1337
net.ipv4.tcp_rfc1337=1
# Utilise les SYN cookies. Cette option permet la prévention d'attaque de
# type SYN flood.
net.ipv4.tcp_syncookies=1
```

Puis effectuer un cat du fichier dans le fichier de configuration “/etc/sysctl.conf” :

![image.png](image%203.png)

Et appliquer les règles avec la commande suivante :

```bash
sudo sysctl -p
```

![image.png](image%204.png)

# Augmentation du score Lynis

Sur la VM Debian sous WSL2, j’ai constaté une augmentation du score Lynis, passant de 65/100 à 67/100, la recommendation Lynis associée étant la KRNL-6000 (durcissement de sysctl.conf, principalement du réseau), cette augmentation du score est donc justifiée. Cependant, la recommendation KRNL-6000 est toujours présente dans la liste, ce qui signifie qu’il reste d’autres valeurs à appliquer pour que celle-ci soit considérée comme effectuée par Lynis (exemple : la R13 concernant l’ipV6).
