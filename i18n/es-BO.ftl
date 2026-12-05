### Spanish translations for com.mitchellh.ghostty package.
### Copyright (C) 2025 Mitchell Hashimoto, Ghostty contributors
### This file is distributed under the same license as the com.mitchellh.ghostty package.
### Miguel Peredo <miguelp@quientienemail.com>, 2025.

# The product name, so that a language which declines or transliterates it
# can do so once, here, rather than in every message that uses it.
-app-name = Ghostty

about-dialog =
    .developer-name = Desarrolladores de { -app-name }

global-keybind-unavailable = Atajo de teclado global no disponible
    .revoked = El sistema revocó el atajo de teclado.
    .denied = El sistema denegó el atajo de teclado.

export-io-events-dialog = Exportar eventos de E/S de la terminal
    .accept = Exportar
    .cancel = Cancelar

config-editor-window-title = Editando el archivo de configuración { $path }

clipboard-confirm-dialog = Autorizar acceso al portapapeles
    .deny = Denegar
    .allow = Permitir
    .write-body = Una aplicación está intentando escribir en el portapapeles. El contenido actual del portapapeles se muestra a continuación.
    .read-body = Una aplicación está intentando leer desde el portapapeles. El contenido actual del portapapeles se muestra a continuación.
    .unsafe-paste-heading = Advertencia: Pegado potencialmente inseguro
    .unsafe-paste-body = Pegar este texto en la terminal puede ser peligroso ya que parece que algunos comandos podrían ejecutarse.
    .remember = Recordar su elección para esta división de ventana
    .remember-hint = Recargar configuración para mostrar este aviso nuevamente

close-confirm-dialog =
    { $target ->
        [app] ¿Salir de { -app-name }?
        [tab] ¿Cerrar pestaña?
        [window] ¿Cerrar ventana?
       *[surface] ¿Cerrar división?
    }
    .body =
        { $target ->
            [app] Todas las sesiones de terminal serán terminadas.
            [tab] Todas las sesiones de terminal en esta pestaña serán terminadas.
            [window] Todas las sesiones de terminal en esta ventana serán terminadas.
           *[surface] El proceso actualmente en ejecución en esta división será terminado.
        }
    .cancel = Cancelar
    .close = Cerrar

command-palette =
    .placeholder = Ejecutar comando…

command-finished-notification =
    .finished = Comando finalizado
    .succeeded = Comando exitoso
    .failed = Comando fallido

child-exited-banner =
    .succeeded = Comando exitoso
    .failed = Comando fallido
    .close = Cerrar

config-errors-dialog = Errores de configuración
    .body = Se encontraron uno o más errores de configuración. Por favor revise los errores a continuación, y recargue su configuración o ignore estos errores.
    .ignore = Ignorar
    .reload = Recargar configuración

debug-warning = ⚠️ Está ejecutando una versión de depuración de { -app-name }. El rendimiento no será óptimo.

inspector-window = { -app-name }: Inspector de la terminal

search-overlay =
    .placeholder = Encontrar…
    .previous = Resultado anterior
    .next = Resultado siguiente
    .close = Cerrar

surface-error-page = ¡Epa!
    .description = No se puede iniciar OpenGL para rendering.

surface-read-only = Solo lectura
    .tooltip = La terminal está en modo de lectura. Puedes ver, seleccionar, y desplazar a través del contenido, pero ninguna entrada (evento) va a ser enviada a la aplicación que se está ejecutando.

surface-context-menu =
    .copy = Copiar
    .paste = Pegar
    .notify-on-next-command-finish = Notificar cuando el próximo comando finalice
    .clear = Limpiar
    .reset = Reiniciar
    .split = Dividir
    .change-title = Cambiar título…
    .split-up = Dividir arriba
    .split-down = Dividir abajo
    .split-left = Dividir a la izquierda
    .split-right = Dividir a la derecha
    .close-split = Cerrar división
    .tab = Pestaña
    .change-tab-title = Cambiar el título de la pestaña…
    .new-tab = Nueva pestaña
    .close-tab = Cerrar pestaña
    .window = Ventana
    .change-window-title = Cambiar el título de la ventana…
    .new-window = Nueva ventana
    .close-window = Cerrar ventana
    .config = Configuración
    .open-config = Abrir configuración en el editor del sistema operativo
    .open-config-new-window = Abrir configuración en una ventana nueva
    .reload-config = Recargar configuración

tab-color-dialog =
    .cancel = Cancelar

title-dialog =
    { $target ->
        [tab] Cambiar el título de la pestaña
        [window] Cambiar el título de la ventana
       *[surface] Cambiar el título de la terminal
    }
    .body = Dejar en blanco para restaurar el título predeterminado.
    .cancel = Cancelar
    .ok = Aceptar

window-header =
    .new-tab = Nueva pestaña
    .new-split = Nueva ventana dividida
    .view-open-tabs = Ver pestañas abiertas
    .main-menu = Menú principal

window-toast =
    .config-reloaded = Configuración recargada
    .copied = Copiado al portapapeles
    .cleared = El portapapeles está limpio

window-split-menu =
    .split-up = Dividir arriba
    .split-down = Dividir abajo
    .split-left = Dividir a la izquierda
    .split-right = Dividir a la derecha

window-main-menu =
    .copy = Copiar
    .paste = Pegar
    .change-window-title = Cambiar el título de la ventana…
    .new-window = Nueva ventana
    .close-window = Cerrar ventana
    .change-tab-title = Cambiar el título de la pestaña…
    .new-tab = Nueva pestaña
    .close-tab = Cerrar pestaña
    .split = Dividir
    .change-title = Cambiar título…
    .split-up = Dividir arriba
    .split-down = Dividir abajo
    .split-left = Dividir a la izquierda
    .split-right = Dividir a la derecha
    .clear = Limpiar
    .reset = Reiniciar
    .command-palette = Paleta de comandos
    .terminal-inspector = Inspector de la terminal
    .config = Configuración
    .open-config = Abrir configuración en el editor del sistema operativo
    .open-config-new-window = Abrir configuración en una ventana nueva
    .reload-config = Recargar configuración
    .about = Acerca de { -app-name }
    .quit = Salir

window-tab-menu =
    .change-tab-title = Cambiar el título de la pestaña…

command-reset = Restablecer terminal
    .description = Restablecer la terminal a un estado inicial.

command-copy-to-clipboard-mixed = Copiar al portapapeles
    .description = Copiar el texto seleccionado al portapapeles en formatos de texto simple y con estilo.

command-copy-to-clipboard-plain = Copiar selección como texto simple al portapapeles
    .description = Copiar el texto seleccionado como texto simple al portapapeles.

command-copy-to-clipboard-vt = Copiar selección como secuencias ANSI al portapapeles
    .description = Copiar el texto seleccionado como secuencias de escape ANSI al portapapeles.

command-copy-to-clipboard-html = Copiar selección como HTML al portapapeles
    .description = Copiar el texto seleccionado como HTML al portapapeles.

command-copy-url-to-clipboard = Copiar URL al portapapeles
    .description = Copiar al portapapeles la URL que está debajo del cursor.

command-copy-title-to-clipboard = Copiar el título de la terminal al portapapeles
    .description = Copiar el título de la terminal al portapapeles. Si el título no está definido, esta acción no tiene efecto.

command-paste-from-clipboard = Pegar desde el portapapeles
    .description = Pegar el contenido del portapapeles principal.

command-paste-from-selection = Pegar desde la selección
    .description = Pegar el contenido del portapapeles de selección.

command-start-search = Iniciar búsqueda
    .description = Iniciar una búsqueda si todavía no hay ninguna activa.

command-search-selection = Buscar selección
    .description = Iniciar una búsqueda del texto seleccionado actualmente.

command-end-search = Finalizar búsqueda
    .description = Finalizar la búsqueda actual, si existe, y ocultar la interfaz gráfica.

command-navigate-search-next = Siguiente resultado de búsqueda
    .description = Ir al siguiente resultado de búsqueda, si existe.

command-navigate-search-previous = Resultado de búsqueda anterior
    .description = Ir al resultado de búsqueda anterior, si existe.

command-increase-font-size = Aumentar el tamaño de la fuente
    .description = Aumentar el tamaño de la fuente en 1 punto.

command-decrease-font-size = Reducir el tamaño de la fuente
    .description = Reducir el tamaño de la fuente en 1 punto.

command-reset-font-size = Restablecer el tamaño de la fuente
    .description = Restablecer el tamaño predeterminado de la fuente.

command-clear-screen = Limpiar pantalla
    .description = Limpiar la pantalla y el historial de desplazamiento.

command-select-all = Seleccionar todo
    .description = Seleccionar todo el texto de la pantalla.

command-scroll-to-top = Desplazarse al inicio
    .description = Desplazarse al inicio de la pantalla.

command-scroll-to-bottom = Desplazarse al final
    .description = Desplazarse al final de la pantalla.

command-scroll-to-selection = Desplazarse a la selección
    .description = Desplazarse hasta el texto seleccionado.

command-scroll-page-up = Desplazarse una página hacia arriba
    .description = Desplazar la pantalla una página hacia arriba.

command-scroll-page-down = Desplazarse una página hacia abajo
    .description = Desplazar la pantalla una página hacia abajo.

command-write-screen-file-copy = Copiar pantalla a un archivo temporal y copiar la ruta
    .description = Copiar el contenido de la pantalla a un archivo temporal y copiar la ruta al portapapeles.

command-write-screen-file-paste = Copiar pantalla a un archivo temporal y pegar la ruta
    .description = Copiar el contenido de la pantalla a un archivo temporal y pegar la ruta del archivo.

command-write-screen-file-open = Copiar pantalla a un archivo temporal y abrirlo
    .description = Copiar el contenido de la pantalla a un archivo temporal y abrirlo.

command-write-screen-file-copy-html = Copiar pantalla como HTML a un archivo temporal y copiar la ruta
    .description = Copiar el contenido de la pantalla como HTML a un archivo temporal y copiar la ruta al portapapeles.

command-write-screen-file-paste-html = Copiar pantalla como HTML a un archivo temporal y pegar la ruta
    .description = Copiar el contenido de la pantalla como HTML a un archivo temporal y pegar la ruta del archivo.

command-write-screen-file-open-html = Copiar pantalla como HTML a un archivo temporal y abrirlo
    .description = Copiar el contenido de la pantalla como HTML a un archivo temporal y abrirlo.

command-write-screen-file-copy-vt = Copiar pantalla como secuencias ANSI a un archivo temporal y copiar la ruta
    .description = Copiar el contenido de la pantalla como secuencias de escape ANSI a un archivo temporal y copiar la ruta al portapapeles.

command-write-screen-file-paste-vt = Copiar pantalla como secuencias ANSI a un archivo temporal y pegar la ruta
    .description = Copiar el contenido de la pantalla como secuencias de escape ANSI a un archivo temporal y pegar la ruta del archivo.

command-write-screen-file-open-vt = Copiar pantalla como secuencias ANSI a un archivo temporal y abrirlo
    .description = Copiar el contenido de la pantalla como secuencias de escape ANSI a un archivo temporal y abrirlo.

command-write-selection-file-copy = Copiar selección a un archivo temporal y copiar la ruta
    .description = Copiar el contenido de la selección a un archivo temporal y copiar la ruta al portapapeles.

command-write-selection-file-paste = Copiar selección a un archivo temporal y pegar la ruta
    .description = Copiar el contenido de la selección a un archivo temporal y pegar la ruta del archivo.

command-write-selection-file-open = Copiar selección a un archivo temporal y abrirlo
    .description = Copiar el contenido de la selección a un archivo temporal y abrirlo.

command-write-selection-file-copy-html = Copiar selección como HTML a un archivo temporal y copiar la ruta
    .description = Copiar el contenido de la selección como HTML a un archivo temporal y copiar la ruta al portapapeles.

command-write-selection-file-paste-html = Copiar selección como HTML a un archivo temporal y pegar la ruta
    .description = Copiar el contenido de la selección como HTML a un archivo temporal y pegar la ruta del archivo.

command-write-selection-file-open-html = Copiar selección como HTML a un archivo temporal y abrirlo
    .description = Copiar el contenido de la selección como HTML a un archivo temporal y abrirlo.

command-write-selection-file-copy-vt = Copiar selección como secuencias ANSI a un archivo temporal y copiar la ruta
    .description = Copiar el contenido de la selección como secuencias de escape ANSI a un archivo temporal y copiar la ruta al portapapeles.

command-write-selection-file-paste-vt = Copiar selección como secuencias ANSI a un archivo temporal y pegar la ruta
    .description = Copiar el contenido de la selección como secuencias de escape ANSI a un archivo temporal y pegar la ruta del archivo.

command-write-selection-file-open-vt = Copiar selección como secuencias ANSI a un archivo temporal y abrirlo
    .description = Copiar el contenido de la selección como secuencias de escape ANSI a un archivo temporal y abrirlo.

command-new-window = Nueva ventana
    .description = Abrir una ventana nueva.

command-new-tab = Nueva pestaña
    .description = Abrir una pestaña nueva.

command-move-tab-left = Mover pestaña a la izquierda
    .description = Mover la pestaña actual a la izquierda.

command-move-tab-right = Mover pestaña a la derecha
    .description = Mover la pestaña actual a la derecha.

command-move-tab-to-new-window = Mover pestaña a una ventana nueva
    .description = Mover la pestaña actual a una ventana nueva.

command-toggle-tab-overview = Alternar vista general de pestañas
    .description = Mostrar u ocultar la vista general de pestañas.

command-prompt-surface-title = Cambiar el título de la terminal…
    .description = Solicitar un título nuevo para la terminal actual.

command-prompt-tab-title = Cambiar el título de la pestaña…
    .description = Solicitar un título nuevo para la pestaña actual.

command-prompt-window-title = Cambiar el título de la ventana…

command-new-split-left = Dividir a la izquierda
    .description = Dividir la terminal hacia la izquierda.

command-new-split-right = Dividir a la derecha
    .description = Dividir la terminal hacia la derecha.

command-new-split-up = Dividir arriba
    .description = Dividir la terminal hacia arriba.

command-new-split-down = Dividir abajo
    .description = Dividir la terminal hacia abajo.

command-goto-split-previous = Enfocar división: anterior
    .description = Enfocar la división anterior, si existe.

command-goto-split-next = Enfocar división: siguiente
    .description = Enfocar la división siguiente, si existe.

command-goto-split-left = Enfocar división: izquierda
    .description = Enfocar la división de la izquierda, si existe.

command-goto-split-right = Enfocar división: derecha
    .description = Enfocar la división de la derecha, si existe.

command-goto-split-up = Enfocar división: arriba
    .description = Enfocar la división de arriba, si existe.

command-goto-split-down = Enfocar división: abajo
    .description = Enfocar la división de abajo, si existe.

command-goto-window-previous = Enfocar ventana: anterior
    .description = Enfocar la ventana anterior, si existe.

command-goto-window-next = Enfocar ventana: siguiente
    .description = Enfocar la ventana siguiente, si existe.

command-toggle-split-zoom = Alternar zoom de la división
    .description = Activar o desactivar el zoom de la división actual.

command-toggle-readonly = Alternar modo de solo lectura
    .description = Activar o desactivar el modo de solo lectura de la terminal actual.

command-equalize-splits = Igualar divisiones
    .description = Igualar el tamaño de todas las divisiones.

command-reset-window-size = Restablecer el tamaño de la ventana
    .description = Restablecer el tamaño predeterminado de la ventana.

command-inspector-toggle = Alternar inspector
    .description = Mostrar u ocultar el inspector.

command-show-gtk-inspector = Mostrar el inspector de GTK
    .description = Mostrar el inspector de GTK.

command-show-on-screen-keyboard = Mostrar teclado en pantalla
    .description = Mostrar el teclado en pantalla, si está disponible.

command-open-config-os-open = Abrir configuración con el editor del sistema operativo
    .description = Abrir el archivo de configuración con el editor predeterminado del sistema operativo.

command-open-config-new-window = Abrir configuración en una ventana de terminal nueva
    .description = Abrir el archivo de configuración en una ventana nueva usando $EDITOR o $VISUAL.

command-reload-config = Recargar configuración
    .description = Recargar el archivo de configuración.

command-close-surface = Cerrar terminal
    .description = Cerrar la terminal actual.

command-close-tab-this = Cerrar pestaña
    .description = Cerrar la pestaña actual.

command-close-tab-other = Cerrar las demás pestañas
    .description = Cerrar todas las pestañas de esta ventana, excepto la actual.

command-close-tab-right = Cerrar pestañas a la derecha
    .description = Cerrar todas las pestañas situadas a la derecha de la actual.

command-close-window = Cerrar ventana
    .description = Cerrar la ventana actual.

command-close-all-windows = Cerrar todas las ventanas
    .description = Cerrar todas las ventanas.

command-toggle-maximize = Alternar maximización
    .description = Maximizar o restaurar la ventana actual.

command-toggle-fullscreen = Alternar pantalla completa
    .description = Activar o desactivar la pantalla completa de la ventana actual.

command-toggle-window-decorations = Alternar decoraciones de la ventana
    .description = Mostrar u ocultar las decoraciones de la ventana.

command-toggle-window-float-on-top = Alternar ventana siempre visible
    .description = Activar o desactivar el estado siempre visible de la ventana actual.

command-toggle-secure-input = Alternar entrada segura
    .description = Activar o desactivar el modo de entrada segura.

command-toggle-mouse-reporting = Alternar envío de eventos del mouse
    .description = Activar o desactivar el envío de eventos del mouse a las aplicaciones de terminal.

command-toggle-background-opacity = Alternar opacidad del fondo
    .description = Alternar la opacidad del fondo de una ventana que se inició transparente.

command-check-for-updates = Buscar actualizaciones
    .description = Buscar actualizaciones de la aplicación.

command-undo = Deshacer
    .description = Deshacer la última acción.

command-redo = Rehacer
    .description = Rehacer la última acción deshecha.

command-quit = Salir
    .description = Salir de la aplicación.

command-text-ghost =
    .description = Pon un poco de { -app-name } en tu terminal.
