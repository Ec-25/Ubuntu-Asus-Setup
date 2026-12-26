# Flatpak y Flathub

Flatpak permite instalar aplicaciones independientemente de los paquetes `.deb` del sistema.

Instala Flatpak:

```bash
sudo apt update
sudo apt install flatpak
```

Añade Flathub, un repositorio de aplicaciones Flatpak:

```bash
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
```

Si las aplicaciones Flatpak no aparecen en el menú, cierra la sesión y vuelve a iniciarla. Antes de instalar una aplicación, comprueba su identificador y sus permisos en [Flathub](https://flathub.org/).

## Tienda gráfica Bazaar

El paquete `bazaar` de APT no es la tienda gráfica Bazaar. Instala la aplicación Flatpak con su identificador de Flathub:

```bash
flatpak install flathub io.github.kolunmi.Bazaar
```

Consulta la [página de Bazaar en Flathub](https://flathub.org/apps/io.github.kolunmi.Bazaar) para ver la información y los requisitos actuales de la aplicación.
