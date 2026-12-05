### German translations for com.mitchellh.ghostty package
### German translation for com.mitchellh.ghostty.
### Copyright (C) 2025 Mitchell Hashimoto, Ghostty contributors
### This file is distributed under the same license as the com.mitchellh.ghostty package.
### Robin Pfäffle <r@rpfaeffle.com>, 2025.
### Jan Klass <kissaki@posteo.de>, 2026.
### Klaus Hipp <khipp@users.noreply.github.com>, 2026.
### derVedro unter Druck <dervedro@googlemail.com>, 2026.

# The product name, so that a language which declines or transliterates it
# can do so once, here, rather than in every message that uses it.
-app-name = Ghostty

about-dialog =
    .developer-name = { -app-name }-Entwickler

global-keybind-unavailable = Globale Tastenkombination nicht verfügbar
    .revoked = Die Tastenkombination wurde vom System widerrufen.
    .denied = Das System hat die Tastenkombination abgelehnt.

export-io-events-dialog = Terminal-IO-Ereignisse exportieren
    .accept = Exportieren
    .cancel = Abbrechen

config-editor-window-title = Konfigurationsdatei wird bearbeitet { $path }

clipboard-confirm-dialog = Zugriff auf die Zwischenablage gewähren
    .deny = Nicht erlauben
    .allow = Erlauben
    .write-body = Eine Anwendung versucht in die Zwischenablage zu schreiben. Der aktuelle Inhalt der Zwischenablage wird unten angezeigt.
    .read-body = Eine Anwendung versucht von der Zwischenablage zu lesen. Der aktuelle Inhalt der Zwischenablage wird unten angezeigt.
    .unsafe-paste-heading = Achtung: Möglicherweise unsicheres Einfügen
    .unsafe-paste-body = Diesen Text in das Terminal einzufügen könnte möglicherweise gefährlich sein. Es scheint, dass Anweisungen ausgeführt werden könnten.
    .remember = Auswahl für diesen Bereich beibehalten
    .remember-hint = Lade die Konfiguration erneut, um diese Eingabeaufforderung erneut anzuzeigen

close-confirm-dialog =
    { $target ->
        [app] { -app-name } schließen?
        [tab] Tab schließen?
        [window] Fenster schließen?
       *[surface] Bereich schließen?
    }
    .body =
        { $target ->
            [app] Alle Terminalsitzungen werden beendet.
            [tab] Alle Terminalsitzungen in diesem Tab werden beendet.
            [window] Alle Terminalsitzungen in diesem Fenster werden beendet.
           *[surface] Der aktuell laufende Prozess in diesem Bereich wird beendet.
        }
    .cancel = Abbrechen
    .close = Schließen

command-palette =
    .placeholder = Einen Befehl ausführen…

command-finished-notification =
    .finished = Befehl abgeschlossen
    .succeeded = Befehl erfolgreich
    .failed = Befehl fehlgeschlagen

child-exited-banner =
    .succeeded = Befehl erfolgreich
    .failed = Befehl fehlgeschlagen
    .close = Schließen

config-errors-dialog = Konfigurationsfehler
    .body = Ein oder mehrere Konfigurationsfehler wurden gefunden. Bitte überprüfe die untenstehenden Fehler und lade entweder deine Konfiguration erneut oder ignoriere die Fehler.
    .ignore = Ignorieren
    .reload = Konfiguration neu laden

debug-warning = ⚠️ Du verwendest einen Debug Build von { -app-name }! Die Leistung wird reduziert sein.

inspector-window = { -app-name }: Terminalinspektor

search-overlay =
    .placeholder = Suchen…
    .previous = Vorherige Übereinstimmung
    .next = Nächste Übereinstimmung
    .close = Schließen

surface-error-page = Oh nein.
    .description = Es kann kein OpenGL-Kontext für das Rendering abgerufen werden.

surface-read-only = Schreibgeschützt
    .tooltip = Dieses Terminal befindet sich im schreibgeschützten Modus. Du kannst den Inhalt weiterhin anzeigen, auswählen und durchscrollen, es werden jedoch keine Eingabeereignisse an die laufende Anwendung gesendet.

surface-context-menu =
    .copy = Kopieren
    .paste = Einfügen
    .notify-on-next-command-finish = Nach Befehlsende melden
    .clear = Leeren
    .reset = Zurücksetzen
    .split = Bereich
    .change-title = Bereichtitel ändern…
    .split-up = Nach oben teilen
    .split-down = Nach unten teilen
    .split-left = Nach links teilen
    .split-right = Nach rechts teilen
    .close-split = Bereich schließen
    .tab = Tab
    .change-tab-title = Tabtitel ändern…
    .new-tab = Neuer Tab
    .close-tab = Tab schließen
    .window = Fenster
    .change-window-title = Fenstertitel ändern…
    .new-window = Neues Fenster
    .close-window = Fenster schließen
    .config = Konfiguration
    .open-config = Konfiguration im Standardeditor des Betriebssystems öffnen
    .open-config-new-window = Konfiguration in neuem Fenster öffnen
    .reload-config = Konfiguration neu laden

tab-color-dialog =
    .cancel = Abbrechen

title-dialog =
    { $target ->
        [tab] Tab-Titel ändern
        [window] Fenstertitel ändern
       *[surface] Terminaltitel bearbeiten
    }
    .body = Leer lassen, um den Standardtitel wiederherzustellen.
    .cancel = Abbrechen
    .ok = OK

window-header =
    .new-tab = Neuer Tab
    .new-split = Neuer Bereich
    .view-open-tabs = Offene Tabs einblenden
    .main-menu = Hauptmenü

window-toast =
    .config-reloaded = Konfiguration wurde neu geladen
    .copied = In die Zwischenablage kopiert
    .cleared = Zwischenablage geleert

window-split-menu =
    .split-up = Nach oben teilen
    .split-down = Nach unten teilen
    .split-left = Nach links teilen
    .split-right = Nach rechts teilen

window-main-menu =
    .copy = Kopieren
    .paste = Einfügen
    .change-window-title = Fenstertitel ändern…
    .new-window = Neues Fenster
    .close-window = Fenster schließen
    .change-tab-title = Tabtitel ändern…
    .new-tab = Neuer Tab
    .close-tab = Tab schließen
    .split = Bereich
    .change-title = Bereichtitel ändern…
    .split-up = Nach oben teilen
    .split-down = Nach unten teilen
    .split-left = Nach links teilen
    .split-right = Nach rechts teilen
    .clear = Leeren
    .reset = Zurücksetzen
    .command-palette = Befehlspalette
    .terminal-inspector = Terminalinspektor
    .config = Konfiguration
    .open-config = Konfiguration im Standardeditor des Betriebssystems öffnen
    .open-config-new-window = Konfiguration in neuem Fenster öffnen
    .reload-config = Konfiguration neu laden
    .about = Über { -app-name }
    .quit = Beenden

window-tab-menu =
    .change-tab-title = Tabtitel ändern…

command-reset = Terminal zurücksetzen
    .description = Terminal auf einen sauberen Zustand zurücksetzen.

command-copy-to-clipboard-mixed = In die Zwischenablage kopieren
    .description = Ausgewählten Text formatiert und unformatiert in die Zwischenablage kopieren.

command-copy-to-clipboard-plain = Auswahl als Reintext in die Zwischenablage kopieren
    .description = Auswahl unformatiert in die Zwischenablage kopieren.

command-copy-to-clipboard-vt = Auswahl als ANSI in die Zwischenablage kopieren
    .description = Auswahl als ANSI-Escapesequenzen in die Zwischenablage kopieren.

command-copy-to-clipboard-html = Auswahl als HTML in die Zwischenablage kopieren
    .description = Auswahl als HTML in die Zwischenablage kopieren.

command-copy-url-to-clipboard = URL in die Zwischenablage kopieren
    .description = URL unter dem Cursor in die Zwischenablage kopieren.

command-copy-title-to-clipboard = Terminaltitel in die Zwischenablage kopieren
    .description = Terminaltitel in die Zwischenablage kopieren. Wenn kein Terminaltitel festgelegt ist, hat dies keine Auswirkung.

command-paste-from-clipboard = Aus der Zwischenablage einfügen
    .description = Inhalt aus der Zwischenablage einfügen.

command-paste-from-selection = Aus der Auswahl einfügen
    .description = Inhalt aus der Auswahl-Zwischenablage einfügen.

command-start-search = Suche starten
    .description = Suche starten, falls noch keine aktiv ist.

command-search-selection = Auswahl suchen
    .description = Suche nach der aktuellen Auswahl starten.

command-end-search = Suche beenden
    .description = Aktuelle Suche beenden und Suchmaske ausblenden.

command-navigate-search-next = Nächstes Suchergebnis
    .description = Zum nächsten Suchergebnis wechseln.

command-navigate-search-previous = Vorheriges Suchergebnis
    .description = Zum vorherigen Suchergebnis wechseln.

command-increase-font-size = Schriftgröße erhöhen
    .description = Schriftgröße um 1 Punkt erhöhen.

command-decrease-font-size = Schriftgröße verringern
    .description = Schriftgröße um 1 Punkt verringern.

command-reset-font-size = Schriftgröße zurücksetzen
    .description = Schriftgröße auf die Standardeinstellung zurücksetzen.

command-clear-screen = Bildschirm leeren
    .description = Bildschirm und Ausgabeverlauf leeren.

command-select-all = Alles auswählen
    .description = Gesamte Ausgabe auswählen.

command-scroll-to-top = Zum Anfang scrollen
    .description = Zum Anfang der Ausgabe scrollen.

command-scroll-to-bottom = Zum Ende scrollen
    .description = Zum Ende der Ausgabe scrollen.

command-scroll-to-selection = Zur Auswahl scrollen
    .description = Zum ausgewählten Text scrollen.

command-scroll-page-up = Seite nach oben scrollen
    .description = Um eine Seite nach oben scrollen.

command-scroll-page-down = Seite nach unten scrollen
    .description = Um eine Seite nach unten scrollen.

command-write-screen-file-copy = Ausgabe in temporäre Datei kopieren und Pfad kopieren
    .description = Ausgabe in eine temporäre Datei kopieren und Pfad in die Zwischenablage kopieren.

command-write-screen-file-paste = Ausgabe in temporäre Datei kopieren und Pfad einfügen
    .description = Ausgabe in eine temporäre Datei kopieren und Pfad zur Datei einfügen.

command-write-screen-file-open = Ausgabe in temporäre Datei kopieren und öffnen
    .description = Ausgabe in eine temporäre Datei kopieren und öffnen.

command-write-screen-file-copy-html = Ausgabe als HTML in temporäre Datei kopieren und Pfad kopieren
    .description = Ausgabe als HTML in eine temporäre Datei kopieren und Pfad in die Zwischenablage kopieren.

command-write-screen-file-paste-html = Ausgabe als HTML in temporäre Datei kopieren und Pfad einfügen
    .description = Ausgabe als HTML in eine temporäre Datei kopieren und Pfad zur Datei einfügen.

command-write-screen-file-open-html = Ausgabe als HTML in temporäre Datei kopieren und öffnen
    .description = Ausgabe als HTML in eine temporäre Datei kopieren und öffnen.

command-write-screen-file-copy-vt = Ausgabe als ANSI in temporäre Datei kopieren und Pfad kopieren
    .description = Ausgabe als ANSI-Escapesequenzen in eine temporäre Datei kopieren und Pfad in die Zwischenablage kopieren.

command-write-screen-file-paste-vt = Ausgabe als ANSI in temporäre Datei kopieren und Pfad einfügen
    .description = Ausgabe als ANSI-Escapesequenzen in eine temporäre Datei kopieren und Pfad zur Datei einfügen.

command-write-screen-file-open-vt = Ausgabe als ANSI in temporäre Datei kopieren und öffnen
    .description = Ausgabe als ANSI-Escapesequenzen in eine temporäre Datei kopieren und öffnen.

command-write-selection-file-copy = Auswahl in temporäre Datei kopieren und Pfad kopieren
    .description = Auswahl in eine temporäre Datei kopieren und Pfad in die Zwischenablage kopieren.

command-write-selection-file-paste = Auswahl in temporäre Datei kopieren und Pfad einfügen
    .description = Auswahl in eine temporäre Datei kopieren und Pfad zur Datei einfügen.

command-write-selection-file-open = Auswahl in temporäre Datei kopieren und öffnen
    .description = Auswahl in eine temporäre Datei kopieren und öffnen.

command-write-selection-file-copy-html = Auswahl als HTML in temporäre Datei kopieren und Pfad kopieren
    .description = Auswahl als HTML in eine temporäre Datei kopieren und Pfad in die Zwischenablage kopieren.

command-write-selection-file-paste-html = Auswahl als HTML in temporäre Datei kopieren und Pfad einfügen
    .description = Auswahl als HTML in eine temporäre Datei kopieren und Pfad zur Datei einfügen.

command-write-selection-file-open-html = Auswahl als HTML in temporäre Datei kopieren und öffnen
    .description = Auswahl als HTML in eine temporäre Datei kopieren und öffnen.

command-write-selection-file-copy-vt = Auswahl als ANSI in temporäre Datei kopieren und Pfad kopieren
    .description = Auswahl als ANSI-Escapesequenzen in eine temporäre Datei kopieren und Pfad in die Zwischenablage kopieren.

command-write-selection-file-paste-vt = Auswahl als ANSI in temporäre Datei kopieren und Pfad einfügen
    .description = Auswahl als ANSI-Escapesequenzen in eine temporäre Datei kopieren und Pfad zur Datei einfügen.

command-write-selection-file-open-vt = Auswahl als ANSI in temporäre Datei kopieren und öffnen
    .description = Auswahl als ANSI-Escapesequenzen in eine temporäre Datei kopieren und öffnen.

command-new-window = Neues Fenster
    .description = Neues Fenster öffnen.

command-new-tab = Neuer Tab
    .description = Neuen Tab öffnen.

command-move-tab-left = Tab nach links verschieben
    .description = Aktuellen Tab nach links verschieben.

command-move-tab-right = Tab nach rechts verschieben
    .description = Aktuellen Tab nach rechts verschieben.

command-move-tab-to-new-window = Tab in neues Fenster verschieben
    .description = Aktuellen Tab in ein neues Fenster verschieben.

command-toggle-tab-overview = Tab-Übersicht umschalten
    .description = Tab-Übersicht umschalten.

command-prompt-surface-title = Terminaltitel ändern…
    .description = Neuen Titel für das aktuelle Terminal eingeben.

command-prompt-tab-title = Tabtitel ändern…
    .description = Neuen Titel für den aktuellen Tab eingeben.

command-prompt-window-title = Fenstertitel ändern…

command-new-split-left = Nach links teilen
    .description = Bereich nach links teilen.

command-new-split-right = Nach rechts teilen
    .description = Bereich nach rechts teilen.

command-new-split-up = Nach oben teilen
    .description = Bereich nach oben teilen.

command-new-split-down = Nach unten teilen
    .description = Bereich nach unten teilen.

command-goto-split-previous = Zum vorherigen Bereich wechseln
    .description = Zum vorherigen Bereich wechseln, falls vorhanden.

command-goto-split-next = Zum nächsten Bereich wechseln
    .description = Zum nächsten Bereich wechseln, falls vorhanden.

command-goto-split-left = Zum linken Bereich wechseln
    .description = Zum linken Bereich wechseln, falls vorhanden.

command-goto-split-right = Zum rechten Bereich wechseln
    .description = Zum rechten Bereich wechseln, falls vorhanden.

command-goto-split-up = Zum oberen Bereich wechseln
    .description = Zum oberen Bereich wechseln, falls vorhanden.

command-goto-split-down = Zum unteren Bereich wechseln
    .description = Zum unteren Bereich wechseln, falls vorhanden.

command-goto-window-previous = Zum vorherigen Fenster wechseln
    .description = Zum vorherigen Fenster wechseln, falls vorhanden.

command-goto-window-next = Zum nächsten Fenster wechseln
    .description = Zum nächsten Fenster wechseln, falls vorhanden.

command-toggle-split-zoom = Bereichs-Zoom umschalten
    .description = Zoom des aktuellen Bereichs umschalten.

command-toggle-readonly = Schreibgeschützten Modus umschalten
    .description = Schreibgeschützten Modus für den aktuellen Bereich umschalten.

command-equalize-splits = Bereiche angleichen
    .description = Größe aller Bereiche angleichen.

command-reset-window-size = Fenstergröße zurücksetzen
    .description = Fenstergröße auf die Standardeinstellung zurücksetzen.

command-inspector-toggle = Inspektor umschalten
    .description = Inspektor umschalten.

command-show-gtk-inspector = GTK-Inspektor anzeigen
    .description = GTK-Inspektor anzeigen.

command-show-on-screen-keyboard = Bildschirmtastatur anzeigen
    .description = Bildschirmtastatur anzeigen, falls vorhanden.

command-open-config-os-open = Konfiguration im Standardeditor öffnen
    .description = Konfigurationsdatei im Standardeditor öffnen.

command-open-config-new-window = Konfiguration in neuem Terminalfenster öffnen
    .description = Konfigurationsdatei in einem neuen Fenster mit $EDITOR oder $VISUAL öffnen.

command-reload-config = Konfiguration neu laden
    .description = Konfigurationsdatei neu laden.

command-close-surface = Terminal schließen
    .description = Aktuelles Terminal schließen.

command-close-tab-this = Tab schließen
    .description = Aktuellen Tab schließen.

command-close-tab-other = Andere Tabs schließen
    .description = Alle anderen Tabs in diesem Fenster schließen.

command-close-tab-right = Tabs rechts schließen
    .description = Alle Tabs rechts vom aktuellen schließen.

command-close-window = Fenster schließen
    .description = Aktuelles Fenster schließen.

command-close-all-windows = Alle Fenster schließen
    .description = Alle Fenster schließen.

command-toggle-maximize = Maximieren umschalten
    .description = Maximierten Zustand des aktuellen Fensters umschalten.

command-toggle-fullscreen = Vollbild umschalten
    .description = Vollbildmodus des aktuellen Fensters umschalten.

command-toggle-window-decorations = Fensterdekorationen umschalten
    .description = Fensterdekorationen umschalten.

command-toggle-window-float-on-top = Immer im Vordergrund umschalten
    .description = Das aktuelle Fenster im Vordergrund fixieren oder lösen.

command-toggle-secure-input = Sicheren Eingabemodus umschalten
    .description = Sicheren Eingabemodus umschalten.

command-toggle-mouse-reporting = Mausereignisweiterleitung umschalten
    .description = Weiterleitung von Mausereignissen an Terminalanwendungen umschalten.

command-toggle-background-opacity = Hintergrundtransparenz umschalten
    .description = Hintergrundtransparenz eines Fensters umschalten, das transparent gestartet wurde.

command-check-for-updates = Auf Updates prüfen
    .description = Auf Updates für die Anwendung prüfen.

command-undo = Rückgängig
    .description = Letzte Aktion rückgängig machen.

command-redo = Wiederholen
    .description = Letzte rückgängig gemachte Aktion wiederholen.

command-quit = Beenden
    .description = Anwendung beenden.

command-text-ghost =
    .description = Einen kleinen { -app-name } in dein Terminal setzen.
