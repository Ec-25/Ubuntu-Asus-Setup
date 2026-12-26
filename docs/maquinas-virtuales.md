# Ubuntu en máquinas virtuales

El script [`auto_ini.sh`](../auto_ini.sh) actualiza los paquetes de Ubuntu; no instala herramientas de integración del hipervisor. Estas herramientas dependen de la plataforma, de la versión de Ubuntu y de la configuración del anfitrión.

- **Hyper-V:** consulta la [documentación de Microsoft sobre las versiones de Ubuntu compatibles con Hyper-V](https://learn.microsoft.com/en-us/windows-server/virtualization/hyper-v/supported-ubuntu-virtual-machines-on-hyper-v). Las funciones de sesión mejorada pueden requerir configuración adicional en el anfitrión y en el invitado.
- **VirtualBox:** consulta la documentación de Guest Additions que corresponda a la versión instalada de VirtualBox. No mezcles instaladores de versiones distintas.
- **VMware:** consulta la documentación de VMware y de Ubuntu para determinar si corresponde instalar `open-vm-tools` y qué paquetes necesita tu versión.

No instales controladores NVIDIA destinados al equipo físico dentro de la VM, salvo que la máquina virtual tenga un dispositivo GPU asignado y hayas seguido las instrucciones específicas de esa configuración.
