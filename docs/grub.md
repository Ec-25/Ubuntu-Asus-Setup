# Ocultar el menú de GRUB

Esto oculta el menú de arranque; **no desinstala GRUB**. En un equipo con arranque dual puede hacer más difícil elegir otro sistema operativo o acceder a las opciones de recuperación. Si necesitas seleccionar Windows desde GRUB, no ocultes el menú.

Antes de cambiar la configuración, asegúrate de poder abrir el menú de arranque UEFI y guarda una copia del archivo:

```bash
sudo cp -a /etc/default/grub /etc/default/grub.bak
sudoedit /etc/default/grub
```

Edita las opciones existentes; no agregues líneas duplicadas. Para ocultar el menú con un breve intervalo durante el que se puede solicitar su aparición, configura:

```text
GRUB_TIMEOUT_STYLE=hidden
GRUB_TIMEOUT=3
```

No establezcas `GRUB_DISABLE_OS_PROBER=true` si necesitas que GRUB detecte e incluya otros sistemas operativos. El comportamiento de las teclas para mostrar el menú puede variar entre equipos y firmware; compruébalo antes de depender de ellas.

Aplica los cambios:

```bash
sudo update-grub
```

Si el equipo deja de mostrar un menú necesario, inicia Ubuntu desde el menú UEFI o desde un medio de recuperación y restaura la copia. Conserva un medio de recuperación antes de modificar el arranque.
