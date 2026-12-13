# Poemwc

Dotfiles para **labwc**: escritorio infinito, Waybar, pywal y una estética rectangular sin bordes redondeados. Pensado para funcionar en Alpine, Arch, Debian/Ubuntu, Fedora/RHEL, Void, openSUSE, Gentoo, Exherbo, Chimera, Artix, NixOS, familia BSD (FreeBSD, OpenBSD, NetBSD, GhostBSD, DragonFly BSD) y **OpenIndiana / illumos**, junto con todas sus distribuciones derivadas, mediante un único instalador.

**Repositorio:** https://github.com/mauriiciio203/dotfiles-labwc

## Características

* Labwc con `gap` 24, `cornerRadius` 0 y tema `sin-bordes`.
* Waybar inferior con batería, usuario, coordenadas del lienzo, hora y workspaces 1-4 mediante `ext/workspaces` (`ext-workspace-v1`). Solo dos divisorias verticales y doble línea concéntrica.
* `labwc-infinite`: lienzo desplazable, zoom real de cámara (`scale` + `pan`) con `Super + rueda`, pellizco de dos dedos y `Super + Shift + H` para volver a `1.0x` conservando las coordenadas lógicas.
* Coordenadas del lienzo en tiempo real (`[x0 y0]`) sin depender de la ventana activa.
* Paleta en vivo con pywal/pywal16: fondo, Waybar, fuzzel y bordes de labwc se actualizan sin mover ventanas flotantes ni pestañas de `foot`.
* Modo **vivid**: la misma paleta de pywal que `original`, con los roles de marco e interior intercambiados (el fondo pasa a los marcos y `color4` al interior). No se extraen colores nuevos.
* Menús de red y Bluetooth integrados con `nmtui`, `nmcli` y `bluetoothctl`.
* Fuentes Xanh Mono Italic, EB Garamond y opción **System Default**.
* Poema original instalado en `~/.local/share/poemwc/poem.txt` y comando `poem` (`fuzzel` por defecto, `--term`, `--nano`).
* Sin sistema de notificaciones (mako eliminado): acciones limpias sin prompts.

## Instalación

```sh
curl -fsSL https://raw.githubusercontent.com/mauriiciio203/dotfiles-labwc/main/install.sh | sh
```

Opciones útiles:

```sh
sh install.sh --check              # valida scripts, XML y Rust
sh install.sh --dry-run            # muestra el plan sin cambios
sh install.sh --no-deps --no-system
sh install.sh --with-infinite      # solo dotfiles + labwc-infinite
sh install.sh --without-infinite   # solo dotfiles, sin labwc-infinite
sh install.sh --enable-network     # fuerza arranque de NetworkManager
sh install.sh --restore ID         # restaura dotfiles de backup
sh install.sh --restore-net ID     # restaura configuración de red
```

El instalador detecta `$USER`, `$HOME`, el gestor de paquetes (`apk`, `pacman`, `apt`, `dnf`, `xbps`, `zypper`, `emerge`, `cave`, `pkg`, `pkg_add`, `pkgin`...), el init (`systemd`, `openrc`, `runit`, `s6`, `dinit`, `bsd`, `smf`) y el elevador disponible (`sudo`, `doas`, `pkexec`, `su` o root directo). Antes de tocar nada guarda un backup reversible en `~/.local/state/poemwc/backups`. Si `cava` o `pfetch` no están en los repositorios, se compilan, descargan desde Git o se omiten de forma segura como opcionales.

En Alpine, si falta el repositorio `community`, se avisa e intenta añadirlo antes de instalar las dependencias.

### Distribuciones y sistemas soportados (script `curl` / instalador)

El instalador detecta automáticamente tanto las distribuciones base como sus derivadas mediante `/etc/os-release` (`ID` e `ID_LIKE`) y el gestor de paquetes disponible:

| Familia / Base | Distribuciones y derivadas compatibles | Gestor de paquetes | Init / Servicios |
| --- | --- | --- | --- |
| **Arch Linux** | Arch Linux, Artix Linux, CachyOS, EndeavourOS, Manjaro, Garuda Linux, ArcoLinux, Mabox, RebornOS, AxOS, Parch Linux, BlendOS, SteamOS (modo mutable), BlackArch | `pacman` | `systemd`, `openrc`, `runit`, `s6`, `dinit` |
| **Alpine / musl** | Alpine Linux, postmarketOS, Chimera Linux | `apk` | `openrc`, `dinit` |
| **Debian / Ubuntu** | Debian, Ubuntu, Linux Mint, LMDE, Pop!\_OS, Zorin OS, elementary OS, MX Linux, antiX, Kali Linux, Parrot OS, KDE neon, Peppermint OS, SparkyLinux, Devuan, Trisquel, PureOS, Bodhi Linux, Deepin, Nitrux, Tuxedo OS, Rhino Linux, BunsenLabs, CrunchBang++ | `apt` | `systemd`, `sysvinit` / `openrc` |
| **Fedora / RHEL** | Fedora (Workstation, Server, Sway/Wayland spins), Nobara, Ultramarine Linux, Red Hat Enterprise Linux (RHEL), CentOS Stream, AlmaLinux, Rocky Linux, Oracle Linux, EuroLinux, Springdale, ClearOS, Bazzite / Fedora Atomic (vía toolbox/rpm-ostree) | `dnf` / `yum` | `systemd` |
| **Void Linux** | Void Linux (glibc y musl), AgarimOS, Project Trident (legacy) | `xbps` | `runit` |
| **openSUSE / SUSE** | openSUSE Tumbleweed, openSUSE Leap, openSUSE Slowroll, SUSE Linux Enterprise (SLED/SLES), GeckoLinux, Regata OS | `zypper` | `systemd` |
| **Gentoo** | Gentoo Linux, Calculate Linux, Funtoo, Sabayon / MocaccinoOS, Redcore Linux, Pentoo | `emerge` | `openrc`, `systemd` |
| **Exherbo** | Exherbo Linux | `cave` | `systemd` |
| **NixOS** | NixOS (y sistemas con gestor Nix) | `nix` | `systemd` (configuración declarativa) |
| **FreeBSD** | FreeBSD, GhostBSD, MidnightBSD, NomadBSD, HardenedBSD, HelloSystem | `pkg` | `bsd` (`rc.d`) |
| **OpenBSD** | OpenBSD, FuguIta | `pkg_add` | `bsd` (`rc.d`) |
| **NetBSD** | NetBSD | `pkgin` | `bsd` (`rc.d`) |
| **DragonFly BSD** | DragonFly BSD | `pkg` | `bsd` (`rc.d`) |
| **illumos / Solaris** | OpenIndiana, OmniOS, Tribblix, SmartOS, XStreamOS | `pkg` | `SMF` (`svcadm`/`svcs`) |

> **Nota**: En NixOS los paquetes deben declararse en `configuration.nix` o `home-manager`; el instalador coloca los archivos de configuración y scripts de usuario sin alterar el almacén inmutable `/nix/store`.

## Instalación manual (paso a paso)

Si prefieres no usar el instalador o necesitas control total:

### 1. Obtener los archivos

```sh
# Opción A: Clonar con git
git clone https://github.com/mauriiciio203/dotfiles-labwc.git ~/dotfiles-labwc
cd ~/dotfiles-labwc

# Opción B: Descargar tarball (sin git)
curl -fL -o poemwc.tar.gz \
  https://codeload.github.com/mauriiciio203/dotfiles-labwc/tar.gz/refs/heads/main
tar -xzf poemwc.tar.gz
cd dotfiles-labwc-main
```

### 2. Instalar dependencias del sistema

**Arch / Artix / CachyOS / EndeavourOS / Manjaro / Garuda:**

```sh
sudo pacman -S --needed labwc waybar foot fuzzel swaybg fzf chafa imagemagick \
  psmisc fontconfig libnotify python python-pip pipewire pipewire-audio \
  pipewire-pulse pipewire-alsa wireplumber alsa-utils grim slurp wl-clipboard \
  xdg-desktop-portal xdg-desktop-portal-wlr xdg-utils dbus htop cava fastfetch \
  networkmanager polkit util-linux procps-ng iproute2 libxml2 brightnessctl \
  wlr-randr bluez bluez-utils xorg-xwayland git curl base-devel rust
```

**Alpine / postmarketOS / Chimera:**

```sh
doas apk add labwc waybar foot fuzzel swaybg fzf chafa imagemagick psmisc \
  fontconfig libnotify python3 py3-pip pipewire wireplumber pipewire-pulse \
  pipewire-alsa alsa-utils grim slurp wl-clipboard xdg-desktop-portal \
  xdg-desktop-portal-wlr xdg-utils dbus dbus-x11 htop cava fastfetch \
  git curl ca-certificates cargo rust build-base networkmanager \
  networkmanager-cli networkmanager-tui networkmanager-wifi dbus-openrc \
  seatd seatd-openrc util-linux procps-ng libxml2-utils iproute2 \
  brightnessctl wlr-randr bluez bluez-openrc xwayland
```

**Debian / Ubuntu / Linux Mint / Pop!\_OS / MX / Kali / Devuan:**

```sh
sudo apt update && sudo apt install -y labwc waybar foot fuzzel swaybg fzf \
  chafa imagemagick psmisc fontconfig libnotify-bin python3 python3-pip \
  pipewire wireplumber pipewire-pulse pipewire-audio alsa-utils grim slurp \
  wl-clipboard xdg-desktop-portal xdg-desktop-portal-wlr xdg-utils dbus \
  dbus-x11 htop cava fastfetch network-manager policykit-1 polkitd rtkit \
  util-linux procps iproute2 libxml2-utils brightnessctl wlr-randr bluez \
  xwayland git curl ca-certificates cargo rustc build-essential
```

**Fedora / Nobara / Ultramarine / RHEL / AlmaLinux / Rocky / CentOS:**

```sh
sudo dnf install -y labwc waybar foot fuzzel swaybg fzf chafa ImageMagick \
  psmisc fontconfig libnotify python3 python3-pip pipewire wireplumber \
  pipewire-pulseaudio alsa-utils grim slurp wl-clipboard \
  xdg-desktop-portal xdg-desktop-portal-wlr xdg-utils dbus-daemon dbus-tools \
  htop cava fastfetch NetworkManager polkit rtkit util-linux procps-ng \
  iproute2 libxml2 brightnessctl wlr-randr bluez xwayland git curl \
  ca-certificates cargo rust gcc gcc-c++ make
```

**Void / AgarimOS:**

```sh
sudo xbps-install -S labwc Waybar foot fuzzel swaybg fzf chafa ImageMagick \
  psmisc fontconfig libnotify python3 python3-pip pipewire wireplumber \
  alsa-pipewire alsa-utils grim slurp wl-clipboard xdg-desktop-portal \
  xdg-desktop-portal-wlr xdg-utils dbus dbus-x11 htop cava fastfetch \
  NetworkManager polkit rtkit util-linux procps-ng iproute2 libxml2 \
  brightnessctl wlr-randr bluez seatd xorg-server-xwayland git curl \
  ca-certificates rust cargo base-devel
```

**openSUSE (Tumbleweed / Leap / Slowroll) / GeckoLinux:**

```sh
sudo zypper install labwc waybar foot fuzzel swaybg fzf chafa ImageMagick \
  psmisc fontconfig libnotify-tools python3 python3-pip pipewire wireplumber \
  pipewire-pulseaudio alsa-utils grim slurp wl-clipboard \
  xdg-desktop-portal xdg-desktop-portal-wlr xdg-utils dbus-1 dbus-1-x11 \
  htop cava fastfetch git curl ca-certificates rust cargo gcc make \
  NetworkManager polkit util-linux procps iproute2 libxml2-tools \
  brightnessctl wlr-randr bluez xwayland
```

**Gentoo / Calculate / Funtoo / Redcore:**

```sh
sudo emerge -av gui-wm/labwc gui-apps/waybar gui-apps/foot gui-apps/fuzzel \
  gui-apps/swaybg app-misc/fzf media-gfx/chafa media-gfx/imagemagick \
  sys-apps/psmisc media-libs/fontconfig x11-libs/libnotify dev-lang/python \
  dev-python/pip media-video/pipewire media-video/wireplumber \
  media-sound/alsa-utils gui-apps/grim gui-apps/slurp \
  x11-misc/xdg-desktop-portal x11-misc/xdg-desktop-portal-wlr sys-apps/dbus \
  sys-process/htop media-sound/cava app-misc/fastfetch dev-vcs/git \
  net-misc/curl app-misc/ca-certificates dev-lang/rust sys-devel/gcc \
  net-misc/networkmanager sys-auth/polkit sys-apps/util-linux sys-process/procps \
  sys-apps/iproute2 dev-libs/libxml2 app-misc/brightnessctl gui-apps/wlr-randr \
  net-wireless/bluez sys-auth/seatd x11-base/xwayland
```

**FreeBSD / GhostBSD / NomadBSD:**

```sh
doas pkg install labwc waybar foot fuzzel swaybg fzf chafa ImageMagick7 \
  psmisc fontconfig libnotify python3 pipewire wireplumber alsa-utils \
  grim slurp xdg-desktop-portal xdg-desktop-portal-wlr dbus htop cava \
  fastfetch git curl ca_root_nss rust cargo gmake pkgconf networkmgr polkit \
  libxml2 brightnessctl wlr-randr seatd
```

**OpenBSD / FuguIta:**

```sh
doas pkg_add labwc waybar foot fuzzel swaybg fzf chafa ImageMagick \
  psmisc fontconfig libnotify python%3.12 py3-pip dbus htop cava fastfetch \
  git curl rust cargo polkit libxml2 brightnessctl wlr-randr
```

**NetBSD:**

```sh
doas pkgin install labwc waybar foot fuzzel swaybg fzf chafa ImageMagick \
  psmisc fontconfig libnotify python312 py312-pip dbus htop cava fastfetch \
  git curl mozilla-rootcerts rust cargo gcc networkmanager polkit libxml2 \
  brightnessctl wlr-randr
```

**OpenIndiana / OmniOS / Tribblix (illumos):**

```sh
pkg install labwc waybar foot fuzzel swaybg fzf chafa imagemagick psmisc \
  fontconfig libnotify python3 py3-pip pipewire wireplumber pipewire-pulse \
  pipewire-alsa alsa-utils grim slurp wl-clipboard xdg-desktop-portal \
  xdg-desktop-portal-wlr xdg-utils dbus htop cava fastfetch git curl \
  rust cargo gcc make network-manager polkit rtkit util-linux procps \
  iproute2 libxml2 brightnessctl wlr-randr bluez seatd xwayland
# Habilitar servicios SMF:
svcadm enable NetworkManager bluetooth dbus seatd
```

### 3. Compilar labwc-infinite (Rust)

```sh
cd ~/dotfiles-labwc/labwc-infinite
cargo build --release --locked
# El binario queda en target/release/labwc-infinite
```

### 4. Copiar/enlazar configuraciones

```sh
# Desde la raíz del repo (~/dotfiles-labwc o dotfiles-labwc-main)
mkdir -p ~/.config ~/.local/bin ~/.local/share/poemwc

# Configuraciones principales
cp -R .config/labwc .config/waybar .config/wal .config/fuzzel .config/foot \
  .config/fontconfig .config/xdg-desktop-portal ~/.config/

# Scripts y binarios
cp -R .local/bin/* ~/.local/bin/
chmod +x ~/.local/bin/*

# Poema y temas
cp -R share/poemwc ~/.local/share/

# Fuentes (opcional: el instalador las descarga)
mkdir -p ~/.local/share/fonts
# Descargar Xanh Mono Italic y EB Garamond si no están
```

### 5. Configurar permisos y servicios

```sh
# Añadir usuario a grupos necesarios (audio, video, input, seat, realtime)
for g in audio video input seat realtime; do
  getent group "$g" >/dev/null && sudo usermod -aG "$g" "$USER"
done

# Habilitar servicios según tu init
# systemd:
sudo systemctl enable --now NetworkManager bluetooth dbus seatd
# openrc:
sudo rc-update add networkmanager default && sudo rc-update add bluetooth default
sudo rc-service networkmanager start && sudo rc-service bluetooth start
# runit:
sudo ln -s /etc/sv/NetworkManager /var/service/
sudo ln -s /etc/sv/bluetoothd /var/service/
# s6/dinit: según documentación de cada uno
# BSD (FreeBSD/OpenBSD/NetBSD):
#   FreeBSD: sysrc networkmanager_enable=YES bluetoothd_enable=YES dbus_enable=YES
#   OpenBSD: rcctl enable networkmanager bluetoothd messagebus
#   NetBSD: similar a BSD
# OpenIndiana (SMF):
sudo svcadm enable NetworkManager bluetooth dbus seatd
```

### 6. Configurar regla udev para brillo (Linux)

```sh
sudo tee /etc/udev/rules.d/90-poemwc-backlight.rules <<'EOF'
ACTION=="add", SUBSYSTEM=="backlight", RUN+="/bin/chgrp video /sys/class/backlight/%k/brightness", RUN+="/bin/chmod 0660 /sys/class/backlight/%k/brightness"
EOF
sudo udevadm control --reload-rules && sudo udevadm trigger --subsystem-match=backlight
```

### 7. Añadir \~/.local/bin al PATH

```sh
# En ~/.profile o ~/.zprofile:
case ":$PATH:" in *":$HOME/.local/bin:"*) ;; *) PATH="$HOME/.local/bin:$PATH";; esac
export PATH
```

### 8. Iniciar sesión

Cierra sesión y vuelve a entrar seleccionando **labwc** en tu gestor de sesiones (SDDM, GDM, LightDM, ly, greetd, etc.) o ejecuta `labwc` desde un TTY con `dbus-run-session labwc`.

## Atajos

| Atajo | Acción |
| --- | --- |
| `Super + Return` | Terminal `foot` |
| `Super + D` | Lanzador `fuzzel` |
| `Super + W` | Selector de fondo |
| `Super + P` | Selector de paleta (original/vivid) |
| `Super + 1..4` | Cambiar de workspace |
| `Super + Shift + 1..4` | Mover ventana al workspace |
| `Super + N` | Menú de red |
| `Super + Shift + N` | Menú Bluetooth |
| `Super + J` | Activar/desactivar lienzo infinito |
| `Super + H` | Volver al origen del lienzo |
| `Super + rueda` | Zoom real centrado en el puntero |
| `Super + +` / `Super + -` | Zoom in/out |
| `Super + Shift + H` | Volver a `1.0x` |
| `Super + Shift + V` | Restaurar y acomodar ventanas |
| `Super + B` / `Super + Shift + B` | Barra / tipografía |
| `Super + V` | Centrar ventana activa |
| `Super + X` | Rotar ventanas en lienzo infinito |
| `Super + M` | Menú de energía |

## Estructura

```
.config/labwc/        rc.xml, autostart, conf.d, themerc, scripts
.config/waybar/       perfiles larga/pequena, módulos y CSS
.config/wal/          plantillas de color para Waybar, foot, fuzzel y labwc
.local/bin/           poem, poem-exec, bar-*, net-menu, bt-menu, labwc-infinite,
                      vivid-extract, palette-menu, palette-mode
labwc-infinite/       daemon Rust: lienzo, zoom, teclado virtual
share/poemwc/         poema original
install.sh            instalador único multi-distro
```

Los binarios se instalan en `~/.local/bin`; la configuración respeta `XDG_CONFIG_HOME`, `XDG_DATA_HOME`, `XDG_CACHE_HOME` y `XDG_STATE_HOME`.

## Notas

* El zoom usa `wlr-randr` (protocolo `zwlr_output_manager_v1`) y compensa el desplazamiento para mantener fijo el punto bajo el cursor.
* `tema-aplicar --no-reload` (usado por `wallpaper-selector`) aplica el themerc sin SIGHUP: recarga colores sin recolocar ventanas ni disparar reconfigure. Waybar recarga su CSS con `reload_style_on_change`, sin reiniciar el proceso.
* Cambiar wallpaper regenera paleta, barra y tema. No envía `sync` ni `pan` a `labwc-infinite`; el daemon persiste el offset en disco y lo restaura al iniciar, así se conserva el offset del lienzo y la posición de cada ventana tras recargas.
* labwc 0.20 solo dibuja un borde SSD por ventana: Poemwc usa 2 px más el separador del título; la doble línea concéntrica se aplica en Waybar. Fuzzel también admite un único borde.
* `poem-exec` crea un bus D-Bus privado si la sesión no lo trae; así Waybar arranca también desde un TTY o un gestor de sesión mínimo.
* Los respaldos y la restauración son locales y verificables antes de aplicar.
* **Modo vivid**: `vivid-extract` toma el `colors.json` de pywal y reparte los roles: marcos y bordes usan el color de fondo; terminal, barra y menús usan `color4`. El texto se elige entre los colores de la misma paleta por contraste. En la tabla ANSI, 0<->4 y 8<->12 se intercambian. Solo requiere `python3`.
* **Workspaces en Waybar**: `ext/workspaces` muestra los workspaces 1-4. El activo usa `@wal_alt` (color de acento) a plena opacidad y negrita; los inactivos quedan atenuados. Los números no llevan recuadros, cajas ni bordes.

## Licencia

MIT.