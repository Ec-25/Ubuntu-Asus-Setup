# Ocultar una partición del escritorio

Estos pasos pueden ocultar una partición en el explorador gráfico, pero **no cifran, bloquean ni protegen sus datos**. No sustituyen a BitLocker ni a otra solución de cifrado. Haz una copia de seguridad e identifica correctamente la partición antes de modificar la configuración.

Consulta los sistemas de archivos y UUID:

```bash
lsblk -f
```

En los ejemplos, reemplaza `UUID_DE_LA_PARTICION` por el UUID correcto. Elige **uno** de los métodos siguientes; no hace falta aplicar ambos.

## Método 1: entrada en `/etc/fstab`

Este método configura un punto de montaje manual y evita el montaje automático. Si la partición es NTFS y tu kernel admite el controlador `ntfs3`, puedes usar una entrada como esta:

```text
UUID=UUID_DE_LA_PARTICION /mnt/windows ntfs3 noauto,nofail,x-gvfs-hide 0 0
```

El tipo de sistema de archivos (`ntfs3`) debe coincidir con lo que admite tu sistema. Si no estás seguro, no copies el ejemplo: consulta `lsblk -f` y la documentación de tu versión de Ubuntu.

Haz una copia del archivo, crea el punto de montaje y edita la configuración:

```bash
sudo cp -a /etc/fstab /etc/fstab.bak
sudo mkdir -p /mnt/windows
sudoedit /etc/fstab
```

Después de guardar, comprueba la sintaxis antes de reiniciar:

```bash
sudo findmnt --verify --verbose
```

Para revertir el cambio, elimina únicamente la línea que agregaste a `/etc/fstab` y vuelve a verificar el archivo.

## Método 2: regla de udev para UDisks

Como alternativa, puedes pedirle a UDisks que ignore la partición. Crea una regla local:

```bash
sudoedit /etc/udev/rules.d/99-hide-partition.rules
```

Contenido de ejemplo:

```text
ENV{ID_FS_UUID}=="UUID_DE_LA_PARTICION", ENV{UDISKS_IGNORE}="1"
```

Reemplaza el UUID y recarga las reglas:

```bash
sudo udevadm control --reload
sudo udevadm trigger
```

La regla afecta al UUID indicado y puede impedir que las aplicaciones que usan UDisks muestren la partición. Para revertirla, elimina solo el archivo de regla que creaste y vuelve a cargar las reglas. No borres ni formatees una partición para ocultarla.
