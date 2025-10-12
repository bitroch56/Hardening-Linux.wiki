Voici les étapes pour reconstruire un noyau :
1. Obtenir les sources du noyau correspondant à ta version :
`apt-get source linux-image-$(uname -r)`

2. Lancer la configuration : `make menuconfig`

3. Modifier les valeurs souhaitées, par exemple : 
```
CONFIG_BUG=y
CONFIG_PANIC_ON_OOPS=y
CONFIG_PANIC_TIMEOUT=-1
```

4. Recompiler et installer le noyau : 
```
make -j$(nproc)
make modules_install
make install
```

## Sources
https://doc.ubuntu-fr.org/tutoriel/compiler_linux
https://www.malekal.com/comment-compiler-noyau-linux/