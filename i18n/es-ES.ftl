### Spanish translations for com.mitchellh.ghostty package
### Traducciones al español para el paquete com.mitchellh.ghostty.
### Copyright (C) 2026 "Mitchell Hashimoto, Ghostty contributors"
### This file is distributed under the same license as the com.mitchellh.ghostty package.
### José Miguel Sarasola <alosarjos@gmail.com>, 2026.

# The product name, so that a language which declines or transliterates it
# can do so once, here, rather than in every message that uses it.
-app-name = Ghostty

about-dialog =
    .developer-name = Desarrolladores de { -app-name }

global-keybind-unavailable = Atajo de teclado global no disponible
    .revoked = El atajo de teclado fue revocado por el sistema.
    .denied = El atajo de teclado fue denegado por el sistema.

export-io-events-dialog = Exportar eventos de E/S del terminal
    .accept = Exportar
    .cancel = Cancelar

config-editor-window-title = Editando el fichero de configuración { $path }

clipboard-confirm-dialog = Autorizar acceso al portapapeles
    .deny = Denegar
    .allow = Permitir
    .write-body = Una aplicación está intentando escribir en el portapapeles. El contenido actual del portapapeles se muestra a continuación.
    .read-body = Una aplicación está intentando leer desde el portapapeles. El contenido actual del portapapeles se muestra a continuación.
    .unsafe-paste-heading = Advertencia: Pegado potencialmente inseguro
    .unsafe-paste-body = Pegar este texto en el terminal puede ser peligroso ya que parece que algunos comandos podrían ejecutarse.
    .remember = Recordar elección para esta división
    .remember-hint = Recargar configuración para volver a mostrar este aviso

close-confirm-dialog =
    { $target ->
        [app] ¿Salir de { -app-name }?
        [tab] ¿Cerrar pestaña?
        [window] ¿Cerrar ventana?
       *[surface] ¿Cerrar división?
    }
    .body =
        { $target ->
            [app] Todas las sesiones del terminal serán finalizadas.
            [tab] Todas las sesiones del terminal en esta pestaña serán finalizadas.
            [window] Todas las sesiones del terminal en esta ventana serán finalizadas.
           *[surface] El proceso ejecutándose en esta división será finalizado.
        }
    .cancel = Cancelar
    .close = Cerrar

command-palette =
    .placeholder = Ejecutar un comando…

command-finished-notification =
    .finished = Comando finalizado
    .succeeded = Comando completado
    .failed = Comando fallido

child-exited-banner =
    .succeeded = Comando completado
    .failed = Comando fallido
    .close = Cerrar

config-errors-dialog = Errores en la configuración
    .body = Se detectaron uno o más errores de configuración. Por favor, revisa los errores más abajo y recarga la configuración o ignora estos errores.
    .ignore = Ignorar
    .reload = Recargar configuración

debug-warning = ⚠️ ¡Estás ejecutando una versión de depuración de { -app-name }! El rendimiento se verá perjudicado.

inspector-window = { -app-name }: Inspector de terminal

search-overlay =
    .placeholder = Buscar…
    .previous = Resultado previo
    .next = Resultado siguiente
    .close = Cerrar

surface-error-page = Oh, no.
    .description = No se pudo obtener un contexto de OpenGL para el renderizado.

surface-read-only = Solo lectura
    .tooltip = Este terminal está en modo de solo lectura. Puedes ver, seleccionar y hacer scroll del contenido, pero no se enviarán eventos de entrada a la aplicación en ejecución.

surface-context-menu =
    .copy = Copiar
    .paste = Pegar
    .notify-on-next-command-finish = Notificar al finalizar el siguiente comando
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
    .change-tab-title = Cambiar título de la pestaña…
    .new-tab = Nueva pestaña
    .close-tab = Cerrar pestaña
    .window = Ventana
    .change-window-title = Cambiar el título de la ventana…
    .new-window = Nueva ventana
    .close-window = Cerrar ventana
    .config = Configuración
    .open-config = Abrir configuración en el editor del sistema operativo
    .open-config-new-window = Abrir configuración en una nueva ventana
    .reload-config = Recargar configuración

tab-color-dialog =
    .cancel = Cancelar

title-dialog =
    { $target ->
        [tab] Cambiar el título de la pestaña
        [window] Cambiar el título de la ventana
       *[surface] Cambiar el título del terminal
    }
    .body = Dejar en blanco para restaurar el título predeterminado.
    .cancel = Cancelar
    .ok = Aceptar

window-header =
    .new-tab = Nueva pestaña
    .new-split = Nueva división
    .view-open-tabs = Ver pestañas abiertas
    .main-menu = Menú principal

window-toast =
    .config-reloaded = Configuración recargada
    .copied = Copiado al portapapeles
    .cleared = Portapapeles vaciado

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
    .change-tab-title = Cambiar título de la pestaña…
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
    .terminal-inspector = Inspector de terminal
    .config = Configuración
    .open-config = Abrir configuración en el editor del sistema operativo
    .open-config-new-window = Abrir configuración en una nueva ventana
    .reload-config = Recargar configuración
    .about = Acerca de { -app-name }
    .quit = Salir

window-tab-menu =
    .change-tab-title = Cambiar título de la pestaña…

command-reset = Restablecer terminal
    .description = Restablecer el terminal a un estado limpio.

command-copy-to-clipboard-mixed = Copiar al portapapeles
    .description = Copiar el texto seleccionado al portapapeles, tanto en texto plano como con estilo.

command-copy-to-clipboard-plain = Copiar selección como texto plano al portapapeles
    .description = Copiar el texto seleccionado como texto plano al portapapeles.

command-copy-to-clipboard-vt = Copiar selección como secuencias ANSI al portapapeles
    .description = Copiar el texto seleccionado como secuencias de escape ANSI al portapapeles.

command-copy-to-clipboard-html = Copiar selección como HTML al portapapeles
    .description = Copiar el texto seleccionado como HTML al portapapeles.

command-copy-url-to-clipboard = Copiar URL al portapapeles
    .description = Copiar la URL bajo el cursor al portapapeles.

command-copy-title-to-clipboard = Copiar título del terminal al portapapeles
    .description = Copiar el título del terminal al portapapeles. Si el terminal no tiene título, esta acción no tiene efecto.

command-paste-from-clipboard = Pegar desde el portapapeles
    .description = Pegar el contenido del portapapeles principal.

command-paste-from-selection = Pegar desde la selección
    .description = Pegar el contenido del portapapeles de selección.

command-start-search = Iniciar búsqueda
    .description = Iniciar una búsqueda si no hay ninguna activa.

command-search-selection = Buscar selección
    .description = Iniciar una búsqueda para el texto seleccionado actualmente.

command-end-search = Finalizar búsqueda
    .description = Finalizar la búsqueda actual, si la hay, y ocultar los elementos de la interfaz gráfica.

command-navigate-search-next = Siguiente resultado de búsqueda
    .description = Ir al siguiente resultado de búsqueda, si lo hay.

command-navigate-search-previous = Resultado de búsqueda anterior
    .description = Ir al resultado de búsqueda anterior, si lo hay.

command-increase-font-size = Aumentar el tamaño de la fuente
    .description = Aumentar el tamaño de la fuente en 1 punto.

command-decrease-font-size = Reducir el tamaño de la fuente
    .description = Reducir el tamaño de la fuente en 1 punto.

command-reset-font-size = Restablecer tamaño de fuente
    .description = Restablecer el tamaño de la fuente al valor predeterminado.

command-clear-screen = Limpiar pantalla
    .description = Limpiar la pantalla y el historial de desplazamiento.

command-select-all = Seleccionar todo
    .description = Seleccionar todo el texto de la pantalla.

command-scroll-to-top = Desplazar al inicio
    .description = Desplazar hasta el inicio de la pantalla.

command-scroll-to-bottom = Desplazar al final
    .description = Desplazar hasta el final de la pantalla.

command-scroll-to-selection = Desplazar hasta la selección
    .description = Desplazar hasta el texto seleccionado.

command-scroll-page-up = Desplazar una página hacia arriba
    .description = Desplazar la pantalla una página hacia arriba.

command-scroll-page-down = Desplazar una página hacia abajo
    .description = Desplazar la pantalla una página hacia abajo.

command-write-screen-file-copy = Copiar pantalla a un fichero temporal y copiar la ruta
    .description = Copiar el contenido de la pantalla a un fichero temporal y copiar la ruta al portapapeles.

command-write-screen-file-paste = Copiar pantalla a fichero temporal y pegar la ruta
    .description = Copiar el contenido de la pantalla a un fichero temporal y pegar la ruta del fichero.

command-write-screen-file-open = Copiar pantalla a fichero temporal y abrir
    .description = Copiar el contenido de la pantalla a un fichero temporal y abrirlo.

command-write-screen-file-copy-html = Copiar pantalla como HTML a fichero temporal y copiar la ruta
    .description = Copiar el contenido de la pantalla como HTML a un fichero temporal y copiar la ruta al portapapeles.

command-write-screen-file-paste-html = Copiar pantalla como HTML a fichero temporal y pegar la ruta
    .description = Copiar el contenido de la pantalla como HTML a un fichero temporal y pegar la ruta del fichero.

command-write-screen-file-open-html = Copiar pantalla como HTML a fichero temporal y abrir
    .description = Copiar el contenido de la pantalla como HTML a un fichero temporal y abrirlo.

command-write-screen-file-copy-vt = Copiar pantalla como secuencias ANSI a fichero temporal y copiar la ruta
    .description = Copiar el contenido de la pantalla como secuencias de escape ANSI a un fichero temporal y copiar la ruta al portapapeles.

command-write-screen-file-paste-vt = Copiar pantalla como secuencias ANSI a fichero temporal y pegar la ruta
    .description = Copiar el contenido de la pantalla como secuencias de escape ANSI a un fichero temporal y pegar la ruta del fichero.

command-write-screen-file-open-vt = Copiar pantalla como secuencias ANSI a fichero temporal y abrir
    .description = Copiar el contenido de la pantalla como secuencias de escape ANSI a un fichero temporal y abrirlo.

command-write-selection-file-copy = Copiar selección a fichero temporal y copiar la ruta
    .description = Copiar el contenido de la selección a un fichero temporal y copiar la ruta al portapapeles.

command-write-selection-file-paste = Copiar selección a fichero temporal y pegar la ruta
    .description = Copiar el contenido de la selección a un fichero temporal y pegar la ruta del fichero.

command-write-selection-file-open = Copiar selección a fichero temporal y abrir
    .description = Copiar el contenido de la selección a un fichero temporal y abrirlo.

command-write-selection-file-copy-html = Copiar selección como HTML a fichero temporal y copiar la ruta
    .description = Copiar el contenido de la selección como HTML a un fichero temporal y copiar la ruta al portapapeles.

command-write-selection-file-paste-html = Copiar selección como HTML a fichero temporal y pegar la ruta
    .description = Copiar el contenido de la selección como HTML a un fichero temporal y pegar la ruta del fichero.

command-write-selection-file-open-html = Copiar selección como HTML a fichero temporal y abrir
    .description = Copiar el contenido de la selección como HTML a un fichero temporal y abrirlo.

command-write-selection-file-copy-vt = Copiar selección como secuencias ANSI a fichero temporal y copiar la ruta
    .description = Copiar el contenido de la selección como secuencias de escape ANSI a un fichero temporal y copiar la ruta al portapapeles.

command-write-selection-file-paste-vt = Copiar selección como secuencias ANSI a fichero temporal y pegar la ruta
    .description = Copiar el contenido de la selección como secuencias de escape ANSI a un fichero temporal y pegar la ruta del fichero.

command-write-selection-file-open-vt = Copiar selección como secuencias ANSI a fichero temporal y abrir
    .description = Copiar el contenido de la selección como secuencias de escape ANSI a un fichero temporal y abrirlo.

command-new-window = Nueva ventana
    .description = Abrir una nueva ventana.

command-new-tab = Nueva pestaña
    .description = Abrir una nueva pestaña.

command-move-tab-left = Mover pestaña a la izquierda
    .description = Mover la pestaña actual hacia la izquierda.

command-move-tab-right = Mover pestaña a la derecha
    .description = Mover la pestaña actual hacia la derecha.

command-move-tab-to-new-window = Mover pestaña a una nueva ventana
    .description = Mover la pestaña actual a una nueva ventana.

command-toggle-tab-overview = Alternar vista general de pestañas
    .description = Alternar la vista general de pestañas.

command-prompt-surface-title = Cambiar el título del terminal…
    .description = Pedir un nuevo título para el terminal actual.

command-prompt-tab-title = Cambiar título de la pestaña…
    .description = Pedir un nuevo título para la pestaña actual.

command-prompt-window-title = Cambiar el título de la ventana…

command-new-split-left = Dividir a la izquierda
    .description = Dividir el terminal hacia la izquierda.

command-new-split-right = Dividir a la derecha
    .description = Dividir el terminal hacia la derecha.

command-new-split-up = Dividir arriba
    .description = Dividir el terminal hacia arriba.

command-new-split-down = Dividir abajo
    .description = Dividir el terminal hacia abajo.

command-goto-split-previous = Enfocar división: anterior
    .description = Dar foco a la división anterior, si existe.

command-goto-split-next = Enfocar división: siguiente
    .description = Dar foco a la siguiente división, si existe.

command-goto-split-left = Enfocar división: izquierda
    .description = Dar foco a la división de la izquierda, si existe.

command-goto-split-right = Enfocar división: derecha
    .description = Dar foco a la división de la derecha, si existe.

command-goto-split-up = Enfocar división: arriba
    .description = Dar foco a la división de arriba, si existe.

command-goto-split-down = Enfocar división: abajo
    .description = Dar foco a la división de abajo, si existe.

command-goto-window-previous = Enfocar ventana: anterior
    .description = Dar foco a la ventana anterior, si existe.

command-goto-window-next = Enfocar ventana: siguiente
    .description = Dar foco a la siguiente ventana, si existe.

command-toggle-split-zoom = Alternar zoom de división
    .description = Alternar el estado de zoom de la división actual.

command-toggle-readonly = Alternar modo de solo lectura
    .description = Alternar el modo de solo lectura de la superficie actual.

command-equalize-splits = Igualar divisiones
    .description = Igualar el tamaño de todas las divisiones.

command-reset-window-size = Restablecer tamaño de ventana
    .description = Restablecer el tamaño de la ventana al valor predeterminado.

command-inspector-toggle = Alternar inspector
    .description = Alternar el inspector.

command-show-gtk-inspector = Mostrar el inspector de GTK
    .description = Mostrar el inspector de GTK.

command-show-on-screen-keyboard = Mostrar teclado en pantalla
    .description = Mostrar el teclado en pantalla si está disponible.

command-open-config-os-open = Abrir configuración con el editor del sistema operativo
    .description = Abrir el fichero de configuración con el editor predeterminado del sistema operativo.

command-open-config-new-window = Abrir configuración en una nueva ventana de terminal
    .description = Abrir el fichero de configuración en una nueva ventana usando $EDITOR o $VISUAL.

command-reload-config = Recargar configuración
    .description = Recargar el fichero de configuración.

command-close-surface = Cerrar terminal
    .description = Cerrar el terminal actual.

command-close-tab-this = Cerrar pestaña
    .description = Cerrar la pestaña actual.

command-close-tab-other = Cerrar otras pestañas
    .description = Cerrar todas las pestañas de esta ventana excepto la actual.

command-close-tab-right = Cerrar pestañas a la derecha
    .description = Cerrar todas las pestañas a la derecha de la actual.

command-close-window = Cerrar ventana
    .description = Cerrar la ventana actual.

command-close-all-windows = Cerrar todas las ventanas
    .description = Cerrar todas las ventanas.

command-toggle-maximize = Alternar maximizado
    .description = Alternar el estado de maximizado de la ventana actual.

command-toggle-fullscreen = Alternar pantalla completa
    .description = Alternar el estado de pantalla completa de la ventana actual.

command-toggle-window-decorations = Alternar decoraciones de ventana
    .description = Alternar las decoraciones de la ventana.

command-toggle-window-float-on-top = Alternar modo siempre encima
    .description = Alternar si la ventana actual permanece siempre encima de las demás.

command-toggle-secure-input = Alternar entrada segura
    .description = Alternar el modo de entrada segura.

command-toggle-mouse-reporting = Alternar informe del ratón
    .description = Alternar si los eventos del ratón se envían a las aplicaciones del terminal.

command-toggle-background-opacity = Alternar opacidad del fondo
    .description = Alternar la opacidad del fondo de una ventana que se inició como transparente.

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
