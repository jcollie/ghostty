### Spanish translations for com.mitchellh.ghostty package.
### Copyright (C) 2025 Mitchell Hashimoto
### This file is distributed under the same license as the com.mitchellh.ghostty package.
### Alan Moyano <alanmoyano203@gmail.com>, 2025.

# The product name, so that a language which declines or transliterates it
# can do so once, here, rather than in every message that uses it.
-app-name = Ghostty

about-dialog =
    .developer-name = Desarrolladores de { -app-name }

global-keybind-unavailable = Atajo de teclado global no disponible
    .revoked = El sistema operativo revocó el atajo de teclado.
    .denied = El sistema operativo denegó el atajo de teclado.

export-io-events-dialog = Exportar eventos de entrada/salida de la terminal
    .accept = Exportar
    .cancel = Cancelar

config-editor-window-title = Editando el archivo de configuración { $path }

clipboard-confirm-dialog = Autorizar acceso al portapapeles
    .deny = Denegar
    .allow = Permitir
    .write-body = Una aplicación está intentando escribir en el portapapeles. El contenido actual del portapapeles se muestra a continuación.
    .read-body = Una aplicación está intentando leer desde el portapapeles. El contenido actual del portapapeles se muestra a continuación.
    .unsafe-paste-heading = Advertencia: pegado potencialmente inseguro
    .unsafe-paste-body = Pegar este texto en la terminal puede ser peligroso ya que, parece que algunos comandos podrían ejecutarse.
    .remember = Recordar elección para esta división
    .remember-hint = Recargar la configuración para volver a mostrar este mensaje

close-confirm-dialog =
    { $target ->
        [app] ¿Salir de { -app-name }?
        [tab] ¿Cerrar pestaña?
        [window] ¿Cerrar ventana?
       *[surface] ¿Cerrar división?
    }
    .body =
        { $target ->
            [app] Todas las sesiones de terminal se finalizarán.
            [tab] Todas las sesiones de terminal en esta pestaña se finalizarán.
            [window] Todas las sesiones de terminal en esta ventana se finalizarán.
           *[surface] El proceso en ejecución en esta división se finalizará.
        }
    .cancel = Cancelar
    .close = Cerrar

command-palette =
    .placeholder = Ejecutar un comando…

command-finished-notification =
    .finished = Comando finalizado
    .succeeded = Comando ejecutado correctamente
    .failed = Comando fallido

child-exited-banner =
    .succeeded = Comando ejecutado correctamente
    .failed = Comando fallido
    .close = Cerrar

config-errors-dialog = Errores de configuración
    .body = Se encontraron uno o más errores de configuración. Por favor revisá los errores y recargá tu configuración o ignoralos.
    .ignore = Ignorar
    .reload = Recargar configuración

debug-warning = ⚠️ Estás ejecutando una versión de depuración de { -app-name }. El rendimiento no será óptimo.

inspector-window = { -app-name }: Inspector de la terminal

search-overlay =
    .placeholder = Buscar…
    .previous = Coincidencia anterior
    .next = Siguiente coincidencia
    .close = Cerrar

surface-error-page = Uy, no.
    .description = No se pudo obtener un contexto de OpenGL para el renderizado.

surface-read-only = Solo lectura
    .tooltip = Esta terminal está en modo solo lectura. Aún podés ver, seleccionar y desplazarte por el contenido, pero no se enviarán los eventos de entrada a la aplicación en ejecución.

surface-context-menu =
    .copy = Copiar
    .paste = Pegar
    .notify-on-next-command-finish = Notificar al finalizar el siguiente comando
    .clear = Limpiar
    .reset = Restablecer
    .split = Dividir
    .change-title = Cambiar título…
    .split-up = Dividir arriba
    .split-down = Dividir abajo
    .split-left = Dividir hacia la izquierda
    .split-right = Dividir hacia la derecha
    .close-split = Cerrar división
    .tab = Pestaña
    .change-tab-title = Cambiar título de la pestaña…
    .new-tab = Nueva pestaña
    .close-tab = Cerrar pestaña
    .window = Ventana
    .change-window-title = Cambiar título de la ventana…
    .new-window = Nueva ventana
    .close-window = Cerrar ventana
    .config = Configuración
    .open-config = Abrir configuración en el editor predeterminado del sistema
    .open-config-new-window = Abrir configuración en una nueva ventana
    .reload-config = Recargar configuración

tab-color-dialog =
    .cancel = Cancelar

title-dialog =
    { $target ->
        [tab] Cambiar título de la pestaña
        [window] Cambiar título de la ventana
       *[surface] Cambiar título de la terminal
    }
    .body = Dejar en blanco para restablecer el título predeterminado.
    .cancel = Cancelar
    .ok = Aceptar

window-header =
    .new-tab = Nueva pestaña
    .new-split = Nueva división
    .view-open-tabs = Ver pestañas abiertas
    .main-menu = Menú principal

window-toast =
    .config-reloaded = Configuración recargada
    .copied = Se copió al portapapeles
    .cleared = Se limpió el portapapeles

window-split-menu =
    .split-up = Dividir arriba
    .split-down = Dividir abajo
    .split-left = Dividir hacia la izquierda
    .split-right = Dividir hacia la derecha

window-main-menu =
    .copy = Copiar
    .paste = Pegar
    .change-window-title = Cambiar título de la ventana…
    .new-window = Nueva ventana
    .close-window = Cerrar ventana
    .change-tab-title = Cambiar título de la pestaña…
    .new-tab = Nueva pestaña
    .close-tab = Cerrar pestaña
    .split = Dividir
    .change-title = Cambiar título…
    .split-up = Dividir arriba
    .split-down = Dividir abajo
    .split-left = Dividir hacia la izquierda
    .split-right = Dividir hacia la derecha
    .clear = Limpiar
    .reset = Restablecer
    .command-palette = Paleta de comandos
    .terminal-inspector = Inspector de la terminal
    .config = Configuración
    .open-config = Abrir configuración en el editor predeterminado del sistema
    .open-config-new-window = Abrir configuración en una nueva ventana
    .reload-config = Recargar configuración
    .about = Acerca de { -app-name }
    .quit = Salir

window-tab-menu =
    .change-tab-title = Cambiar título de la pestaña…

command-reset = Restablecer terminal
    .description = Restablece la terminal a un estado limpio.

command-copy-to-clipboard-mixed = Copiar al portapapeles
    .description = Copia texto seleccionado al portapapeles como texto plano y con estilos.

command-copy-to-clipboard-plain = Copiar selección al portapapeles como texto plano
    .description = Copia el texto seleccionado al portapapeles como texto plano.

command-copy-to-clipboard-vt = Copiar selección al portapapeles como secuencias ANSI
    .description = Copia el texto seleccionado al portapapeles como secuencias de escape ANSI.

command-copy-to-clipboard-html = Copiar selección al portapapeles como HTML
    .description = Copia el texto seleccionado al portapapeles como HTML.

command-copy-url-to-clipboard = Copiar URL al portapapeles
    .description = Copia la URL que está debajo del cursor al portapapeles.

command-copy-title-to-clipboard = Copiar título de la terminal al portapapeles
    .description = Copia el título de la terminal al portapapeles. Si el título no está definido, esto no tendrá efecto.

command-paste-from-clipboard = Pegar desde el portapapeles
    .description = Pega el contenido del portapapeles principal.

command-paste-from-selection = Pegar desde la selección
    .description = Pega el contenido del portapapeles de selección.

command-start-search = Iniciar búsqueda
    .description = Inicia una búsqueda, si no hay otra activa.

command-search-selection = Buscar selección
    .description = Inicia una búsqueda del texto actualmente seleccionado.

command-end-search = Finalizar búsqueda
    .description = Finaliza la búsqueda actual, si la hay, y oculta los elementos de la interfaz.

command-navigate-search-next = Siguiente resultado de búsqueda
    .description = Navega al siguiente resultado de búsqueda, si lo hay.

command-navigate-search-previous = Resultado de búsqueda anterior
    .description = Navega al resultado de búsqueda anterior, si lo hay.

command-increase-font-size = Aumentar el tamaño de la fuente
    .description = Aumenta el tamaño de la fuente en 1 punto.

command-decrease-font-size = Reducir el tamaño de la fuente
    .description = Reduce el tamaño de la fuente en 1 punto.

command-reset-font-size = Restablecer el tamaño de la fuente
    .description = Restablece el tamaño de la fuente a su valor predeterminado.

command-clear-screen = Limpiar pantalla
    .description = Limpia la pantalla y el historial de desplazamiento.

command-select-all = Seleccionar todo
    .description = Selecciona todo el texto en la pantalla.

command-scroll-to-top = Desplazar hacia el principio
    .description = Desplaza hacia el principio de la pantalla.

command-scroll-to-bottom = Desplazar hacia el final
    .description = Desplaza hacia el final de la pantalla.

command-scroll-to-selection = Desplazar hasta la selección
    .description = Desplaza hacia el texto seleccionado.

command-scroll-page-up = Desplazar página hacia arriba
    .description = Desplaza la pantalla hacia arriba una página.

command-scroll-page-down = Desplazar página hacia abajo
    .description = Desplaza la pantalla hacia abajo una página.

command-write-screen-file-copy = Copiar pantalla en un archivo temporal y copiar ruta
    .description = Copia el contenido de la pantalla en un archivo temporal y copia su ruta al portapapeles.

command-write-screen-file-paste = Copiar pantalla en un archivo temporal y pegar ruta
    .description = Copia el contenido de la pantalla en un archivo temporal y pega su ruta.

command-write-screen-file-open = Copiar pantalla en un archivo temporal y abrirlo
    .description = Copia el contenido de la pantalla en un archivo temporal y lo abre.

command-write-screen-file-copy-html = Copiar pantalla como HTML en un archivo temporal y copiar ruta
    .description = Copia el contenido de la pantalla como HTML en un archivo temporal y copia su ruta al portapapeles.

command-write-screen-file-paste-html = Copiar pantalla como HTML en un archivo temporal y pegar ruta
    .description = Copia el contenido de la pantalla como HTML en un archivo temporal y pega su ruta.

command-write-screen-file-open-html = Copiar pantalla como HTML en un archivo temporal y abrirlo
    .description = Copia el contenido de la pantalla como HTML en un archivo temporal y lo abre.

command-write-screen-file-copy-vt = Copiar pantalla como secuencias ANSI en un archivo temporal y copiar ruta
    .description = Copia el contenido de la pantalla como secuencias de escape ANSI en un archivo temporal y copia su ruta al portapapeles.

command-write-screen-file-paste-vt = Copiar pantalla como secuencias ANSI en un archivo temporal y pegar ruta
    .description = Copia el contenido de la pantalla como secuencias de escape ANSI en un archivo temporal y pega su ruta.

command-write-screen-file-open-vt = Copiar pantalla como secuencias ANSI en un archivo temporal y abrirlo
    .description = Copia el contenido de la pantalla como secuencias de escape ANSI en un archivo temporal y lo abre.

command-write-selection-file-copy = Copiar selección en un archivo temporal y copiar ruta
    .description = Copia el contenido de la selección en un archivo temporal y copia su ruta al portapapeles.

command-write-selection-file-paste = Copiar selección en un archivo temporal y pegar ruta
    .description = Copia el contenido de la selección en un archivo temporal y pega su ruta.

command-write-selection-file-open = Copiar selección en un archivo temporal y abrirlo
    .description = Copia el contenido de la selección en un archivo temporal y lo abre.

command-write-selection-file-copy-html = Copiar selección como HTML en un archivo temporal y copiar ruta
    .description = Copia el contenido de la selección como HTML en un archivo temporal y copia su ruta al portapapeles.

command-write-selection-file-paste-html = Copiar selección como HTML en un archivo temporal y pegar ruta
    .description = Copia el contenido de la selección como HTML en un archivo temporal y pega su ruta.

command-write-selection-file-open-html = Copiar selección como HTML en un archivo temporal y abrirlo
    .description = Copia el contenido de la selección como HTML en un archivo temporal y lo abre.

command-write-selection-file-copy-vt = Copiar selección como secuencias ANSI en un archivo temporal y copiar ruta
    .description = Copia el contenido de la selección como secuencias de escape ANSI en un archivo temporal y copia su ruta al portapapeles.

command-write-selection-file-paste-vt = Copiar selección como secuencias ANSI en un archivo temporal y pegar ruta
    .description = Copia el contenido de la selección como secuencias de escape ANSI en un archivo temporal y pega su ruta.

command-write-selection-file-open-vt = Copiar selección como secuencias ANSI en un archivo temporal y abrirlo
    .description = Copia el contenido de la selección como secuencias de escape ANSI en un archivo temporal y lo abre.

command-new-window = Nueva ventana
    .description = Abre una nueva ventana.

command-new-tab = Nueva pestaña
    .description = Abre una nueva pestaña.

command-move-tab-left = Mover pestaña a la izquierda
    .description = Mueve la pestaña actual a la izquierda.

command-move-tab-right = Mover pestaña a la derecha
    .description = Mueve la pestaña actual a la derecha.

command-move-tab-to-new-window = Mover pestaña a una nueva ventana
    .description = Mueve la pestaña actual a una nueva ventana.

command-toggle-tab-overview = Mostrar/ocultar pestañas abiertas
    .description = Muestra u oculta la vista de pestañas abiertas.

command-prompt-surface-title = Cambiar título de la terminal…
    .description = Solicita un nuevo título para la terminal actual.

command-prompt-tab-title = Cambiar título de la pestaña…
    .description = Solicita un nuevo título para la pestaña actual.

command-prompt-window-title = Cambiar título de la ventana…

command-new-split-left = Dividir hacia la izquierda
    .description = Divide la terminal a la izquierda.

command-new-split-right = Dividir hacia la derecha
    .description = Divide la terminal a la derecha.

command-new-split-up = Dividir arriba
    .description = Divide la terminal hacia arriba.

command-new-split-down = Dividir abajo
    .description = Divide la terminal hacia abajo.

command-goto-split-previous = Enfocar división: anterior
    .description = Enfoca la división anterior, si la hay.

command-goto-split-next = Enfocar división: siguiente
    .description = Enfoca la división siguiente, si la hay.

command-goto-split-left = Enfocar división: izquierda
    .description = Enfoca la división a la izquierda, si existe.

command-goto-split-right = Enfocar división: derecha
    .description = Enfoca la división a la derecha, si existe.

command-goto-split-up = Enfocar división: arriba
    .description = Enfoca la división por encima, si existe.

command-goto-split-down = Enfocar división: abajo
    .description = Enfoca la división por debajo, si existe.

command-goto-window-previous = Enfocar ventana: anterior
    .description = Enfoca la ventana anterior, si la hay.

command-goto-window-next = Enfocar ventana: siguiente
    .description = Enfoca la ventana siguiente, si la hay.

command-toggle-split-zoom = Alternar zoom de división
    .description = Alterna el estado del zoom de la división actual.

command-toggle-readonly = Alternar modo de solo lectura
    .description = Alterna el modo de solo lectura para la terminal actual.

command-equalize-splits = Igualar divisiones
    .description = Iguala el tamaño de todas las divisiones.

command-reset-window-size = Restablecer tamaño de ventana
    .description = Restablece el tamaño de la ventana al valor predeterminado.

command-inspector-toggle = Alternar inspector
    .description = Alterna el inspector.

command-show-gtk-inspector = Mostrar el inspector GTK
    .description = Muestra el inspector GTK.

command-show-on-screen-keyboard = Mostrar teclado en pantalla
    .description = Muestra el teclado en pantalla, si está presente.

command-open-config-os-open = Abrir configuración en el editor predeterminado del sistema operativo
    .description = Abre el archivo de configuración con el editor predeterminado del sistema operativo.

command-open-config-new-window = Abrir configuración en una nueva ventana de terminal
    .description = Abre el archivo de configuración en una nueva ventana usando $EDITOR o $VISUAL.

command-reload-config = Recargar configuración
    .description = Recarga el archivo de configuración.

command-close-surface = Cerrar terminal
    .description = Cierra la terminal actual.

command-close-tab-this = Cerrar pestaña
    .description = Cierra la pestaña actual.

command-close-tab-other = Cerrar otras pestañas
    .description = Cierra todas las pestañas en esta ventana excepto la actual.

command-close-tab-right = Cerrar pestañas a la derecha
    .description = Cierra todas las pestañas a la derecha de la actual.

command-close-window = Cerrar ventana
    .description = Cierra la ventana actual.

command-close-all-windows = Cerrar todas las ventanas
    .description = Cierra todas las ventanas.

command-toggle-maximize = Maximizar/restaurar ventana
    .description = Alterna el estado maximizado de la ventana actual.

command-toggle-fullscreen = Alternar pantalla completa
    .description = Alterna el estado de pantalla completa de la ventana actual.

command-toggle-window-decorations = Alternar decoraciones de ventana
    .description = Alterna las decoraciones de la ventana.

command-toggle-window-float-on-top = Alternar ventana flotante
    .description = Alterna si la ventana actual se mantiene sobre las demás.

command-toggle-secure-input = Alternar entrada segura
    .description = Alterna el modo de entrada segura.

command-toggle-mouse-reporting = Alternar reporte de eventos del mouse
    .description = Alterna si los eventos del mouse se envían a las aplicaciones de terminal.

command-toggle-background-opacity = Alternar opacidad del fondo
    .description = Alterna la opacidad del fondo de una ventana que se abrió con transparencia.

command-check-for-updates = Buscar actualizaciones
    .description = Busca actualizaciones de la aplicación.

command-undo = Deshacer
    .description = Deshace la última acción.

command-redo = Rehacer
    .description = Rehace la última acción deshecha.

command-quit = Salir
    .description = Sale de la aplicación.

command-text-ghost =
    .description = Poné un pequeño { -app-name } en tu terminal.
