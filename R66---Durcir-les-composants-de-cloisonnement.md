# Durcir les composants de cloisonnement

Indice: R66
Niveau de durcissement: Élevé
Person: Hugo CHAV

# Description

Les composants de cloisonnement (sandboxing, conteneurs, isolation de processus, namespaces Linux, cgroups, SELinux, AppArmor) sont utilisés pour séparer les applications et les services, afin que les actions d’un processus compromis n’affectent pas le reste du système.
# Mise en place

1. Cloisonnement via SELinux / AppArmor

Associer chaque service ou application à un domaine confiné.
Vérifier que les profils SELinux ou AppArmor ne donnent pas plus de droits que nécessaire.

```bash
sudo aa-status
```

Si ce n'est pas le cas Il faudra appliquer le confinement du service en question.

Exemple avec le service SSH (/usr/sbin/sshd)
```bash
sudo aa-enforce /etc/apparmor.d/usr.sbin.sshd
```


2. Cloiseonnment complet via conteneurs (Docker):
```bash
docker run --rm -it \
  --cap-drop=ALL \
  --cap-add=NET_BIND_SERVICE \
  --read-only \
  --privileged=false \
  --network isolated_net \
  -v /opt/app/data:/app/data:rw \
  -v /opt/app/config:/app/config:ro \
  myapp:latest sh
```