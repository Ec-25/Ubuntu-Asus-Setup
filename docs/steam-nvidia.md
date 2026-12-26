# Steam y bibliotecas NVIDIA de 32 bits

Steam y algunos juegos pueden necesitar bibliotecas de 32 bits. Si usas el controlador propietario de NVIDIA, las bibliotecas deben corresponder al controlador instalado. Evita copiar nombres de paquetes o versiones de una guía antigua.

Comprueba el controlador y qué recomienda Ubuntu:

```bash
nvidia-smi
ubuntu-drivers devices
```

Si `nvidia-smi` no está disponible o muestra un error, sigue primero la [guía oficial de Ubuntu para instalar controladores NVIDIA](https://ubuntu.com/server/docs/nvidia-drivers-installation). No instales un controlador de otra fuente sin comprobar antes la compatibilidad con tu versión de Ubuntu.

Si una aplicación requiere bibliotecas de 32 bits, habilita la arquitectura `i386` y actualiza los índices:

```bash
sudo dpkg --add-architecture i386
sudo apt update
```

Instala el paquete de 32 bits que corresponda exactamente al controlador instalado. El nombre suele tener la forma `libnvidia-gl-VERSION:i386`, pero el nombre y la disponibilidad dependen de la versión de Ubuntu y del método con el que instalaste el controlador. Comprueba el paquete antes de instalarlo:

```bash
apt-cache policy libnvidia-gl-VERSION:i386
```

Reemplaza `VERSION` por la versión correspondiente; no copies literalmente el ejemplo. Para instalar Steam, consulta las instrucciones oficiales de Steam y las recomendaciones de Ubuntu para tu versión del sistema.
