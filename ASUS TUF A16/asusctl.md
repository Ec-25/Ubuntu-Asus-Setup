# asusctl y ROG Control Center

`asusctl` es el cliente de línea de comandos que se comunica con el servicio `asusd`. La compatibilidad depende del modelo, la distribución, el kernel y las versiones de los componentes.

## Compatibilidad e instalación en Ubuntu

La [guía oficial de instalación para Ubuntu](https://opengamingcollective.github.io/asusctl/distributions/ubuntu.html) indica que actualmente solo se admite **Ubuntu 26.04 LTS**. La instalación se distribuye mediante Homebrew; sigue los pasos de esa guía y no mezcles instrucciones de otras distribuciones.

## Comprobar el servicio y usar asusctl

Comprueba si el servicio está activo y si `asusctl` puede comunicarse con él:

```bash
systemctl is-active asusd.service
asusctl info
```

Consulta el [manual oficial de uso de `asusctl`](https://opengamingcollective.github.io/asusctl/usage/asusctl.html) para ver las funciones y comandos disponibles, que dependen del hardware. Si un comando falla, revisa el registro del servicio:

```bash
sudo journalctl -b -u asusd
```

## Perfiles de energía

En Ubuntu, `power-profiles-daemon` puede entrar en conflicto con el control de perfiles de `asusd`. La [guía oficial para Ubuntu](https://opengamingcollective.github.io/asusctl/distributions/ubuntu.html#power-profiles) describe dos alternativas: dejar que `asusd` gestione los perfiles y desactivar el servicio externo, o mantener el servicio externo y desactivar la gestión de perfiles en la configuración de `asusd`.

Aplica estas alternativas solo si tu versión de Ubuntu está admitida y sigue las instrucciones oficiales correspondientes.

## Método anterior

Antes de que existiera la guía oficial para Ubuntu, instalé `asusctl` compilándolo desde el código fuente. Dejé ese procedimiento como [nota histórica](asusctl.old.md); no es el método recomendado actualmente.
