# Expirer les sessions utilisateur locales

| Indice | Niveau de durcissement | Contrôle Lynis | Principe de sécurité |
|--------|------------------------|----------------|----------------------|
| R32    | Intermédiaire          | AUTH-9229 (Check shell timeout) | Contrôle d'accès / Confidentialité |

# Objectif
Les sessions utilisateur (console TTY, session SSH ou graphique) doivent être verrouillées ou fermées automatiquement après un délai d'inactivité défini.
Cela limite les risques d'accès non autorisé si un administrateur quitte son poste en laissant une session ouverte (attaque de type "Evil Maid" ou accès physique opportuniste).

# Mise en place
Puisque les machines virtuelles ne disposent pas d'interface graphique (GUI), la configuration se concentre sur les sessions Shell (TTY/SSH).

Il est recommandé d'utiliser le dossier `/etc/profile.d/` pour appliquer cette règle à l'ensemble des utilisateurs du système utilisant un shell compatible (bash, sh).

![image.png](image%209.png)

![image.png](image%2010.png)

![image.png](image%2011.png)

Puis faire : `source /etc/profile.d/timeout.sh`