# Ubuntu: instalación y configuración

Guías y notas prácticas para preparar Ubuntu, instalar algunas herramientas y resolver tareas habituales. El proyecto también reúne observaciones de uso en un ASUS TUF A16 FA607NUG con Windows 11 en arranque dual.

El proyecto busca mantener sus guías al día con la versión más reciente de Ubuntu; no está ligado a una versión LTS específica. La compatibilidad de paquetes y comandos puede variar según la versión, así que comprueba los requisitos vigentes antes de aplicar cada instrucción. Las notas del portátil describen una configuración concreta y no garantizan el mismo resultado en otros equipos.

## Primeros pasos

1. Instala Ubuntu con la [guía oficial de Ubuntu Desktop](https://canonical-ubuntu-desktop-documentation.readthedocs-hosted.com/en/latest/tutorial/install-ubuntu-desktop/).
2. Después de instalar, ejecuta el script de actualización desde la carpeta del proyecto:

   ```bash
   chmod +x auto_ini.sh
   ./auto_ini.sh
   ```

   Ejecútalo con tu usuario habitual, no con `sudo`: el script solicitará privilegios cuando los necesite. Actualiza los índices y los paquetes instalados; **no** instala controladores, dependencias de desarrollo ni herramientas de hipervisores, y tampoco detecta o configura máquinas virtuales.
3. Antes de copiar un comando, revisa sus requisitos y reemplaza los valores de ejemplo, como `UUID_DE_LA_PARTICION`.
4. Haz una copia de seguridad antes de modificar GRUB, `/etc/fstab`, reglas de udev o parámetros de controladores.

La actualización básica del script sirve tanto en una instalación física como en una máquina virtual. Para las herramientas específicas de una VM, consulta [Ubuntu en máquinas virtuales](docs/maquinas-virtuales.md).

## Guías

- [Flatpak y Flathub](docs/flatpak.md)
- [Toolbox y contenedores de desarrollo](docs/toolbox.md)
- [Ubuntu en máquinas virtuales](docs/maquinas-virtuales.md)
- [Steam y bibliotecas NVIDIA de 32 bits](docs/steam-nvidia.md)
- [Hora del sistema y RTC en arranque dual](docs/hora-y-rtc.md)
- [Ocultar una partición del escritorio](docs/ocultar-particion.md)
- [Ocultar el menú de GRUB](docs/grub.md)
- [Notas para ASUS TUF A16 FA607NUG](ASUS%20TUF%20A16/README.md)

## Privacidad

Antes de publicar salidas de terminal o archivos de configuración, elimina nombres de usuario y de equipo, UUID, números de serie, direcciones IP y cualquier otro dato personal. En estas guías se usan valores de ejemplo.

## Licencia

El proyecto se distribuye bajo la licencia MIT. Consulta [LICENSE](LICENSE).
