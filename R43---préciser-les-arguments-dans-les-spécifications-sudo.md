# R43 - Préciser les arguments dans les spécifications sudo

Indice: R43
Niveau de durcissement: Intermédiaire
Person: Hugo CHAV

Toutes les commandes du fichier de configuration sudoers doivent préciser strictement
les arguments autorisés à être utilisés pour un utilisateur donné.
L’usage de * (wildcard) dans les règles doit être autant que possible évité. L’absence
d’arguments auprès d’une commande doit être spécifiée par la présence d’une chaîne
vide ("").
