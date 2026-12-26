# Instalación histórica de asusctl desde el código fuente

Esta página documenta el método que usé para compilar e instalar `asusctl` en Ubuntu 26.04 LTS antes de que la documentación oficial publicara un procedimiento específico para Ubuntu. Es una nota de experiencia personal, no una guía vigente ni una garantía de compatibilidad con otras versiones, equipos o revisiones del proyecto.

Actualmente, la [guía oficial de instalación para Ubuntu](https://opengamingcollective.github.io/asusctl/distributions/ubuntu.html) describe otro método, basado en Homebrew, y señala qué versión de Ubuntu admite. Si vas a instalarlo hoy, sigue esa guía en lugar de copiar estos pasos históricos.

## 1. Instalar las dependencias de compilación

Estos son los paquetes que instalé en ese momento. La disponibilidad y los nombres pueden cambiar entre versiones de Ubuntu:

```bash
sudo apt update
sudo apt install \
  git make gcc pkg-config openssl libasound2-dev cmake \
  build-essential python3 libfreetype6-dev libexpat1-dev \
  libxcb-composite0-dev libssl-dev libx11-dev libfontconfig1-dev \
  curl libclang-dev libudev-dev libseat-dev libinput-dev \
  libxkbcommon-dev libgbm-dev gettext
```

## 2. Instalar Rust

Usé **una** de estas dos alternativas, no ambas.

### Desde los paquetes de Ubuntu

```bash
sudo apt install rustc cargo
```

### Con rustup

La instalación mediante rustup puede proporcionar una versión de Rust distinta de la que ofrece APT. El instalador descarga y ejecuta un script; usa el origen oficial y revisa las instrucciones actuales de Rust antes de continuar:

```bash
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
. "$HOME/.cargo/env"
```

Comprueba qué herramientas quedaron disponibles:

```bash
rustc --version
cargo --version
```

## 3. Obtener, compilar e instalar el código

Cloné el repositorio oficial y ejecuté sus objetivos de compilación e instalación:

```bash
cd "$HOME"
git clone https://github.com/OpenGamingCollective/asusctl.git
cd asusctl
make
sudo make install
```

El comando clona la rama predeterminada, cuyo contenido puede cambiar. Por eso, estos pasos no identifican por sí solos una versión reproducible. Para registrar exactamente qué compilaste, anota el resultado de:

```bash
git rev-parse HEAD
rustc --version
cargo --version
```

`sudo make install` ejecuta las reglas de instalación definidas por la revisión clonada. Los archivos que instala y sus rutas dependen de esa revisión; no asumas que instala el centro gráfico ROG Control Center ni que coincide con el método oficial actual.

## 4. Activar y comprobar los servicios

En mi procedimiento activé los servicios de sistema:

```bash
sudo systemctl daemon-reload
sudo systemctl enable --now asusd.service
sudo systemctl enable --now asus-shutdown.service
```

Comprobé el servicio y la comunicación con `asusctl`:

```bash
systemctl is-active asusd.service
asusctl info
```

La unidad `asusd-user.service` depende de la versión y del método de instalación. En la instalación que documenté, el comando para activarla ya no era necesario; no lo agregues como paso universal. La guía oficial actual puede incluir pasos distintos para las unidades de usuario, así que consulta la documentación que corresponda a tu instalación. Para investigar un error del servicio:

```bash
sudo journalctl -b -u asusd
```

## 5. Perfiles de energía y `power-profiles-daemon`

`asusd` y `power-profiles-daemon` pueden competir por el control de los perfiles de energía. En mi instalación desactivé el servicio externo para dejar que `asusd` los gestionara:

```bash
sudo systemctl disable --now power-profiles-daemon.service
```

No es necesario enmascarar el servicio como parte de este procedimiento. `mask` impide que otros servicios lo inicien; no es simplemente una forma de ocultarlo.

La documentación oficial actual presenta dos alternativas: dejar que `asusd` gestione los perfiles y desactivar `power-profiles-daemon`, o mantener el servicio externo y desactivar las opciones de gestión de perfiles correspondientes en la configuración de `asusd`. Revisa la sección [Power profiles de la guía oficial para Ubuntu](https://opengamingcollective.github.io/asusctl/distributions/ubuntu.html#power-profiles) antes de cambiar esta configuración.

## ¿Puedo borrar la carpeta clonada?

La carpeta `"$HOME/asusctl"` contiene el código fuente de trabajo. Si la instalación terminó correctamente y no necesitas volver a compilar, conservarla no suele ser necesario para ejecutar los componentes instalados. Borrarla no equivale a desinstalar `asusctl`, pero tampoco garantiza que todos los archivos instalados sigan funcionando: eso depende de las reglas de instalación de la revisión usada.

Conservar la carpeta puede facilitar la inspección o una futura compilación, pero no actualiza el programa por sí sola. Antes de borrar el árbol o intentar actualizar, consulta las instrucciones de la versión instalada y guarda el identificador de revisión (`git rev-parse HEAD`). No asumas que `git pull`, `make` y `sudo make install` son un procedimiento seguro de actualización o desinstalación.
