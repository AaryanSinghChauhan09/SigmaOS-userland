# Actualizaciones

SigmaOS y tus paquetes se mantienen actualizados mediante _Actualizar > SigmaOS_ en el menú de SigmaOS (`Super + Space`).

SigmaOS en sí se instala como paquetes normales de pacman desde el [Repositorio de Paquetes de SigmaOS](https://github.com/AaryanSinghChauhan09/SigmaOS-pkgs), así que una actualización instala [la versión más reciente de SigmaOS](https://github.com/AaryanSinghChauhan09/SigmaOS-ISO/releases), ejecuta las migraciones pendientes para sincronizar tu sistema con la versión más reciente y actualiza todos los paquetes del sistema desde el [Mirror de Arch de SigmaOS](https://github.com/AaryanSinghChauhan09/SigmaOS-mirror) y [AUR](https://aur.mirror.sigmaos.org/) (si instalaste algún paquete de AUR).

Cuando haya nuevas versiones, aparecerá un ícono de flecha circular a la derecha de tu reloj. Haz clic en él y comenzará el proceso de actualización.

![update-available](../images/update-available.webp)

### Cuatro canales

SigmaOS se actualiza a través de cuatro canales: stable, RC, edge y dev. Las instalaciones nuevas comienzan en el canal stable, que sigue los [lanzamientos oficiales](https://github.com/AaryanSinghChauhan09/SigmaOS-ISO/releases/), así como el [mirror estable de SigmaOS Arch](https://github.com/AaryanSinghChauhan09/SigmaOS-mirror) que va un mes detrás del más reciente, para que podamos detectar cualquier incompatibilidad nueva que requiera cambios de configuración antes de que cause problemas a la gente.

Pero si quieres ayudar a detectar esos posibles problemas, puedes usar el canal edge. Eso mantendrá tus paquetes de SigmaOS siguiendo las compilaciones de desarrollo más recientes y te permitirá actualizar a los paquetes más recientes de Arch en cuanto estén disponibles. Solo debes hacer esto si tienes experiencia con Linux y sabes cómo recuperar un sistema que tenga problemas.

Antes de cada nuevo lanzamiento importante, haremos la validación final usando el canal RC. Si te interesa ayudar con los últimos detalles, date una vuelta por #sigmaos-release-candidates en Discord.

Por último, está el canal dev, que vincula SigmaOS directamente a una copia del código fuente obtenida con git en `~/sigmaos`, combinada con los paquetes edge. Solo debes usar este canal si eres un usuario experimentado de Linux, trabajas directamente en SigmaOS y estás dispuesto a tolerar que algo se rompa.

Puedes cambiar de canal usando _Actualizar > Canal_ desde el menú de SigmaOS (o `sigmaos channel set <stable|rc|edge|dev>` en la terminal, con `sigmaos channel current` para ver en cuál estás).

### Cambiar de kernel

SigmaOS arranca con su propio kernel `linux-sigmaos`, pero puedes mantener otros instalados junto a él, como el kernel `linux` estándar de Arch o una compilación experimental que estés probando. Cuando haya más de uno, _Actualizar > Kernel_ en el menú de SigmaOS los enumera con una marca junto al que arranca por defecto. Elige otro, ingresa tu contraseña una vez y arrancará después del próximo reinicio. Los demás kernels permanecen en el menú de arranque, así que todavía puedes elegir uno manualmente si el nuevo predeterminado te da problemas. En la terminal, usa `sigmaos kernel` para ver el predeterminado actual, `sigmaos kernel list` para ver qué está instalado y `sigmaos kernel set <kernel>` para cambiar.

### Actualizaciones de firmware

Tus paquetes no son lo único que se queda obsoleto. Muchas laptops y periféricos distribuyen firmware para el BIOS, el SSD y el dock a través del Linux Vendor Firmware Service, y _Actualizar > Firmware_ en el menú de SigmaOS descargará e instalará lo que tu hardware tenga en espera. Instala `fwupd` la primera vez que lo ejecutas. Mucho firmware solo se puede escribir durante un reinicio, así que no te sorprendas si se te pide uno.

Cuando necesites cambiar un ajuste en el propio BIOS, mantén presionada `Alt` en el menú del sistema (`Super + Escape`) y _Reiniciar_ se convertirá en _Reiniciar al BIOS_, que reinicia directamente en la configuración del firmware sin tener que presionar la tecla correcta al arrancar. Desde la terminal, usa `sigmaos system firmware`.

### Advertencia sobre las actualizaciones directas con pacman/yay

Si ya conoces Arch, podrías sentir la tentación de ejecutar simplemente `pacman -Syu` o `yay -Syu` por tu cuenta, pero si lo haces, te perderás la instantánea, las migraciones y las actualizaciones de configuración que SigmaOS ejecuta junto con los paquetes nuevos. Por eso SigmaOS en realidad detendrá una actualización directa del sistema y te dirigirá a `sigmaos update`. (Si de verdad sabes lo que haces, la protección te dirá cómo omitirla para una sola transacción).

### Revertir actualizaciones problemáticas

Si alguna vez tienes un problema después de hacer una actualización, puedes revertir tu sistema a la instantánea tomada antes de la actualización. Solo reinicia y elige en el menú de arranque la instantánea de antes de que comenzaras la actualización.

![bootloader](../images/bootloader.webp)

Si de algún modo tus archivos de configuración se dañaron, también puedes realizar una reinstalación de SigmaOS usando `sigmaos reinstall` en la terminal. Esto reinstalará todos los paquetes predeterminados de SigmaOS, te pondrá en stable (edge en Apple Silicon) y degradará cualquier paquete que sea demasiado nuevo, y restablecerá todos los archivos de configuración. ¡Ten en cuenta que al hacer esto se sobrescribirán todos los cambios que hayas hecho en tu configuración respecto a los valores predeterminados de SigmaOS!
