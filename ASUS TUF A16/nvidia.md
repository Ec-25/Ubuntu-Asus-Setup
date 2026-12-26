# NVIDIA y suspensión

## Comprobar la GPU

```bash
nvidia-smi
switcherooctl list
```

Si `nvidia-smi` no está disponible o informa un error, comprueba qué controlador recomienda Ubuntu para la versión instalada con `ubuntu-drivers devices` y consulta la [guía oficial de Ubuntu para controladores NVIDIA](https://ubuntu.com/server/docs/nvidia-drivers-installation). No instales una versión fija tomada de notas antiguas.

## Comprobar el modo de suspensión

En el equipo documentado se observó el modo `s2idle`; eso no demuestra qué modos ofrece otro BIOS o una versión diferente del sistema. Consulta los modos disponibles:

```bash
cat /sys/power/mem_sleep
```

El modo activo aparece entre corchetes. No fuerces un modo que no figure en la lista. La disponibilidad de `deep`/S3 depende del firmware y la plataforma: no hay base para afirmar que sea compatible con este portátil ni que resuelva los problemas de suspensión.

## Si falla la suspensión o la reanudación

Los fallos pueden depender del BIOS, kernel, controlador y carga de la GPU. No existe una solución universal. Como primeros pasos:

1. Instala las actualizaciones de Ubuntu y utiliza el controlador NVIDIA recomendado para esa versión.
2. Si el problema persiste, evita depender de la suspensión hasta diagnosticarlo; apagar el equipo es la alternativa temporal más segura.
3. Después de reproducir el fallo, revisa los mensajes del kernel del arranque anterior:

   ```bash
   journalctl -b -1 -k | grep -Ei 'nvidia|suspend|resume|amdgpu|acpi'
   ```

   Revisa la salida antes de compartirla: puede contener datos del equipo o de la sesión.

El ajuste `NVreg_PreserveVideoMemoryAllocations=1` y los servicios `nvidia-suspend`, `nvidia-hibernate` y `nvidia-resume` forman parte de una configuración específica de gestión de energía de NVIDIA. Esa interfaz se considera experimental y requiere configurar correctamente tanto los servicios como el almacenamiento temporal para la memoria de video. No es una solución genérica para una pantalla negra; consulta la [documentación oficial de NVIDIA sobre gestión de energía](https://download.nvidia.com/XFree86/Linux-x86_64/550.54.14/README/powermanagement.html) y confirma que corresponde a tu versión del controlador antes de aplicarla.
