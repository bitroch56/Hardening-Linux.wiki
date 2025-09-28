# R72 - Mettre en place des journaux d'activité de service dédiés

Indice: R72
Niveau de durcissement: Renforcé
Person: Hugo CHAV

Chaque service doit posséder un journal d’événements dédié sur le système. Ce journal ne doit être accessible que par le serveur `syslog`, et ne doit pas être lisible, modifiable ou supprimable par le service directement.
