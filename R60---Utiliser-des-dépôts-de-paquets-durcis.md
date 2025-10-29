# Utiliser des dépôts de paquets durcis

Indice: R60
Niveau de durcissement: Intermédiaire
Person: Hugo CHAV

Lorsque la distribution fournit plusieurs types de dépôts, la préférence doit aller à
ceux contenant des paquets faisant l’objet de mesures de durcissement supplémentaires.
Entre deux paquets fournissant le même service, ceux faisant l’objet de mesures
de durcissement (à la compilation, à l’installation ou dans la configuration par
défaut) doivent être privilégiés.

# Mise en place

Pour cela, il suffit de ne garder que les dépôts "sûr" de Débian.
```bash
sudo nano /etc/apt/source.list
```

<img width="795" height="262" alt="image" src="https://github.com/user-attachments/assets/e97f611b-7800-4cf7-ac35-89a178c9651d" />
