# Paramétrer les options de compilation pour divers
comportements du noyau

Indice: R23
Niveau de durcissement: Élevé
Person: Nath'

# Objectif

La liste ci-dessous présente les options de compilation du noyau recommandées pour configurer divers comportements du noyau.
```
# Interdit l'exécution d'une nouvelle image noyau à chaud.
#CONFIG_KEXEC is not set
# Interdit le passage en mode hibernation , qui permet de substituer l'image
# noyau à son insu.
#CONFIG_HIBERNATION is not set
# Désactive le support de format binaire arbitraire.
#CONFIG_BINFMT_MISC is not set
# Impose l'utilisation des ptys modernes (devpts) dont on peut contrôler le
# nombre et l'usage.
#CONFIG_LEGACY_PTYS is not set
# Si le support des modules n'est pas absolument nécessaire celui -ci doit être
# désactivé.
#CONFIG_MODULES is not set
```

# Procédure

Il est alors possible de vérifier les valeurs attribuées en affichant le fichier de boot : 

```bash
grep CONFIG_KEXEC /boot/config-$(uname -r)
grep CONFIG_HIBERNATION /boot/config-$(uname -r)
grep CONFIG_BINFMT_MISC /boot/config-$(uname -r)
grep CONFIG_LEGACY_PTYS /boot/config-$(uname -r)
grep CONFIG_MODULES /boot/config-$(uname -r)
```

Si ces valeurs sont configurées, vous pouvez créer un noyau en vous aidant de la documentation [HELP01](https://github.com/bitroch56/Hardening-Linux/wiki/HELP01-%E2%80%90-Reconstruire-un-noyau). Ainsi vous pourrez désactiver les options.

# Sources
- [Recommandations de sécurité relatives à un système GNU/Linux](https://cyber.gouv.fr/publications/recommandations-de-securite-relatives-un-systeme-gnulinux)