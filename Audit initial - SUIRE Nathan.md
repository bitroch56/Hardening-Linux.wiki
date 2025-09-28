# Audit initial - SUIRE Nathan - 

Propriétaire: Nath'

# Configuration de l’hôte

| Mode BIOS | UEFI |
| --- | --- |
| Version BIOS |  |
| Architecture | x86_64 |
| Version du noyau |  |

# Configuration de la VM

|  OS | Debian |
| --- | --- |
| Version | 13 |

# Résultat des CVEs Debescan

```bash
CVE-2024-36350
  A transient execution vulnerability in some AMD processors may allow a ...
  installed: amd64-microcode 3.20250311.1
             (built from amd64-microcode 3.20250311.1)

CVE-2024-36357
  A transient execution vulnerability in some AMD processors may allow a ...
  installed: amd64-microcode 3.20250311.1
             (built from amd64-microcode 3.20250311.1)

CVE-2023-44431
  BlueZ Audio Profile AVRCP Stack-based Buffer Overflow Remote Code Exec ...
  installed: bluetooth 5.82-1.1
             (built from bluez 5.82-1.1)

CVE-2023-51580
  BlueZ Audio Profile AVRCP avrcp_parse_attribute_list Out-Of-Bounds Rea ...
  installed: bluetooth 5.82-1.1
             (built from bluez 5.82-1.1)

CVE-2023-51589
  BlueZ Audio Profile AVRCP parse_media_element Out-Of-Bounds Read Infor ...
  installed: bluetooth 5.82-1.1
             (built from bluez 5.82-1.1)

CVE-2023-51592
  BlueZ Audio Profile AVRCP parse_media_folder Out-Of-Bounds Read Inform ...
  installed: bluetooth 5.82-1.1
             (built from bluez 5.82-1.1)

CVE-2023-51594
  BlueZ OBEX Library Out-Of-Bounds Read Information Disclosure Vulnerabi ...
  installed: bluetooth 5.82-1.1
             (built from bluez 5.82-1.1)

CVE-2023-51596
  BlueZ Phone Book Access Profile Heap-based Buffer Overflow Remote Code ...
  installed: bluetooth 5.82-1.1
             (built from bluez 5.82-1.1)

CVE-2023-44431
  BlueZ Audio Profile AVRCP Stack-based Buffer Overflow Remote Code Exec ...
  installed: bluez 5.82-1.1
             (built from bluez 5.82-1.1)

CVE-2023-51580
  BlueZ Audio Profile AVRCP avrcp_parse_attribute_list Out-Of-Bounds Rea ...
  installed: bluez 5.82-1.1
             (built from bluez 5.82-1.1)

CVE-2023-51589
  BlueZ Audio Profile AVRCP parse_media_element Out-Of-Bounds Read Infor ...
  installed: bluez 5.82-1.1
             (built from bluez 5.82-1.1)

CVE-2023-51592
  BlueZ Audio Profile AVRCP parse_media_folder Out-Of-Bounds Read Inform ...
  installed: bluez 5.82-1.1
             (built from bluez 5.82-1.1)

CVE-2023-51594
  BlueZ OBEX Library Out-Of-Bounds Read Information Disclosure Vulnerabi ...
  installed: bluez 5.82-1.1
             (built from bluez 5.82-1.1)

CVE-2023-51596
  BlueZ Phone Book Access Profile Heap-based Buffer Overflow Remote Code ...
  installed: bluez 5.82-1.1
             (built from bluez 5.82-1.1)

CVE-2023-39810
  An issue in the CPIO command of Busybox v1.33.2 allows attackers to ex ...
  installed: busybox 1:1.37.0-6+b3
             (built from busybox 1:1.37.0-6)

CVE-2023-42366
  A heap-buffer-overflow was discovered in BusyBox v.1.36.1 in the next_ ...
  installed: busybox 1:1.37.0-6+b3
             (built from busybox 1:1.37.0-6)

CVE-2024-58251
  In netstat in BusyBox through 1.37.0, local users can launch of networ ...
  installed: busybox 1:1.37.0-6+b3
             (built from busybox 1:1.37.0-6)

CVE-2025-46394
  In tar in BusyBox through 1.37.0, a TAR archive can have filenames hid ...
  installed: busybox 1:1.37.0-6+b3
             (built from busybox 1:1.37.0-6)

CVE-2024-56738
  GNU GRUB (aka GRUB2) through 2.12 does not use a constant-time algorit ...
  installed: grub-common 2.12-9
             (built from grub2 2.12-9)

CVE-2025-4382
  A flaw was found in systems utilizing LUKS-encrypted disks with GRUB c ...
  installed: grub-common 2.12-9
             (built from grub2 2.12-9)

CVE-2024-56738
  GNU GRUB (aka GRUB2) through 2.12 does not use a constant-time algorit ...
  installed: grub-pc 2.12-9
             (built from grub2 2.12-9)

CVE-2025-4382
  A flaw was found in systems utilizing LUKS-encrypted disks with GRUB c ...
  installed: grub-pc 2.12-9
             (built from grub2 2.12-9)

CVE-2024-56738
  GNU GRUB (aka GRUB2) through 2.12 does not use a constant-time algorit ...
  installed: grub-pc-bin 2.12-9
             (built from grub2 2.12-9)

CVE-2025-4382
  A flaw was found in systems utilizing LUKS-encrypted disks with GRUB c ...
  installed: grub-pc-bin 2.12-9
             (built from grub2 2.12-9)

CVE-2024-56738
  GNU GRUB (aka GRUB2) through 2.12 does not use a constant-time algorit ...
  installed: grub2-common 2.12-9
             (built from grub2 2.12-9)

CVE-2025-4382
  A flaw was found in systems utilizing LUKS-encrypted disks with GRUB c ...
  installed: grub2-common 2.12-9
             (built from grub2 2.12-9)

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

CVE-2025-9714
  Uncontrolled recursion inXPath evaluationin libxml2 up to and includin ...
  installed: libxml2 2.12.7+dfsg+really2.9.14-2.1+deb13u1
             (built from libxml2 2.12.7+dfsg+really2.9.14-2.1+deb13u1)
  fixed in unstable: libxml2 2.14.5+dfsg-0.1 (source package)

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

CVE-2025-6141
  A vulnerability has been found in GNU ncurses up to 6.5-20250322 and c ...
  installed: ncurses-term 6.5+20250216-2
             (built from ncurses 6.5+20250216-2)

CVE-2024-56433
  shadow-utils (aka shadow) 4.4 through 4.17.0 establishes a default /et ...
  installed: passwd 1:4.17.4-2
             (built from shadow 1:4.17.4-2)

CVE-2024-47081
  Requests is a HTTP library. Due to a URL parsing issue, Requests relea ...
  installed: python3-requests 2.32.3+dfsg-5
             (built from requests 2.32.3+dfsg-5)
  fixed in unstable: requests 2.32.4+dfsg-1 (source package)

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

# Résultat de l’audit initial Lynis

[nathan-suire-lynis-report-v0.pdf](nathan-suire-lynis-report-v0.pdf)
