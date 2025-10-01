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


