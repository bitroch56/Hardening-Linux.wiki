# Mettre en place des journaux d'activité de service dédiés

Indice: R72
Niveau de durcissement: Renforcé
Person: Hugo CHAV

Chaque service doit posséder un journal d’événements dédié sur le système. Ce journal ne doit être accessible que par le serveur `syslog`, et ne doit pas être lisible, modifiable ou supprimable par le service directement.

# ChatGPT
<html><body>
<!--StartFragment--><html><head></head><body><p>Parfait, tu abordes ici <strong>la création de journaux d’activité dédiés pour chaque service</strong>, une pratique recommandée par l’ANSSI pour assurer <strong>traçabilité et confinement</strong>. Sur Debian 13, cela peut se mettre en œuvre avec <strong>rsyslog</strong>, <code>logger</code> et éventuellement <code>auditd</code>. Voici comment procéder concrètement.</p>
<hr>
<h2>1️⃣ Objectifs</h2>
<ol>
<li>
<p><strong>Journal dédié par service</strong> : chaque service écrit ses événements dans un fichier séparé.</p>
</li>
<li>
<p><strong>Protection des logs</strong> : seuls le serveur syslog et les administrateurs doivent pouvoir lire ou modifier ces journaux.</p>
</li>
<li>
<p><strong>Traçabilité complète</strong> : en cas d’incident, il est possible de savoir exactement quelles actions un service a effectuées.</p>
</li>
<li>
<p><strong>Audit avancé</strong> : <code>auditd</code> peut compléter les logs syslog pour surveiller accès, modifications ou appels systèmes sensibles.</p>
</li>
</ol>
<hr>
<h2>2️⃣ Exemple de mise en place pour un service (ex: <code>nginx</code>)</h2>
<h3>a) Créer le répertoire de logs dédié</h3>
<pre><code class="language-bash">sudo mkdir -p /var/log/nginx
sudo chown syslog:adm /var/log/nginx
sudo chmod 750 /var/log/nginx
</code></pre>
<ul>
<li>
<p>L’utilisateur <code>syslog</code> peut écrire dans le répertoire.</p>
</li>
<li>
<p>L’utilisateur <code>www-data</code> (nginx) <strong>n’a pas d’accès direct</strong>.</p>
</li>
</ul>
<hr>
<h3>b) Configurer rsyslog pour écrire les logs du service</h3>
<p>Créer un fichier <code>/etc/rsyslog.d/nginx.conf</code> :</p>
<pre><code class="language-text"># Récupérer tous les messages avec tag nginx
if $programname == 'nginx' then /var/log/nginx/nginx.log
&amp; stop
</code></pre>
<ul>
<li>
<p><code>stop</code> empêche le message de se propager vers d’autres fichiers généraux.</p>
</li>
</ul>
<p>Redémarrer rsyslog :</p>
<pre><code class="language-bash">sudo systemctl restart rsyslog
</code></pre>
<hr>
<h3>c) Faire écrire le service via syslog</h3>
<ol>
<li>
<p>Dans la configuration du service (<code>nginx.conf</code> pour nginx), activer syslog comme destination des logs.</p>
</li>
<li>
<p>Ou, pour scripts et commandes shell :</p>
</li>
</ol>
<pre><code class="language-bash">logger -t nginx "Service démarré"
</code></pre>
<ul>
<li>
<p><code>-t nginx</code> : tag du programme, correspond à la règle rsyslog.</p>
</li>
</ul>
<hr>
<h3>d) Protection des fichiers</h3>
<p>Vérifier que seul syslog peut écrire et que le service ne peut pas modifier :</p>
<pre><code class="language-bash">ls -ld /var/log/nginx
# drwxr-x--- 2 syslog adm 4096 Nov 5 09:00 /var/log/nginx
</code></pre>
<ul>
<li>
<p><code>syslog</code> peut écrire, <code>adm</code> peut lire si nécessaire, <code>www-data</code> n’a aucun droit.</p>
</li>
</ul>
<hr>
<h2>3️⃣ Complément : auditd pour actions critiques</h2>
<ul>
<li>
<p>Installer <code>auditd</code> :</p>
</li>
</ul>
<pre><code class="language-bash">sudo apt install auditd audispd-plugins
sudo systemctl enable --now auditd
</code></pre>
<ul>
<li>
<p>Exemple de règle pour surveiller <code>/etc/nginx</code> :</p>
</li>
</ul>
<pre><code class="language-text">-w /etc/nginx -p wa -k nginx_config
</code></pre>
<ul>
<li>
<p>Cette règle enregistre les modifications (<code>w</code>) et accès (<code>a</code>) sur les fichiers de configuration.</p>
</li>
<li>
<p>Les événements peuvent être envoyés vers syslog via audispd et/ou déclencher des alertes.</p>
</li>
</ul>
<pre><code class="language-bash">ausearch -k nginx_config
</code></pre>
<hr>
<h2>4️⃣ Bonnes pratiques ANSSI</h2>

Principe | Application Debian 13
-- | --
Journaux dédiés | Créer /var/log/<service> pour chaque service
Sécurisation | Chown syslog:adm, chmod 750
Envoi syslog | Service utilise syslog() ou logger pour écrire dans le journal dédié
Audit avancé | auditd pour appels système, accès fichiers sensibles, modules insérés
Isolation | Le service ne doit pas pouvoir modifier ses propres logs


<hr>
<p>✅ Avec cette configuration :</p>
<ul>
<li>
<p>Chaque service possède son <strong>journal d’activité dédié</strong>.</p>
</li>
<li>
<p>Les fichiers sont <strong>protégés contre modification directe</strong> par le service.</p>
</li>
<li>
<p>Les événements critiques peuvent être surveillés via <code>auditd</code>.</p>
</li>
</ul>
<hr>
<p>Si tu veux, je peux te préparer <strong>un template complet Debian 13</strong> pour :</p>
<ol>
<li>
<p>Créer des journaux dédiés pour tous les services critiques (<code>nginx</code>, <code>ssh</code>, <code>sudo</code>, etc.),</p>
</li>
<li>
<p>Sécuriser les répertoires <code>/var/log/&lt;service&gt;</code>,</p>
</li>
<li>
<p>Configurer <code>rsyslog</code> et <code>auditd</code> pour journalisation et audit,</p>
</li>
<li>
<p>Générer un <strong>rapport ANSSI de conformité</strong>.</p>
</li>
</ol>
<p>Veux‑tu que je fasse ça ?</p></body></html><!--EndFragment-->
</body>
</html>