# Séparer les répertoires temporaires des utilisateurs

Indice: R55
Niveau de durcissement: Intermédiaire
Person: Rémi Orhon

Chaque utilisateur ou application doit posséder son propre répertoire temporaire et
en disposer exclusivement.

# ChatGPT
<html><body>
<!--StartFragment--><html><head></head><body><p>Excellente étape 👍 — tu arrives ici à une <strong>recommandation de confinement utilisateur (R36)</strong> typique du <strong>guide de durcissement ANSSI</strong> : isoler les répertoires temporaires pour éviter qu’un utilisateur ne voie ou n’interfère avec les fichiers temporaires d’un autre.</p>
<hr>
<h2>🎯 Objectif</h2>
<p>Chaque utilisateur doit avoir son propre <code>/tmp</code> et <code>/var/tmp</code> privé et inaccessible aux autres utilisateurs.</p>
<p>Ceci empêche :</p>
<ul>
<li>
<p>l’espionnage ou la corruption de fichiers temporaires ;</p>
</li>
<li>
<p>certaines escalades de privilèges par symlink ou hardlink ;</p>
</li>
<li>
<p>l’exploitation de processus malveillants tournant sur le même hôte.</p>
</li>
</ul>
<hr>
<h2>🧩 Méthode recommandée : via PAM (<code>pam_namespace</code>)</h2>
<p>Le module <strong><code>pam_namespace.so</code></strong> crée un <strong>espace de noms de montage isolé</strong> pour chaque utilisateur à la connexion.<br>
Chaque utilisateur voit alors son propre <code>/tmp</code> (et éventuellement <code>/var/tmp</code>) monté dynamiquement.</p>
<hr>
<h3>✅ Étape 1 — Vérifier que le module PAM est installé</h3>
<p>Sur Debian :</p>
<pre><code class="language-bash">apt install libpam-modules
</code></pre>
<p>Le module <code>pam_namespace.so</code> fait partie de ce paquet.</p>
<hr>
<h3>✅ Étape 2 — Créer le fichier de configuration <code>/etc/security/namespace.conf</code></h3>
<p>Ce fichier définit quels répertoires sont isolés et comment :</p>
<pre><code class="language-bash">/tmp     /tmp-inst/           level root,adm
/var/tmp /var/tmp-inst/       level root,adm
</code></pre>
<p>🟢 Explications :</p>
<ul>
<li>
<p><code>/tmp</code> → modèle <code>/tmp-inst/</code> : ce répertoire servira de modèle à cloner par utilisateur.</p>
</li>
<li>
<p><code>level</code> indique quels groupes ne sont <strong>pas isolés</strong> (ex. <code>root</code> et <code>adm</code> peuvent voir tout).</p>
</li>
<li>
<p>Chaque utilisateur aura <code>/tmp/user-$UID</code> automatiquement créé.</p>
</li>
</ul>
<p>Crée ces répertoires modèles :</p>
<pre><code class="language-bash">mkdir /tmp-inst /var/tmp-inst
chmod 1777 /tmp-inst /var/tmp-inst
</code></pre>
<hr>
<h3>✅ Étape 3 — Modifier PAM pour activer <code>pam_namespace</code></h3>
<p>Ajoute la ligne suivante <strong>dans les fichiers PAM de session</strong>, par exemple :</p>
<ul>
<li>
<p><code>/etc/pam.d/login</code></p>
</li>
<li>
<p><code>/etc/pam.d/sshd</code></p>
</li>
<li>
<p><code>/etc/pam.d/su</code></p>
</li>
</ul>
<p>👉 <strong>Juste avant</strong> la ligne <code>session optional pam_systemd.so</code> ou à la fin du bloc <code>session</code> :</p>
<pre><code class="language-bash">session required pam_namespace.so
</code></pre>
<hr>
<h3>✅ Étape 4 — Tester</h3>
<ol>
<li>
<p>Ouvre deux sessions SSH ou consoles avec deux utilisateurs différents.</p>
</li>
<li>
<p>Dans chaque, exécute :</p>
<pre><code class="language-bash">touch /tmp/testfile
ls /tmp
</code></pre>
<p>🔒 Chaque utilisateur doit voir <strong>uniquement son propre fichier</strong>.</p>
</li>
<li>
<p>Vérifie les montages :</p>
<pre><code class="language-bash">mount | grep tmp
</code></pre>
<p>Tu verras des montages du type :</p>
<pre><code>tmpfs on /tmp type tmpfs (rw,nosuid,nodev,noexec,relatime)
tmpfs on /tmp/user-1000 type tmpfs (rw,nosuid,nodev,noexec,relatime)
</code></pre>
</li>
</ol>
<hr>
<h3>🧱 Étape 5 — Sécuriser les permissions</h3>
<p>Assure-toi que les répertoires initiaux soient sécurisés :</p>
<pre><code class="language-bash">chmod 1777 /tmp /var/tmp
</code></pre>
<hr>
<h3>🔐 Résultat</h3>

Élément | Effet
-- | --
pam_namespace.so activé | Espace de noms de montage isolé par utilisateur
/tmp / /var/tmp privés | Un utilisateur ne voit plus les fichiers d’un autre
Compatibilité | Transparent pour la plupart des applications
Sécurité | Conforme aux recommandations ANSSI R36


<hr>
<p>Souhaites-tu que je te montre <strong>une version prête à copier/coller</strong> de la configuration PAM (<code>/etc/security/namespace.conf</code> et <code>/etc/pam.d/common-session</code>) adaptée <strong>à ton système Debian 13</strong> ?<br>
Cela t’éviterait d’avoir à l’ajuster manuellement.</p></body></html><!--EndFragment-->
</body>
</html>