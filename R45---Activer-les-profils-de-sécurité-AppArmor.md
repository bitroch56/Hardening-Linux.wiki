# Activer les profils de sécurité AppArmor

Indice: R45
Niveau de durcissement: Renforcé
Person: Rémi Orhon

Tout profil de sécurité AppArmor présent sur le système doit être activé en mode
enforce par défaut quand la distribution en offre le support et qu’elle n’exploite pas
de module de sécurité autre que AppArmor.


`sudo apt install apparmor apparmor-utils apparmor-profiles apparmor-profiles-extra`
Mettre tout les profils en mode enforce : `sudo aa-enforce /etc/apparmor.d/*`

Soource : https://blog.stephane-robert.info/docs/securiser/durcissement/apparmor/