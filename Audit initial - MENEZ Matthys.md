# Audit initial - MENEZ Matthys - 

Propriétaire: Matthys Ménez

# Configuration de l’hôte
| Élément                | Valeur                                      |
|------------------------|----------------------------------------------|
| Mode BIOS              | UEFI                                         |
| Version BIOS           | Microsoft Corporation 175.148.235, 19/08/2025|
| Architecture           | ARM64                                        |
| Version WSL            | 2.5.10.0                                     |
| Version du noyau       | 6.6.87.2-1                                   |
| Version WSLg           | 1.0.66                                       |
| Version Direct3D       | 1.611.1-81528511                             |
| Version DXCore         | 10.0.26100.1-240331-1435.ge-release          |
| Version de Windows     | 10.0.26100.6584                              |

# Configuration de la VM

|  OS | Debian |
| --- | --- |
| Version | 13.1 |

# Résultat de l’audit initial Lynis

[menez-lynis-v0.html](menez-lynis-v0.html)

# Résultat de l’audit Debescan

```
CVE-2024-52615
  A flaw was found in Avahi-daemon, which relies on fixed source ports f ...
  installed: libavahi-client3 0.8-16
             (built from avahi 0.8-16)

CVE-2024-52616
  A flaw was found in the Avahi-daemon, where it initializes DNS transac ...
  installed: libavahi-client3 0.8-16
             (built from avahi 0.8-16)

CVE-2024-52615
  A flaw was found in Avahi-daemon, which relies on fixed source ports f ...
  installed: libavahi-common-data 0.8-16
             (built from avahi 0.8-16)

CVE-2024-52616
  A flaw was found in the Avahi-daemon, where it initializes DNS transac ...
  installed: libavahi-common-data 0.8-16
             (built from avahi 0.8-16)

CVE-2024-52615
  A flaw was found in Avahi-daemon, which relies on fixed source ports f ...
  installed: libavahi-common3 0.8-16
             (built from avahi 0.8-16)

CVE-2024-52616
  A flaw was found in the Avahi-daemon, where it initializes DNS transac ...
  installed: libavahi-common3 0.8-16
             (built from avahi 0.8-16)

CVE-2025-9086
  1. A cookie is set using the `secure` keyword for `https://target` 2.  ...
  installed: libcurl3t64-gnutls 8.14.1-2
             (built from curl 8.14.1-2)
  fixed in unstable: curl 8.16.0~rc2-1 (source package)

CVE-2025-59375
  libexpat in Expat before 2.7.2 allows attackers to trigger large dynam ...
  installed: libexpat1 2.7.1-2
             (built from expat 2.7.1-2)
  fixed in unstable: expat 2.7.2-1 (source package)

CVE-2025-6141
  A vulnerability has been found in GNU ncurses up to 6.5-20250322 and c ...
  installed: libncursesw6 6.5+20250216-2
             (built from ncurses 6.5+20250216-2)

CVE-2025-8941
  A flaw was found in linux-pam. The pam_namespace module may improperly ...
  installed: libpam-modules 1.7.0-5
             (built from pam 1.7.0-5)
  fixed in unstable: pam undetermined (source package)

CVE-2025-8941
  A flaw was found in linux-pam. The pam_namespace module may improperly ...
  installed: libpam-modules-bin 1.7.0-5
             (built from pam 1.7.0-5)
  fixed in unstable: pam undetermined (source package)

CVE-2025-8941
  A flaw was found in linux-pam. The pam_namespace module may improperly ...
  installed: libpam-runtime 1.7.0-5
             (built from pam 1.7.0-5)
  fixed in unstable: pam undetermined (source package)

CVE-2025-8941
  A flaw was found in linux-pam. The pam_namespace module may improperly ...
  installed: libpam0g 1.7.0-5
             (built from pam 1.7.0-5)
  fixed in unstable: pam undetermined (source package)

CVE-2025-6069
  The html.parser.HTMLParser class had worse-case quadratic complexity w ...
  installed: libpython3.13-minimal 3.13.5-2
             (built from python3.13 3.13.5-2)
  fixed in unstable: python3.13 3.13.6-1 (source package)

CVE-2025-8194
  There is a defect in the CPython \u201ctarfile\u201d module affecting  ...
  installed: libpython3.13-minimal 3.13.5-2
             (built from python3.13 3.13.5-2)
  fixed in unstable: python3.13 3.13.6-1 (source package)

CVE-2025-6069
  The html.parser.HTMLParser class had worse-case quadratic complexity w ...
  installed: libpython3.13-stdlib 3.13.5-2
             (built from python3.13 3.13.5-2)
  fixed in unstable: python3.13 3.13.6-1 (source package)

CVE-2025-8194
  There is a defect in the CPython \u201ctarfile\u201d module affecting  ...
  installed: libpython3.13-stdlib 3.13.5-2
             (built from python3.13 3.13.5-2)
  fixed in unstable: python3.13 3.13.6-1 (source package)

CVE-2025-6141
  A vulnerability has been found in GNU ncurses up to 6.5-20250322 and c ...
  installed: libtinfo6 6.5+20250216-2
             (built from ncurses 6.5+20250216-2)

CVE-2024-56433
  shadow-utils (aka shadow) 4.4 through 4.17.0 establishes a default /et ...
  installed: login.defs 1:4.17.4-2
             (built from shadow 1:4.17.4-2)

CVE-2025-6141
  A vulnerability has been found in GNU ncurses up to 6.5-20250322 and c ...
  installed: ncurses-base 6.5+20250216-2
             (built from ncurses 6.5+20250216-2)

CVE-2025-6141
  A vulnerability has been found in GNU ncurses up to 6.5-20250322 and c ...
  installed: ncurses-bin 6.5+20250216-2
             (built from ncurses 6.5+20250216-2)

CVE-2024-56433
  shadow-utils (aka shadow) 4.4 through 4.17.0 establishes a default /et ...
  installed: passwd 1:4.17.4-2
             (built from shadow 1:4.17.4-2)

CVE-2025-6069
  The html.parser.HTMLParser class had worse-case quadratic complexity w ...
  installed: python3.13 3.13.5-2
             (built from python3.13 3.13.5-2)
  fixed in unstable: python3.13 3.13.6-1 (source package)

CVE-2025-8194
  There is a defect in the CPython \u201ctarfile\u201d module affecting  ...
  installed: python3.13 3.13.5-2
             (built from python3.13 3.13.5-2)
  fixed in unstable: python3.13 3.13.6-1 (source package)

CVE-2025-6069
  The html.parser.HTMLParser class had worse-case quadratic complexity w ...
  installed: python3.13-minimal 3.13.5-2
             (built from python3.13 3.13.5-2)
  fixed in unstable: python3.13 3.13.6-1 (source package)

CVE-2025-8194
  There is a defect in the CPython \u201ctarfile\u201d module affecting  ...
  installed: python3.13-minimal 3.13.5-2
             (built from python3.13 3.13.5-2)
  fixed in unstable: python3.13 3.13.6-1 (source package)

CVE-2025-53905
  Vim is an open source, command line text editor. Prior to version 9.1. ...
  installed: vim-common 2:9.1.1230-2
             (built from vim 2:9.1.1230-2)

CVE-2025-53906
  Vim is an open source, command line text editor. Prior to version 9.1. ...
  installed: vim-common 2:9.1.1230-2
             (built from vim 2:9.1.1230-2)

CVE-2025-53905
  Vim is an open source, command line text editor. Prior to version 9.1. ...
  installed: vim-tiny 2:9.1.1230-2
             (built from vim 2:9.1.1230-2)

CVE-2025-53906
  Vim is an open source, command line text editor. Prior to version 9.1. ...
  installed: vim-tiny 2:9.1.1230-2
             (built from vim 2:9.1.1230-2)

CVE-2021-31879
  GNU Wget through 1.21.1 does not omit the Authorization header upon a  ...
  installed: wget 1.25.0-2
             (built from wget 1.25.0-2)

```
