install-unix
============

:gb:[english](README.md) :es:[español](README.es.md)
:fr:[français](README.fr.md)

Un script de perl para instalar algunas aplicaciones útiles en diversos sistemas
de tipo UNIX invitados en QEMU/KVM o en Virtualbox.

Lista de utilidades
-------------------

* Programación:
  * Compiladores de C, C++ y FORTRAN
  * Autoconf, Automake
  * Make  
  * Meson

* Control de versiones:
  * Git
  * Subversion

* Bibliotecas de desarrollo:
  * Libxml
  * GLib
  * JSON-GLib
  * SQLite
  * GSL
  * OpenMPI or MPICH
  * GTK
  * FreeGLUT
  * GLEW
  * GLFW
  * SDL

* Entornos de ventanas:
  * XFCE, Mate, GNOME, Cinnamon, Microsoft Windows o Apple MacOS

* Editores:
  * VIM
  * NEdit
  * UniversalIndentGUI

* Matemáticas:
  * Galculator
  * GNUPlot
  * Maxima

* Depuradores:
  * DDD or GDB
  * Valgrind

* Diferencias:
  * Meld

* Procesamiento de textos:
  * Latex
  * Evince

* Documentación:
  * Doxygen

* Navegadores de internet:
  * Firefox
  * Wget

* Correo:
  * Thunderbird
  * Spamassassin

* Gráficos:
  * GIMP
  * ImageMagick

* Multimedia:
  * MPV, Parole or Totem

* Oficina:
  * LibreOffice

Note que no todas utilidades están disponibles en todos los sistemas operativos
o distribuciones.

Instrucciones de construcción
-----------------------------

Cuando tenga su sistema operativo básico instalado, con las utilidades 
requeridas git y perl, tiene que teclear como administrador:

> \# perl generate.pl
>
> \# sh install.sh

En sistemas Microsoft Windows puede seguir las instrucciones detalladas del
tutorial suministrado.

Sistemas de tipo UNIX soportados
--------------------------------

Actualmente están soportados los siguientes sistemas de tipo UNIX:

* Alpine Linux 3.24
* Arch Linux
* Bianbu Linux 3.0
* CachyOS Linux
* Chimera Linux
* Debian Hurd 14
* Debian Linux 13 
* Devuan Linux 6
* Dragonfly BSD 6.4
* Fedora Linux 45
* FreeBSD 15.1
* Gentoo Linux
* Haiku
* Linux Mint DE 7
* MacOS Tahoe + MacPorts
* Manjaro Linux
* Microsoft Windows 11 + MSYS2
* NetBSD 11.0
* NixOS 26.05
* OpenBSD 8.0
* OpenIndiana Hipster
* OpenSUSE Linux Leap 16.0
* RedoxOS 0.9
* Ubuntu Linux 26.04
* Void Linux

Otras versiones de estos sistemas operativos u otras distribuciones podrían
funcionar pero no han sido probadas.
