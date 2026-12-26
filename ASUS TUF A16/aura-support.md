# Compatibilidad de iluminación Aura

La compatibilidad de Aura depende de los datos que mantiene el proyecto `asusctl` y de la versión instalada. No reemplaces manualmente archivos de datos del sistema con una copia de otra versión.

La base de datos actual del proyecto incluye una entrada para `FA607NUG` con el diseño `fa507`, los modos `Static`, `Breathe`, `RainbowCycle` y `Pulse`, y la zona `Keyboard`. Consulta la [entrada actual en `aura_support.ron`](https://github.com/OpenGamingCollective/asusctl/blob/main/rog-aura/data/aura_support.ron) y compárala con la versión que tengas instalada.

En una prueba anterior de este equipo se usó el diseño `fa608`. Esa configuración ya no coincide con la entrada actual del proyecto, que usa `fa507`; no la copies como recomendación vigente. Si las opciones no funcionan, primero comprueba la versión de `asusctl`, actualiza siguiendo las instrucciones del proyecto y verifica que el modelo detectado sea `FA607NUG`.

La ruta y el formato de los datos instalados pueden variar entre versiones y métodos de instalación. En particular, no renombres ni sobrescribas archivos de `/usr/share/asusd/` sin confirmar la ruta real, hacer una copia de seguridad y seguir instrucciones específicas de la versión instalada.
