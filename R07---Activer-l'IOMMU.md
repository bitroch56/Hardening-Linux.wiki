# Activer l'IOMMU

Indice: R07
Niveau de durcissement: Renforcé
Person: Hugo CHAV

# Description

Il est recommandé d’activer l’IOMMU (Input/Output Memory Management Unit) en ajoutant la directive iommu=force à la liste
des paramètres du noyau lors du démarrage en plus de celles déjà présentes dans les
fichiers de configuration du chargeur de démarrage.

# Mise en place

## Vérification du matériel : 

```bash
dmesg | grep -e DMAR -e IOMMU
```

## Le reste va dépendre du résultatl :

Pour un résultat : 

Si comme résultat vous avez : 
```txt
DMAR: IOMMU enabled (Intel)
``` 

Alors il faudra appliquer la commande suivante : 
```bash
sudo nano /etc/default/grub
GRUB_CMDLINE_LINUX_DEFAULT="quiet splash intel_iommu=on iommu=force"
```

Si vous avez le résultat suivant : 
```txt
AMD-Vi: IOMMU enabled (AMD)
``` 

Alors il faudra appliquer la commande suivante : 
```bash
sudo nano /etc/default/grub
GRUB_CMDLINE_LINUX_DEFAULT="quiet splash amd_iommu=on iommu=force"
```

##
Pour sauvegarder et appliquer les changements, il faut juste mettre à jour le grub
##

```bash
sudo update-grub
```

