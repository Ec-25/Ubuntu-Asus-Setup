# Toolbox y contenedores de desarrollo

[Toolbox](https://containertoolbx.org/) usa Podman para crear un entorno de desarrollo aislado de los paquetes del sistema anfitrión. No es una frontera de seguridad: el contenedor puede compartir el directorio personal y otros recursos del usuario.

En Ubuntu, `podman-toolbox` se distribuye desde el repositorio **Universe**. Comprueba que esté disponible para la versión instalada:

```bash
apt-cache policy podman-toolbox
```

Si aparece un candidato, instala el paquete:

```bash
sudo apt update
sudo apt install podman-toolbox
```

Si no aparece ningún candidato, comprueba que el repositorio Universe esté habilitado y consulta la disponibilidad del paquete para tu versión de Ubuntu. No añadas repositorios de terceros solo para seguir esta guía.

Comprueba las herramientas y crea un contenedor:

```bash
toolbox --version
podman --version
toolbox create
toolbox list
toolbox enter NOMBRE_DEL_CONTENEDOR
```

Reemplaza `NOMBRE_DEL_CONTENEDOR` por el nombre que muestre `toolbox list`. Dentro del contenedor, instala las dependencias con el gestor de paquetes de la distribución de la imagen. Comprueba qué imagen se creó: no necesariamente coincide con la versión de Ubuntu del anfitrión.

Para detener el contenedor:

```bash
podman stop NOMBRE_DEL_CONTENEDOR
```

Antes de eliminarlo, confirma que no contiene datos que quieras conservar y consulta `toolbox rm --help`. Evita cambiar la contraseña del usuario del contenedor si no tienes una necesidad concreta.
