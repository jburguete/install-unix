#!/usr/bin/env perl

#Supported systems
#Alpine Linux 3.24
#Arch Linux
#Bianbu Linux 3.0
#Chimera Linux
#Debian Hurd 14
#Debian Linux 13
#Devuan Linux 6
#Dragonfly BSD 6.4
#Fedora Linux 44
#FreeBSD 15.1
#Gentoo Linux
#Haiku
#Linux Mint DE 7
#MacOS Tahoe + MacPorts
#Manjaro Linux
#Microsoft Windows 11 + MSYS2
#NetBSD 11.0
#NixOS 26.05
#OpenBSD 8.0
#OpenIndiana Hipster
#OpenSUSE Leap Linux 16.0
#RedoxOS 0.9
#Ubuntu Linux 26.04
#Void Linux

#GCC versions
#15 Alpine Linux
#16 Arch Linux
#14 Bianbu Linux
#-  Chimera Linux
#15 Debian Hurd
#14 Debian Linux
#14 Devuan Linux
#14 Dragonfly BSD
#16 Fedora Linux
#16 FreeBSD
#16 Gentoo Linux
#13 Haiku
#14 Linux Mint
#15 MacOS Tahoe + MacPorts
#14 Manjaro Linux
#15 Microsoft Windows + MSYS2
#14 NetBSD
#16 NixOS
#16 OpenBSD
#15 OpenIndiana
#15 OpenSUSE Linux
#13 RedoxOS
#16 Xubuntu Linux
#15 Void Linux

#CLang versions
#22 Alpine Linux
#22 Arch Linux
#20 Bianbu Linux
#23 Chimera Linux
#19 Debian Hurd
#19 Debian Linux
#19 Devuan Linux
#18 Dragonfly BSD
#22 Fedora Linux
#19 FreeBSD
#22 Gentoo Linux
#23 Haiku
#19 Linux Mint
#23 MacOS Tahoe + MacPorts
#19 Manjaro Linux
#20 Microsoft Windows + MSYS2
#21 NetBSD
#22 NixOS
#22 OpenBSD
#21 OpenIndiana
#19 OpenSUSE Linux
#21 RedoxOS
#22 Xubuntu Linux
#21 Void Linux

use strict;
use warnings;
use File::Copy 'move';

my ($os, $dist, $mach, $arch);
my (@install, @clean, @update, @upgrade, @find, @packages, @preinstall,
    @postinstall);

$os = `uname -s`;
chomp($os);
$arch = `uname -m`;
chomp($arch);
print "OS=$os Arch=$arch\n";

my @apt_base = (
                "patch",                     "autoconf",
                "autoconf-archive",          "automake",
                "pkg-config",                "clang",
                "git",                       "subversion",
                "libxml2-dev",               "libglib2.0-dev",
                "libjson-glib-dev",          "gettext",
                "libsqlite3-dev",            "libgsl-dev",
                "libgtop2-dev",              "libgtk-3-dev",
                "libgtk-4-dev",              "libglfw3-dev",
                "libsdl2-dev",               "fonts-liberation",
                "libglew-dev",               "libvulkan-dev",
                "vulkan-tools",              "glslang-tools",
                "vulkan-validationlayers",   "mpich",
                "libmpich-dev",              "vim-gtk3",
                "indent",                    "perltidy",
                "galculator",                "ddd",
                "meld",                      "texlive-latex-extra",
                "texlive-luatex",            "texlive-publishers",
                "texlive-fonts-recommended", "texlive-lang-spanish",
                "texlive-lang-french",       "texlive-lang-english",
                "texlive-lang-italian",      "texlive-pstricks",
                "graphviz",                  "latexdiff",
                "evince",                    "doxygen",
                "wget",                      "imagemagick"
               );
my @debian_linux = (
                    @apt_base,      "g++",
                    "gfortran",     "make",
                    "meson",        "libsdl3-dev",
                    "xmaxima",      "valgrind",
                    "valgrind-mpi", "gimp",
                    "mpv",          "gnumeric",
                    "libreoffice",  "libreoffice-l10n-es",
                    "spamassassin"
                   );
my @xfce_apt = (
                "xserver-xorg-input-kbd",    "xserver-xorg-input-mouse",
                "xserver-xorg-input-evdev",  "xserver-xorg-video-vesa",
                "xorg",                      "xfce4",
                "lightdm",                   "xscreensaver",
                "xfce4-cpugraph-plugin",     "xfce4-netload-plugin",
                "xfce4-systemload-plugin",   "xfce4-weather-plugin",
                "xfce4-xkb-plugin",          "xfce4-terminal",
                "gstreamer1.0-plugins-good", "gstreamer1.0-pulseaudio",
                "xfce4-pulseaudio-plugin",   "xfce4-screenshooter"
               );
my @moz_esr_apt = (
                   "firefox-esr",                  "firefox-esr-l10n-es-es",
                   "webext-ublock-origin-firefox", "thunderbird",
                   "thunderbird-l10n-es-es"
                  );
my @arch_base = (
                 "patch",                    "autoconf",
                 "autoconf-archive",         "automake",
                 "pkgconf",                  "gcc",
                 "gcc-fortran",              "clang",
                 "llvm",                     "make",
                 "meson",                    "git",
                 "subversion",               "libxml2",
                 "glib2",                    "json-glib",
                 "sqlite",                   "gsl",
                 "libgtop",                  "gtk3",
                 "gtk4",                     "glfw-x11",
                 "sdl2",                     "sdl3",
                 "ttf-liberation",           "glew",
                 "vulkan-headers",           "openmpi",
                 "xfce4-screensaver",        "xfce4-cpugraph-plugin",
                 "xfce4-netload-plugin",     "xfce4-systemload-plugin",
                 "xfce4-weather-plugin",     "xfce4-xkb-plugin",
                 "xfce4-pulseaudio-plugin",  "gvim",
                 "indent",                   "perl-tidy",
                 "galculator",               "maxima",
                 "valgrind",                 "gdb",
                 "meld",                     "texlive-core",
                 "texlive-fontsrecommended", "texlive-latexextra",
                 "texlive-publishers",       "texlive-pstricks",
                 "texlive-luatex",           "texlive-langspanish",
                 "texlive-langfrench",       "graphviz",
                 "texlive-binextra",         "evince",
                 "doxygen",                  "wget",
                 "firefox",                  "firefox-i18n-es-es",
                 "firefox-ublock-origin",    "thunderbird",
                 "thunderbird-i18n-es-es",   "imagemagick",
                 "gimp",                     "mpv",
                 "libreoffice-still",        "libreoffice-still-es",
                 "spamassassin"
                );
my @freebsd_base = (
                    "gsed",
                    "patch",
                    "bash",
                    "autoconf",
                    "autoconf-archive",
                    "automake",
                    "pkgconf",
                    "gmake",
                    "meson",
                    "git",
                    "subversion",
                    "libxml2",
                    "gettext-tools",
                    "glib",
                    "json-glib",
                    "sqlite3",
                    "gsl",
                    "libgtop",
                    "gtk3",
                    "gtk4",
                    "glfw",
                    "sdl2",
                    "sdl3",
                    "liberation-fonts-ttf",
                    "glew",
                    "vulkan-headers",
                    "vulkan-loader",
                    "vulkan-validation-layers",
                    "vulkan-tools",
                    "glslang",
                    "mpich",
                    "xorg-minimal",
                    "xfce",
                    "lightdm",
                    "lightdm-gtk-greeter",
                    "lightdm-gtk-greeter-settings",
                    "xfce4-screensaver",
                    "xfce4-cpugraph-plugin",
                    "xfce4-netload-plugin",
                    "xfce4-systemload-plugin",
                    "xfce4-weather-plugin",
                    "xfce4-xkb-plugin",
                    "xfce4-terminal",
                    "xfce4-pulseaudio-plugin",
                    "xfce4-screenshooter-plugin",
                    "vim-gtk3",
                    "nedit",
                    "gindent",
                    "p5-Perl-Tidy",
                    "galculator",
                    "maxima",
                    "gdb",
                    "valgrind",
                    "meld",
                    "latex-beamer",
                    "graphviz",
                    "tex-dvipsk",
                    "tex-luatex",
                    "evince",
                    "latexdiff",
                    "doxygen",
                    "wget",
                    "firefox-esr",
                    "thunderbird",
                    "ImageMagick7",
                    "gimp",
                    "mpv",
                    "libreoffice",
                    "es-libreoffice",
                    "spamassassin"
                   );
my @pkgsrc_tex = (
                  "tex-latex",
                  "tex-pst-pdf",
                  "tex-babel-spanish",
                  "tex-babel-french",
                  "tex-elsarticle",
                  "tex-beamer",
                  "tex-adjustbox",
                  "tex-float",
                  "tex-varwidth",
                  "tex-fancyvrb",
                  "tex-multirow",
                  "tex-hanging",
                  "tex-stackengine",
                  "tex-ulem",
                  "tex-wasysym",
                  "tex-sectsty",
                  "tex-fancyhdr",
                  "tex-tocloft",
                  "tex-newunicodechar",
                  "tex-caption",
                  "tex-etoc",
                  "tex-alphalph",
                  "tex-ec",
                  "tex-epstopdf-pkg",
                  "tex-multido",
                  "tex-listings",
                  "tex-luatex85",
                  "tex-trimspaces",
                  "tex-babel-english",
                  "texlive-collection-langspanish",
                  "texlive-collection-langfrench",
                  "tex-latexdiff"
                 );

if ($os eq "Linux")
{
    $dist = "unknown";
    my $os_release =
      -f "/etc/os-release" ? "/etc/os-release" : "/usr/lib/os-release";
    if (open(my $fh, "<", $os_release))
    {
        while (my $line = <$fh>)
        {
            if ($line =~ /^ID=["']?([^"'\s]+)["']?/)
            {
                $dist = lc($1);
                last;
            }
        }
        close($fh);
    }
    print "Dist=$dist\n";

    if ($dist eq "debian" || $dist eq "devuan")
    {
        system("apt", "install", "aptitude") if (!(-x "/usr/bin/aptitude"));
        @install  = ("apt", "install");
        @clean    = ("apt", "autoremove", "--purge;", "apt", "clean");
        @update   = ("apt", "update");
        @upgrade  = ("apt", "upgrade");
        @find     = ("apt", "search");
        @packages = (@debian_linux, @xfce_apt, @moz_esr_apt, "llvm", "nedit");
        virt(vbox => "virtualbox-guest-x11",
             kvm  => ["mesa-vulkan-drivers", "qemu-guest-agent"]);
    }
    elsif ($dist eq "linuxmint")
    {
        system("apt", "install", "aptitude") if (!(-x "/usr/bin/aptitude"));
        @install  = ("apt", "install");
        @clean    = ("apt", "autoremove", "--purge;", "apt", "clean");
        @update   = ("apt", "update");
        @upgrade  = ("apt", "upgrade");
        @find     = ("apt", "search");
        @packages = (@debian_linux, @moz_esr_apt);
        virt(vbox => "virtualbox-guest-x11",
             kvm  => ["mesa-vulkan-drivers", "qemu-guest-agent"]);
    }
    elsif ($dist eq "ubuntu")
    {
        system("sudo", "apt", "install", "aptitude")
          if (!(-x "/usr/bin/aptitude"));
        @install = ("apt", "install");
        @clean   = ("apt", "autoremove", "--purge;", "apt", "clean");
        @update  = ("apt", "update");
        @upgrade = ("apt", "upgrade");
        @find    = ("apt", "search");
        @packages = (
                     @debian_linux,                  "nedit",
                     "firefox",                      "firefox-locale-es",
                     "webext-ublock-origin-firefox", "thunderbird",
                     "thunderbird-locale-es"
                    );
        virt(vbox => "virtualbox-guest-x11",
             kvm  => ["mesa-vulkan-drivers", "qemu-guest-agent"]);
    }
    elsif ($dist eq "manjaro")
    {
        @install  = ("pacman", "-S");
        @clean    = ("pacman", "-Rs", "\$(pacman", "-Qdtq);", "pacman", "-Scc");
        @update   = ("pacman", "-Syu");
        @find     = ("pacman", "-Ss");
        @packages = @arch_base;
        virt(vbox => "virtualbox-guest-utils",
             kvm  => ["vulkan-virtio", "qemu-guest-agent"]);
    }
    elsif ($dist eq "arch")
    {
        @install = ("pacman", "-S");
        @clean   = ("pacman", "-Rs", "\$(pacman", "-Qdtq);", "pacman", "-Scc");
        @update  = ("pacman", "-Sy", "archlinux-keyring;", "pacman", "-Syu");
        @find    = ("pacman", "-Ss");
        @packages = (
                     @arch_base,        "xf86-video-vesa",
                     "xorg-server",     "pulseaudio",
                     "pulseaudio-alsa", "pavucontrol",
                     "xfce4",           "lightdm",
                     "lightdm-gtk-greeter"
                    );
        @postinstall = ("systemctl enable lightdm.service");
        virt(vbox => "virtualbox-guest-utils",
             kvm  => ["vulkan-virtio", "qemu-guest-agent"]);
    }
    elsif ($dist eq "fedora")
    {
        @install = ("dnf", "install");
        @clean   = ("dnf", "autoremove;", "dnf", "clean", "all");
        @update  = ("dnf", "update");
        @upgrade = (
                    "dnf",            "upgrade",
                    "--refresh;",     "dnf",
                    "system-upgrade", "download",
                    "--releasever",   "44;",
                    "dnf",            "system-upgrade",
                    "reboot"
                   );
        @find       = ("dnf", "search");
        @preinstall = ("dnf group install gnome-desktop")
          if (!(-x "/usr/bin/gnome-shell"));
        @packages = (
                     "dnf-plugin-system-upgrade",
                     "patch",
                     "autoconf",
                     "autoconf-archive",
                     "automake",
                     "pkgconf",
                     "gcc",
                     "gcc-c++",
                     "gcc-gfortran",
                     "clang",
                     "make",
                     "meson",
                     "git",
                     "subversion",
                     "libxml2-devel",
                     "glib-devel",
                     "gettext-devel",
                     "json-glib-devel",
                     "sqlite-devel",
                     "gsl-devel",
                     "libgtop2-devel",
                     "gtk3-devel",
                     "gtk4-devel",
                     "glfw-devel",
                     "SDL2-devel",
                     "SDL3-devel",
                     "liberation-mono-fonts",
                     "glew-devel",
                     "vulkan-headers",
                     "vulkan-loader",
                     "vulkan-validation-layers",
                     "vulkan-tools",
                     "glslang",
                     "mpich-devel",
                     "nedit",
                     "vim-enhanced",
                     "vim-X11",
                     "indent",
                     "perltidy",
                     "maxima-gui",
                     "valgrind",
                     "ddd",
                     "meld",
                     "texlive",
                     "texlive-latex",
                     "texlive-collection-publishers",
                     "texlive-collection-pstricks",
                     "texlive-newunicodechar",
                     "texlive-hanging",
                     "texlive-stackengine",
                     "graphviz",
                     "texlive-latexdiff",
                     "evince",
                     "doxygen",
                     "wget",
                     "firefox",
                     "mozilla-ublock-origin",
                     "thunderbird",
                     "ImageMagick",
                     "gimp",
                     "totem",
                     "libreoffice",
                     "libreoffice-langpack-es",
                     "spamassassin"
                    );
        virt(vbox => "virtualbox-guest-additions",
             kvm  => ["mesa-vulkan-drivers", "qemu-guest-agent"]);
    }
    elsif ($dist eq "opensuse-leap")
    {
        @install = ("zypper", "install");
        @clean   = ("zypper", "clean", "-a");
        @update  = ("zypper", "patch");
        @find    = ("zypper", "search");
        @upgrade = (
                    "zypper",            "--releasever=16.0",
                    "refresh;",          "zypper",
                    "--releasever=16.0", "dup"
                   );
        @packages = (
                     "patch",              "autoconf",
                     "autoconf-archive",   "automake",
                     "pkg-config",         "gcc",
                     "gcc-c++",            "gcc-fortran",
                     "clang",              "llvm",
                     "make",               "git-core",
                     "subversion",         "libxml2-devel",
                     "glib2-devel",        "gettext-tools",
                     "json-glib-devel",    "sqlite3-devel",
                     "gsl-devel",          "libgtop-devel",
                     "gtk3-devel",         "gtk4-devel",
                     "libglfw-devel",      "SDL2-devel",
                     "SDL3-devel",         "liberation-fonts",
                     "glew-devel",         "vulkan",
                     "vulkan-devel",       "glslang-devel",
                     "mpich-devel",        "xf86-input-keyboard",
                     "xf86-input-mouse",   "xf86-input-evdev",
                     "xf86-video-vesa",    "xorg-x11",
                     "xfce4-session",      "xfce4-terminal",
                     "lightdm",            "xfce4-panel-plugin-pulseaudio",
                     "nedit",              "gvim",
                     "indent",             "perl-Perl-Tidy",
                     "galculator",         "maxima-xmaxima",
                     "valgrind",           "ddd",
                     "meld",               "texlive",
                     "texlive-latex",      "texlive-collection-publishers",
                     "texlive-pstricks",   "texlive-luapstricks",
                     "texlive-pst-tools",  "graphviz",
                     "evince",             "doxygen",
                     "wget",               "MozillaFirefox",
                     "MozillaThunderbird", "ImageMagick",
                     "gimp",               "mpv",
                     "libreoffice",        "libreoffice-l10n-es",
                     "spamassassin"
                    );
        virt(vbox => "virtualbox-guest-x11",
             kvm  => ["Mesa-dri", "qemu-guest-agent"]);
    }
    elsif ($dist eq "gentoo")
    {
        system("cp", "gentoo.make.conf", "/etc/portage/make.conf");
        @install    = ("emerge", "--ask");
        @preinstall = ("USE=\"gimp -vaapi\"", @install, "media-libs/mesa");
        @clean = (
                  "emerge",      "--ask",
                  "--depclean",  ";",
                  "eclean-dist", "--deep",
                  ";",           "eclean-kernel",
                  "-n",          "2",
                  ";",           "rm",
                  "/var/cache/distfiles/*"
                 );
        @update = ("emerge", "--sync");
        @upgrade = (
                    "emerge",         "--ask",
                    "--update",       "--deep",
                    "--with-bdeps=y", "--newuse",
                    "\@world"
                   );
        @find = ("emerge", "--search");
        @packages = (
                     "app-portage/gentoolkit",
                     "app-admin/eclean-kernel",
                     "dev-vcs/subversion",
                     "dev-libs/libxml2",
                     "dev-libs/glib",
                     "sys-devel/gettext",
                     "dev-libs/json-glib",
                     "dev-db/sqlite",
                     "sci-libs/gsl",
                     "sys-cluster/mpich",
                     "gnome-base/libgtop",
                     "x11-libs/gtk+",
                     "gui-libs/gtk",
                     "media-libs/glfw",
                     "media-libs/libsdl2",
                     "media-libs/libsdl3",
                     "media-libs/glew",
                     "media-libs/vulkan-layers",
                     "media-fonts/liberation-fonts",
                     "x11-drivers/xf86-input-evdev",
                     "x11-drivers/xf86-input-libinput",
                     "x11-drivers/xf86-input-synaptics",
                     "x11-drivers/xf86-video-vesa",
                     "xfce-base/xfce4-meta",
                     "xfce-extra/xfce4-notifyd",
                     "xfce-extra/xfce4-screensaver",
                     "xfce-extra/xfce4-screenshooter",
                     "xfce-extra/xfce4-cpugraph-plugin",
                     "xfce-extra/xfce4-netload-plugin",
                     "xfce-extra/xfce4-pulseaudio-plugin",
                     "xfce-extra/xfce4-systemload-plugin",
                     "xfce-extra/xfce4-weather-plugin",
                     "xfce-extra/xfce4-xkb-plugin",
                     "app-editors/vim",
                     "app-editors/gvim",
                     "app-editors/nedit",
                     "dev-util/indent",
                     "dev-perl/Perl-Tidy",
                     "sci-visualization/gnuplot",
                     "sci-calculators/galculator",
                     "sci-mathematics/maxima",
                     "dev-util/ddd",
                     "dev-util/valgrind",
                     "dev-util/meld",
                     "app-text/texlive",
                     "dev-texlive/texlive-langenglish",
                     "dev-texlive/texlive-langfrench",
                     "dev-texlive/texlive-langspanish",
                     "dev-texlive/texlive-latex",
                     "dev-texlive/texlive-latexextra",
                     "dev-texlive/texlive-luatex",
                     "dev-texlive/texlive-publishers",
                     "dev-texlive/texlive-pstricks",
                     "media-gfx/graphviz",
                     "dev-tex/latexdiff",
                     "app-doc/doxygen",
                     "app-text/evince",
                     "net-misc/wget",
                     "www-client/firefox",
                     "mail-client/thunderbird",
                     "media-gfx/imagemagick",
                     "media-gfx/gimp",
                     "media-video/mpv",
                     "app-office/libreoffice",
                     "mail-filter/spamassassin"
                    );
        $mach = virt(
                     pkg  => "app-emulation/virt-what",
                     vbox => "app-emulation/virtualbox-guest-additions",
                     kvm  => "app-emulation/qemu-guest-agent"
                    );
        unshift @preinstall,
          "echo 'VIDEO_CARDS=\"virgl\"' >> /etc/portage/make.conf\n"
          if ($mach eq "kvm");
    }
    elsif ($dist eq "bianbu")
    {
        system("apt", "install", "aptitude") if (!(-x "/usr/bin/aptitude"));
        @install = ("apt", "install");
        @clean   = ("apt", "autoremove", "--purge;", "apt", "clean");
        @update  = ("apt", "update");
        @upgrade = ("apt", "upgrade");
        @find    = ("apt", "search");
        @packages = (
                     @apt_base,     "libsdl3-dev",
                     "xmaxima",     "webext-ublock-origin-chromium",
                     "gimp",        "gnumeric",
                     "libreoffice", "libreoffice-l10n-es",
                     "spamassassin"
                    );
        virt(vbox => "virtualbox-guest-x11",
             kvm  => ["mesa-vulkan-drivers", "qemu-guest-agent"]);
    }
    elsif ($dist eq "alpine")
    {
        @install = ("apk", "add");
        @clean   = ("apk", "cache", "purge");
        @update  = ("apk", "update");
        @upgrade = (
                    "echo", "'To", "upgrade", "change", "version", "in",
                    "/etc/apk/repositories';", "apk", "upgrade", "--available"
                   );
        @find = ("apk", "search");
        @packages = (
                     "patch",            "autoconf",
                     "autoconf-archive", "automake",
                     "g++",              "gfortran",
                     "clang",            "make",
                     "meson",            "git",
                     "subversion",       "libxml2-dev",
                     "glib-dev",         "json-glib-dev",
                     "gsl-dev",          "libgtop-dev",
                     "gtk+3.0-dev",      "gtk4.0-dev",
                     "glfw-dev",         "sdl2-dev",
                     "sdl3-dev",         "font-liberation",
                     "glew-dev",         "glslang",
                     "openmpi-dev",      "gvim",
                     "indent",           "perl-tidy",
                     "gnuplot",          "galculator",
                     "valgrind",         "gdb",
                     "meld",             "texlive-most",
                     "texlive-binextra", "graphviz",
                     "doxygen",          "ublock-origin",
                     "thunderbird",      "imagemagick",
                     "gimp",             "mpv",
                     "gnumeric",         "libreoffice",
                     "spamassassin"
                    );
        virt(
             vbox => "virtualbox-guest-additions",
             kvm  =>
               ["qemu-guest-agent", "mesa-vulkan-virtio", "mesa-dri-gallium"]
            );
    }
    elsif ($dist eq "chimera")
    {
        @preinstall = ("apk add chimera-repo-user;", "apk update");
        @install    = ("apk",                        "add");
        @clean      = ("apk", "cache", "purge");
        @update     = ("apk", "update");
        @upgrade    = ("apk", "upgrade");
        @find       = ("apk", "search");
        @packages = (
                     "gmake",
                     "gsed",
                     "autoconf",
                     "autoconf-archive",
                     "automake",
                     "pkgconf",
                     "clang",
                     "clang-tools-extra",
                     "llvm",
                     "meson",
                     "ninja",
                     "git",
                     "subversion",
                     "libxml2-devel",
                     "glib-devel",
                     "json-glib-devel",
                     "gettext-devel",
                     "sqlite-devel",
                     "gsl-devel",
                     "libgtop-devel",
                     "gtk+3-devel",
                     "gtk4-devel",
                     "glfw-devel",
                     "sdl2-devel",
                     "sdl3-devel",
                     "fonts-liberation-otf",
                     "glew-devel",
                     "vulkan-headers",
                     "vulkan-loader-devel",
                     "vulkan-validationlayers",
                     "glslang-progs",
                     "mesa-dri",
                     "xserver-xorg",
                     "xfce4",
                     "sddm",
                     "vim",
                     "gnome-calculator",
                     "gdb",
                     "meld",
                     "texlive-collection-latexextra",
                     "texlive-collection-luatex",
                     "texlive-collection-publishers",
                     "texlive-collection-fontsrecommended",
                     "texlive-collection-pstricks",
                     "texlive-collection-langspanish",
                     "texlive-collection-langfrench",
                     "texlive-collection-langenglish",
                     "texlive-collection-langitalian",
                     "texlive-collection-binextra",
                     "graphviz",
                     "doxygen",
                     "wget",
                     "firefox",
                     "thunderbird",
                     "imagemagick",
                     "gimp",
                     "mpv",
                     "libreoffice"
                    );
        @postinstall = ("dinitctl enable sddm;", "cpan -T -i Perl::Tidy");
    }
    elsif ($dist eq "nixos")
    {
        open(my $nix, ">", "shell.nix") or die "Cannot create shell.nix: $!";
        print $nix <<'EOF';
{ pkgs ? import <nixpkgs> {} }:
pkgs.mkShell {
  nativeBuildInputs = with pkgs; [
    pkg-config autoconf autoconf-archive automake gnumake meson ninja
    gcc gfortran clang llvm gdb valgrind
    git subversion patch indent perlPackages.PerlTidy doxygen graphviz
    glslang vulkan-tools
  ];
  buildInputs = with pkgs; [
    libxml2 glib json-glib gettext sqlite gsl libgtop
    gtk3 gtk4 glfw sdl2 SDL3 glew
    vulkan-headers vulkan-loader vulkan-validation-layers
    mpich
  ];
  VK_LAYER_PATH = "${pkgs.vulkan-validation-layers}/share/vulkan/explicit_layer.d";
}
EOF
        close($nix);
        print
          "Generated shell.nix for NixOS. Run 'nix-shell' to enter the environment.\n";
    }
    elsif ($dist eq "void")
    {
        @install = ("xbps-install", "-S");
        @clean   = ("xbps-remove",  "-Oo");
        @update  = ("xbps-install", "-u", "xbps;", "xbps-install", "-Su");
        @upgrade = ("xbps-install", "-Su");
        @find    = ("xbps-query",   "-Rs");
        @packages = (
                     "patch",                   "autoconf",
                     "autoconf-archive",        "automake",
                     "pkg-config",              "gcc",
                     "gcc-fortran",             "clang",
                     "llvm",                    "make",
                     "meson",                   "ninja",
                     "git",                     "subversion",
                     "libxml2-devel",           "glib-devel",
                     "json-glib-devel",         "gettext-devel",
                     "sqlite-devel",            "gsl-devel",
                     "libgtop-devel",           "gtk+3-devel",
                     "gtk4-devel",              "glfw-devel",
                     "SDL2-devel",              "SDL3-devel",
                     "liberation-fonts-ttf",    "glew-devel",
                     "Vulkan-Headers",          "vulkan-loader-devel",
                     "Vulkan-ValidationLayers", "Vulkan-Tools",
                     "glslang",                 "openmpi-devel",
                     "xf86-video-vesa",         "xorg-minimal",
                     "xfce4",                   "lightdm",
                     "lightdm-gtk-greeter",     "xfce4-screensaver",
                     "xfce4-cpugraph-plugin",   "xfce4-netload-plugin",
                     "xfce4-systemload-plugin", "xfce4-weather-plugin",
                     "xfce4-xkb-plugin",        "xfce4-pulseaudio-plugin",
                     "xfce4-screenshooter",     "gvim",
                     "indent",                  "perl-Perl-Tidy",
                     "galculator",              "maxima",
                     "gdb",                     "ddd",
                     "meld",                    "texlive-core",
                     "texlive-bin",             "graphviz",
                     "evince",                  "doxygen",
                     "wget",                    "firefox",
                     "firefox-i18n-es-ES",      "thunderbird",
                     "thunderbird-i18n-es-ES",  "ImageMagick",
                     "gimp",                    "mpv",
                     "libreoffice",             "libreoffice-i18n-es"
                    );
        my $xbps_arch = `xbps-uhelper arch`;
        chomp($xbps_arch);
        push @packages, "valgrind" if ($xbps_arch !~ /musl/);

        @postinstall = (
                        "ln -sf /etc/sv/dbus /var/service/;",
                        "ln -sf /etc/sv/lightdm /var/service/"
                       );
        $mach = virt(vbox => "virtualbox-ose-guest",
                     kvm  => ["qemu-ga", "mesa-dri", "mesa-vulkan-virtio"]);
        push @postinstall, "; ln -sf /etc/sv/vboxservice /var/service/"
          if ($mach eq "virtualbox");
        push @postinstall, "; ln -sf /etc/sv/qemu-ga /var/service/"
          if ($mach eq "kvm");
    }
    else
    {
        print "Unsupported Linux distribution\n";
    }
}
elsif ($os eq "FreeBSD")
{
    @install = ("pkg", "install");
    @clean = (
              "rm",  "-rf",   "/var/db/freebsd-update/*;", "pkg", "autoremove;",
              "pkg", "clean", "-a"
             );
    @update = (
               "freebsd-update", "fetch;",  "freebsd-update", "install;",
               "pkg",            "update;", "pkg",            "upgrade"
              );
    @upgrade = (
                "freebsd-update", "-r", "15.1-RELEASE", "upgrade;",
                "freebsd-update", "install"
               );
    @find        = ("pkg", "search");
    @packages    = (@freebsd_base, "gcc16", "utouch-kmod", "xf86-input-evdev");
    @postinstall = ("echo dbus_enable=\"YES\" >> /etc/rc.conf");
    $mach = virt(vbox => "virtualbox-ose-additions",
                 kvm  => ["mesa-dri", "qemu-guest-agent"]);

    if ($mach eq "virtualbox")
    {
        push @postinstall, "\necho vboxguest_enable=\"YES\" >> /etc/rc.conf";
        push @postinstall, "\necho vboxservice_enable=\"YES\" >> /etc/rc.conf";
    }
    elsif ($mach eq "kvm")
    {
        push @postinstall,
          "\necho qemu_guest_agent_enable=\"YES\" >> /etc/rc.conf";
        push @postinstall, "\necho webcamd_enable=\"YES\" >> /etc/rc.conf;";
        push @postinstall, "\necho utouch_load=\"YES\" >> /boot/loader.conf";
    }
    push @postinstall, "\necho lightdm_enable=\"YES\" >> /etc/rc.conf";
}
elsif ($os eq "NetBSD")
{
    my $ver = `uname -r`;
    chomp($ver);
    print "OS=$os $ver Arch=$arch\n";
    @preinstall = (
        "PKG_PATH=\"http://cdn.NetBSD.org/pub/pkgsrc/packages/$os/$arch/$ver/All\"\nPATH=\"/usr/pkg/sbin:\$PATH\"\nexport PATH PKG_PATH"
    );
    @install = ("pkg_add");
    @update = (
               "sysupgrade", "auto",  "http://netbsd.org;", "pkgin",
               "update;",    "pkgin", "upgrade"
              );
    @clean = ("pkgin", "autoremove;", "pkgin", "clean");
    @find  = ("pkgin", "search");
    @packages = (
                 @pkgsrc_tex,               "pkgin",
                 "sysupgrade",              "gsed",
                 "patch",                   "bash",
                 "autoconf",                "autoconf-archive",
                 "automake",                "pkgconf",
                 "gcc14",                   "clang",
                 "gmake",                   "meson",
                 "git",                     "subversion",
                 "libxml2",                 "gettext-tools",
                 "glib2",                   "json-glib",
                 "sqlite3",                 "gsl",
                 "libgtop",                 "gtk3+",
                 "gtk4",                    "glfw",
                 "SDL2",                    "SDL3",
                 "liberation-ttf",          "glew",
                 "mpich",                   "xfce4",
                 "xfce4-cpugraph-plugin",   "xfce4-netload-plugin",
                 "xfce4-systemload-plugin", "xfce4-weather-plugin",
                 "xfce4-xkb-plugin",        "xfce4-screenshooter",
                 "vim-gtk3",                "nedit",
                 "gindent",                 "p5-Perl-Tidy",
                 "galculator",              "gnuplot",
                 "maxima",                  "ddd",
                 "meld",                    "graphviz",
                 "evince",                  "doxygen",
                 "wget",                    "firefox-esr",
                 "thunderbird",             "ImageMagick",
                 "gimp",                    "mpv",
                 "libreoffice",             "spamassassin"
                );
    virt(vbox => "xf86-video-vboxvideo");
}
elsif ($os eq "OpenBSD")
{
    @install = ("pkg_add");
    @update  = ("syspatch;", "pkg_add", "-u");
    @upgrade = ("sysupgrade");
    @find    = ("pkg_info", "-aQ");
    @packages = (
                 "gsed",                     "gpatch",
                 "bash",                     "autoconf",
                 "autoconf-archive",         "automake",
                 "pkgconf",                  "gcc",
                 "llvm",                     "gmake",
                 "meson",                    "git",
                 "subversion",               "libxml",
                 "gettext-tools",            "glib2",
                 "json-glib",                "sqlite3",
                 "gsl",                      "libgtop2",
                 "gtk+3",                    "gtk+4",
                 "glfw",                     "sdl2",
                 "liberation-fonts",         "glew",
                 "vulkan-headers",           "vulkan-loader",
                 "vulkan-validation-layers", "glslang",
                 "openmpi",                  "xfce",
                 "xfce4-cpugraph",           "xfce4-netload",
                 "xfce4-systemload",         "xfce4-weather",
                 "xfce4-xkb",                "xfce4-pulseaudio",
                 "xfce4-screenshooter",      "vim",
                 "nedit",                    "gindent",
                 "perltidy",                 "galculator",
                 "maxima",                   "ddd",
                 "valgrind",                 "meld",
                 "texlive_texmf-full",       "graphviz",
                 "evince",                   "doxygen",
                 "wget",                     "firefox-esr-i18n-es-ES",
                 "thunderbird-i18n-es-ES",   "ImageMagick",
                 "gimp",                     "mpv",
                 "libreoffice-i18n-es",      "milter-spamd"
                );
    virt();
}
elsif ($os eq "DragonFly")
{
    @install = ("pkg", "install");
    @clean   = ("pkg", "autoremove;", "pkg", "clean", "-a");
    @update  = ("pkg", "update;",     "pkg", "upgrade");
    @find    = ("pkg", "search");
    @packages = (
                 @freebsd_base, "gcc12", "llvm16", "xf86-input-keyboard",
                 "xf86-input-mouse"
                );
    virt();
}
elsif ($os eq "SunOS")
{
    my $pkg      = "/var/pkg/publisher/openindiana.org/file/*;";
    my $boot_url = "https://smartos.org";
    @install = ("pkg", "install");
    @clean = (
              "rm", "-rf", $pkg, "/opt/local/bin/pkgin", "-y", "autoremove;",
              "/opt/local/bin/pkgin", "-y", "clean;", "beadm", "list", "-a"
             );
    @update = (
               "pkg", "update;", "/opt/local/bin/pkgin", "-y", "update;",
               "/opt/local/bin/pkgin", "-y", "full-upgrade"
              );
    @find = ("pkg", "search");
    system("pkg", "install", "mate_install") if (!(-x "/usr/bin/mate-session"));
    @packages = (
                 "gnu-patch",                       "gnu-sed",
                 "autoconf",                        "autoconf-archive",
                 "automake",                        "pkg-config",
                 "gcc-15",                          "developer/clang-21",
                 "gnu-make",                        "developer/build/meson",
                 "ninja",                           "git",
                 "developer/versioning/subversion", "gettext",
                 "json-glib",                       "gsl",
                 "library/mpich/gcc",               "gtk3",
                 "gtk4",                            "libglew",
                 "sdl2",                            "sdl3",
                 "system/font/truetype/liberation", "valgrind",
                 "gnome-fonts",                     "mate_install",
                 "gvim",                            "gnu-indent",
                 "perl-tidy",                       "gnuplot",
                 "meld",                            "evince",
                 "doxygen",                         "wget",
                 "firefox",                         "thunderbird",
                 "imagemagick",                     "gimp",
                 "gnumeric",                        "libreoffice"
                );
    @preinstall = (
        "if [ ! -x /opt/local/bin/pkgin ]; then",
        "BOOT_TAR=\$(curl -fsSL $boot_url/ | sed -n 's/.*\\(bootstrap-trunk-x86_64-[0-9][0-9]*\\.tar\\.gz\\).*/\\1/p' | sort -u | tail -n 1) &&",
        "curl -fSL \"$boot_url/\$BOOT_TAR\" -o \"/tmp/\$BOOT_TAR\" &&",
        "gzcat \"/tmp/\$BOOT_TAR\" | (cd / && tar -xpf -) &&",
        "rm -f \"/tmp/\$BOOT_TAR\";",
        "fi"
    );
    @postinstall = (
                    "export PATH=/opt/local/sbin:/opt/local/bin:\$PATH;",
                    "/opt/local/bin/pkgin -y update;",
                    "/opt/local/bin/pkgin -y install @pkgsrc_tex"
                   );
    print "To permanently add pkgsrc to your user PATH on OpenIndiana, run:\n";
    print
      "  echo 'export PATH=\"/opt/local/sbin:/opt/local/bin:\$PATH\"' >> ~/.profile\n";
    print
      "  echo 'export PATH=\"/opt/local/sbin:/opt/local/bin:\$PATH\"' >> ~/.bashrc\n";
}
elsif ($os eq "GNU")
{
    system("apt", "install", "aptitude") if (!(-x "/usr/bin/aptitude"));
    @install = ("apt", "install");
    @clean   = ("apt", "autoremove", "--purge;", "apt", "clean");
    @update  = ("apt", "update");
    @upgrade = ("apt", "upgrade");
    @find    = ("apt", "search");
    @packages = (
                 @apt_base,                 "g++",
                 "gfortran",                "make",
                 "xserver-xorg-input-kbd",  "xserver-xorg-input-mouse",
                 "xserver-xorg-video-vesa", "xorg",
                 "icewm",                   "nedit"
                );
    virt();
}
elsif ($os eq "Haiku")
{
    @install = ("pkgman", "install");
    @update  = ("pkgman", "full-sync");
    @find    = ("pkgman", "search");
    @packages = (
                 "patch",               "autoconf",
                 "autoconf_archive",    "automake",
                 "pkgconfig",           "gcc",
                 "gcc_fortran",         "llvm23_clang",
                 "make",                "meson",
                 "git",                 "subversion",
                 "libxml2_devel",       "glib2_devel",
                 "json_glib_devel",     "gettext",
                 "sqlite_devel",        "gsl_devel",
                 "gtk3_devel",          "gtk4_devel",
                 "glfw_devel",          "libsdl2_devel",
                 "libsdl3_devel",       "glew_devel",
                 "vulkan_devel",        "glslang",
                 "vim",                 "indent",
                 "gnuplot",             "tk",
                 "sbcl",                "maxima",
                 "gdb",                 "texlive",
                 "texlive_latexextra",  "texlive_luatex",
                 "texlive_publishers",  "texlive_fontsrecommended",
                 "texlive_langspanish", "texlive_langfrench",
                 "texlive_langenglish", "texlive_langitalian",
                 "texlive_pstricks",    "graphviz",
                 "texlive_binextra",    "doxygen",
                 "wget",                "imagemagick",
                 "gimp",                "epiphany"
                );
}
elsif ($os eq "Redox")
{
    @install = ("pkg", "install");
    @update  = ("pkg", "update");
    @find    = ("pkg", "search");
    @packages = (
                 "sed",      "patch", "pkg-conf", "autoconf",
                 "automake", "cmake", "gcc13",    "llvm21",
                 "gnu-make", "git",   "curl",     "libxml2",
                 "gettext",  "glib",  "sqlite3",  "cairo",
                 "pango",    "gtk3",  "sdl2",     "mesa",
                 "vim"
                );
}
elsif ($os eq "Darwin")
{
    @install = ("sudo", "port", "install");
    @clean = (
              "sudo", "port", "uninstall", "inactive;",
              "sudo", "port", "uninstall", "leaves;",
              "sudo", "port", "clean",     "--all",
              "all"
             );
    @update  = ("sudo", "port", "selfupdate");
    @upgrade = ("sudo", "port", "upgrade", "outdated");
    @find    = ("port", "search");
    @packages = (
                 "gsed",        "gpatch",
                 "autoconf",    "autoconf-archive",
                 "automake",    "pkgconfig",
                 "gcc15",       "clang-23",
                 "gmake",       "meson",
                 "git",         "subversion",
                 "libxml2",     "gettext",
                 "glib2",       "json-glib",
                 "sqlite3",     "gsl",
                 "libgtop",     "mpich",
                 "xorg-server", "gtk3",
                 "gtk4",        "mesa",
                 "glfw",        "libsdl2",
                 "SDL3",        "glew",
                 "glslang",     "liberation-fonts",
                 "MacVim",      "nedit",
                 "gindent",     "p5-perl-tidy",
                 "meld",        "maxima",
                 "ddd",         "graphviz",
                 "texlive",     "texlive-pstricks",
                 "latexdiff",   "evince",
                 "doxygen",     "wget",
                 "ImageMagick", "gimp",
                 "mpv",         "libreoffice"
                );
}
elsif ($os =~ /^UCRT64/)
{
    @install = ("pacman", "-S");
    @clean   = ("pacman", "-Rs", "\$(pacman", "-Qdtq);", "pacman", "-Scc");
    @update  = ("pacman", "-Syu");
    @find    = ("pacman", "-Ss");
    my $mingw = "ucrt64/mingw-w64-ucrt-x86_64-";
    @packages = (
                 "zip",
                 "xz",
                 "tar",
                 "unzip",
                 "patch",
                 "autoconf",
                 "autoconf-archive",
                 "automake",
                 "make",
                 $mingw . "gcc",
                 $mingw . "gcc-fortran",
                 $mingw . "clang",
                 "pkgconf",
                 $mingw . "meson",
                 "git",
                 "subversion",
                 $mingw . "libxml2",
                 $mingw . "glib2",
                 $mingw . "json-glib",
                 $mingw . "sqlite3",
                 $mingw . "gsl",
                 $mingw . "gettext",
                 $mingw . "gtk3",
                 $mingw . "gtk4",
                 $mingw . "glfw",
                 $mingw . "SDL2",
                 $mingw . "sdl3",
                 $mingw . "ttf-dejavu",
                 $mingw . "glew",
                 $mingw . "vulkan-loader",
                 $mingw . "vulkan-headers",
                 $mingw . "vulkan-validation-layers",
                 $mingw . "glslang",
                 "vim",
                 $mingw . "indent",
                 $mingw . "gnuplot",
                 $mingw . "gdb",
                 $mingw . "meld3",
                 $mingw . "texlive-core",
                 $mingw . "texlive-luatex",
                 $mingw . "texlive-latex-extra",
                 $mingw . "texlive-fonts-recommended",
                 $mingw . "texlive-fonts-extra",
                 $mingw . "texlive-publishers",
                 $mingw . "texlive-pstricks",
                 $mingw . "texlive-lang-spanish",
                 $mingw . "texlive-lang-french",
                 $mingw . "texlive-lang-english",
                 $mingw . "texlive-lang-italian",
                 $mingw . "graphviz",
                 $mingw . "texlive-extra-utils",
                 $mingw . "evince",
                 "doxygen",
                 "wget",
                 $mingw . "imagemagick",
                 $mingw . "gimp"
                );
}
else
{
    print "Unsupported operative system\n";
}

if (@install)
{
    my @lines;
    push @lines, "@preinstall" if (@preinstall);
    push @lines, "@install @packages";
    push @lines, "@postinstall" if (@postinstall);
    write_script("install.sh", @lines);
}
write_script("clean.sh",   "@clean")        if (@clean);
write_script("update.sh",  "@update")       if (@update);
write_script("upgrade.sh", "@upgrade")      if (@upgrade);
write_script("find.sh",    "@find \"\$@\"") if (@find);

sub virt
{
    my (%args) = @_;
    my $vw_pkg = $args{pkg} || "virt-what";
    my $has_vw = grep { -x "$_/virt-what" }
      qw(/usr/bin /usr/sbin /usr/local/bin /usr/local/sbin /usr/pkg/sbin);
    system(@install, $vw_pkg) if (!$has_vw);
    my $vm = `virt-what`;
    chomp($vm);
    print "Mach=$vm\n";
    if ($vm eq "virtualbox" && $args{vbox})
    {
        push @packages, ref($args{vbox}) ? @{$args{vbox}} : $args{vbox};
    }
    elsif ($vm eq "kvm" && $args{kvm})
    {
        push @packages, ref($args{kvm}) ? @{$args{kvm}} : $args{kvm};
    }
    return $vm;
}

sub write_script
{
    my ($filename, @lines) = @_;
    open(my $fh, ">", $filename) or die "Cannot create $filename: $!";
    print $fh "#!/bin/sh\n";
    print $fh "$_\n" for @lines;
    close($fh);
    chmod 0755, $filename or warn "Cannot set permissions on $filename: $!";
}
