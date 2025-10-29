# Durcir et surveiller les services exposés

Indice: R79
Niveau de durcissement: Intermédiaire
Person: Matthys Ménez

Les services exposés à des flux non maîtrisés doivent être durcis et particulièrement surveillés.

# SSH

Modifier “/etc/ssh/sshd_config” :

```bash
PermitRootLogin no
PasswordAuthentication no
PermitEmptyPasswords no
X11Forwarding no
AllowTcpForwarding no
AllowAgentForwarding no
ClientAliveInterval 300
ClientAliveCountMax 2
DisableForwarding yes
GSSAPIAuthentication no
LoginTraceTime 60
MaxAuthTries 3
MaxSessions 3
MaxStartup 10:30:60
Ciphers -3des-cbc,aes128-cbc,aes192-cbc,aes256-cbc
MACs -hmac-md5,hmac-md5-96,hmac-ripemd160,hmac-sha1-96,umac-64@openssh.com,hmac-md5-etm@openssh.com,hmac-md5-96-etm@openssh.com,hmac-ripemd160-etm@openssh.com,hmac-sha1-96-etm@openssh.com,umac-64-etm@openssh.com,umac-128-etm@openssh.com,hmac-sha1-etm@openssh.com,hmac-sha2-256-etm@openssh.com,hmac-sha2-512-etm@openssh.com
```
PS : cette configuration est basé sur les recommandations CIS Benchmark (titre 5.1).

Par défaut, BIND peut servir de résolveur ouvert → gros risque d’attaque DDoS par amplification.

Sur sa machine on créer une clée SSH dans le répo de base (/.ssh/id_ed25519):

```bash
 ssh-keygen -t ed25519 -C "email@etud.univ-ubs.fr"
```

On affiche la clé pour en copier le contenu :

```bash
cat ~/.ssh/id_ed25519.pub
```

Sur la VM debian, on effectue ces commandes :

```bash
mkdir -p /home/debian/.ssh
chmod 700 /home/debian/.ssh/
echo "<CONTENU DE LA CLE>" >> /home/debian/.ssh/authorized_keys
chmod 600 /home/debian/.ssh/authorized_keys
chmod 700 /home/debian/.ssh
chown -R debian:debian /home/debian/.ssh
ls -ld /home/debian/.ssh/
drwx------ 2 debian debian 4096 24 sept. 18:22 /home/debian/.ssh/
ls -la /home/debian/.ssh/
total 12
drwx------ 2 debian debian 4096 24 sept. 18:22 .
drwx------ 3 debian debian 4096 24 sept. 18:21 ..
-rw------- 1 debian debian  113 24 sept. 18:22 authorized_keys

systemctl reload ssh
```