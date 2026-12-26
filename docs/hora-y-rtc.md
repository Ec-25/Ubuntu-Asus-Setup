# Hora del sistema y RTC en arranque dual

Linux normalmente mantiene el reloj de hardware (RTC) en UTC y convierte la hora a la zona horaria configurada. Consulta el estado con:

```bash
timedatectl
```

Para configurar la zona horaria de Córdoba, Argentina:

```bash
sudo timedatectl set-timezone America/Argentina/Cordoba
```

En un equipo con arranque dual, Windows y Linux pueden interpretar el RTC de forma distinta. La opción recomendada es mantener el RTC en UTC y configurar ambos sistemas de manera coherente. Cambiar Linux para que interprete el RTC como hora local puede causar desfases y problemas al cambiar de zona horaria o durante cambios estacionales.

Si, después de verificar la configuración de ambos sistemas, necesitas que Linux interprete el RTC como hora local, el ajuste es:

```bash
sudo timedatectl set-local-rtc 1 --adjust-system-clock
```

Para volver al modo UTC recomendado:

```bash
sudo timedatectl set-local-rtc 0 --adjust-system-clock
```

Verifica el resultado con `timedatectl`. No publiques una transcripción completa sin revisar que no incluya tu usuario, el nombre del equipo u otros datos personales.
