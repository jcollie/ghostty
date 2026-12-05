### French translations for com.mitchellh.ghostty package.
### Copyright (C) 2025 Mitchell Hashimoto, Ghostty contributors
### This file is distributed under the same license as the com.mitchellh.ghostty package.
### Kirwiisp <swiip__@hotmail.com>, 2025.
### Gerry Agbobada <gerry@gagbo.net>, 2026.
### Pangoraw <naydex.mc+github@gmail.com>, 2026.
### flou <flou@proton.me>, 2026.

# The product name, so that a language which declines or transliterates it
# can do so once, here, rather than in every message that uses it.
-app-name = Ghostty

about-dialog =
    .developer-name = Les développeurs de { -app-name }

global-keybind-unavailable = Raccourci clavier global indisponible
    .revoked = Le raccourci clavier a été révoqué par le système.
    .denied = Le raccourci clavier a été refusé par le système.

export-io-events-dialog = Exporter les événements d'E/S du terminal
    .accept = Exporter
    .cancel = Annuler

config-editor-window-title = Modification du fichier de configuration { $path }

clipboard-confirm-dialog = Autoriser l'accès au presse-papiers
    .deny = Refuser
    .allow = Autoriser
    .write-body = Une application essaie d'écrire dans le presse-papiers. Le contenu actuel du presse-papiers est affiché ci-dessous.
    .read-body = Une application essaie de lire depuis le presse-papiers. Le contenu actuel du presse-papiers est affiché ci-dessous.
    .unsafe-paste-heading = Attention : collage potentiellement dangereux
    .unsafe-paste-body = Coller ce texte dans le terminal pourrait être dangereux, il semblerait que certaines commandes pourraient être exécutées.
    .remember = Mémoriser le choix pour ce panneau
    .remember-hint = Recharger la configuration pour afficher à nouveau ce message

close-confirm-dialog =
    { $target ->
        [app] Quitter { -app-name } ?
        [tab] Fermer l'onglet ?
        [window] Fermer la fenêtre ?
       *[surface] Fermer le panneau ?
    }
    .body =
        { $target ->
            [app] Toutes les sessions du terminal vont être arrêtées.
            [tab] Toutes les sessions de cet onglet vont être arrêtées.
            [window] Toutes les sessions de cette fenêtre vont être arrêtées.
           *[surface] Le processus en cours dans ce panneau va être arrêté.
        }
    .cancel = Annuler
    .close = Fermer

command-palette =
    .placeholder = Exécuter une commande…

command-finished-notification =
    .finished = Commande terminée
    .succeeded = Commande exécutée avec succès
    .failed = Échec de la commande

child-exited-banner =
    .succeeded = Commande exécutée avec succès
    .failed = Échec de la commande
    .close = Fermer

config-errors-dialog = Erreurs de configuration
    .body = Une ou plusieurs erreurs de configuration ont été détectées. Veuillez examiner les erreurs ci-dessous, puis recharger votre configuration ou ignorer ces erreurs.
    .ignore = Ignorer
    .reload = Recharger la configuration

debug-warning = ⚠️ Vous utilisez une version de débogage de { -app-name } ! Les performances seront dégradées.

inspector-window = { -app-name } : Inspecteur de terminal

search-overlay =
    .placeholder = Rechercher…
    .previous = Résultat précédent
    .next = Résultat suivant
    .close = Fermer

surface-error-page = Oh, non.
    .description = Impossible d'obtenir un contexte OpenGL pour le rendu.

surface-read-only = Lecture seule
    .tooltip = Ce terminal est en mode lecture seule. Vous pouvez encore voir, sélectionner, et faire défiler son contenu, mais aucune entrée ne sera envoyée à l'application en cours.

surface-context-menu =
    .copy = Copier
    .paste = Coller
    .notify-on-next-command-finish = Notifier à la fin de la prochaine commande
    .clear = Effacer
    .reset = Réinitialiser
    .split = Créer un panneau
    .change-title = Changer le titre…
    .split-up = Diviser vers le haut
    .split-down = Diviser vers le bas
    .split-left = Diviser vers la gauche
    .split-right = Diviser vers la droite
    .close-split = Fermer le panneau
    .tab = Onglet
    .change-tab-title = Changer le titre de l'onglet…
    .new-tab = Nouvel onglet
    .close-tab = Fermer l'onglet
    .window = Fenêtre
    .change-window-title = Changer le titre de la fenêtre…
    .new-window = Nouvelle fenêtre
    .close-window = Fermer la fenêtre
    .config = Config
    .open-config = Ouvrir la configuration dans l'éditeur du système
    .open-config-new-window = Ouvrir la configuration dans une nouvelle fenêtre
    .reload-config = Recharger la configuration

tab-color-dialog =
    .cancel = Annuler

title-dialog =
    { $target ->
        [tab] Changer le titre de l'onglet
        [window] Changer le titre de la fenêtre
       *[surface] Changer le titre du terminal
    }
    .body = Laisser vide pour restaurer le titre par défaut.
    .cancel = Annuler
    .ok = OK

window-header =
    .new-tab = Nouvel onglet
    .new-split = Nouveau panneau
    .view-open-tabs = Voir les onglets ouverts
    .main-menu = Menu principal

window-toast =
    .config-reloaded = Configuration rechargée
    .copied = Copié dans le presse-papiers
    .cleared = Presse-papiers vidé

window-split-menu =
    .split-up = Diviser vers le haut
    .split-down = Diviser vers le bas
    .split-left = Diviser vers la gauche
    .split-right = Diviser vers la droite

window-main-menu =
    .copy = Copier
    .paste = Coller
    .change-window-title = Changer le titre de la fenêtre…
    .new-window = Nouvelle fenêtre
    .close-window = Fermer la fenêtre
    .change-tab-title = Changer le titre de l'onglet…
    .new-tab = Nouvel onglet
    .close-tab = Fermer l'onglet
    .split = Créer un panneau
    .change-title = Changer le titre…
    .split-up = Diviser vers le haut
    .split-down = Diviser vers le bas
    .split-left = Diviser vers la gauche
    .split-right = Diviser vers la droite
    .clear = Effacer
    .reset = Réinitialiser
    .command-palette = Palette de commandes
    .terminal-inspector = Inspecteur de terminal
    .config = Config
    .open-config = Ouvrir la configuration dans l'éditeur du système
    .open-config-new-window = Ouvrir la configuration dans une nouvelle fenêtre
    .reload-config = Recharger la configuration
    .about = À propos de { -app-name }
    .quit = Quitter

window-tab-menu =
    .change-tab-title = Changer le titre de l'onglet…

command-reset = Réinitialiser le terminal
    .description = Réinitialiser le terminal à un état propre.

command-copy-to-clipboard-mixed = Copier dans le presse-papiers
    .description = Copier le texte sélectionné dans le presse-papiers aux formats brut et mis en forme.

command-copy-to-clipboard-plain = Copier la sélection en texte brut dans le presse-papiers
    .description = Copier le texte sélectionné en texte brut dans le presse-papiers.

command-copy-to-clipboard-vt = Copier la sélection en séquences ANSI dans le presse-papiers
    .description = Copier le texte sélectionné en séquences d'échappement ANSI dans le presse-papiers.

command-copy-to-clipboard-html = Copier la sélection en HTML dans le presse-papiers
    .description = Copier le texte sélectionné en HTML dans le presse-papiers.

command-copy-url-to-clipboard = Copier l'URL dans le presse-papiers
    .description = Copier l'URL sous le curseur dans le presse-papiers.

command-copy-title-to-clipboard = Copier le titre du terminal dans le presse-papiers
    .description = Copier le titre du terminal dans le presse-papiers. Si le titre du terminal n'est pas défini, cela n'a aucun effet.

command-paste-from-clipboard = Coller depuis le presse-papiers
    .description = Coller le contenu du presse-papiers principal.

command-paste-from-selection = Coller depuis la sélection
    .description = Coller le contenu du presse-papiers de sélection.

command-start-search = Démarrer la recherche
    .description = Démarrer une recherche si aucune n'est déjà active.

command-search-selection = Rechercher la sélection
    .description = Démarrer une recherche pour la sélection de texte actuelle.

command-end-search = Terminer la recherche
    .description = Terminer la recherche en cours s'il y en a une et masquer les éléments d'interface.

command-navigate-search-next = Résultat de recherche suivant
    .description = Aller au résultat de recherche suivant, s'il y en a un.

command-navigate-search-previous = Résultat de recherche précédent
    .description = Aller au résultat de recherche précédent, s'il y en a un.

command-increase-font-size = Augmenter la taille de la police
    .description = Augmenter la taille de la police d'un point.

command-decrease-font-size = Diminuer la taille de la police
    .description = Diminuer la taille de la police d'un point.

command-reset-font-size = Réinitialiser la taille de la police
    .description = Réinitialiser la taille de la police à sa valeur par défaut.

command-clear-screen = Effacer l'écran
    .description = Effacer l'écran et l'historique de défilement.

command-select-all = Tout sélectionner
    .description = Sélectionner tout le texte à l'écran.

command-scroll-to-top = Faire défiler vers le haut
    .description = Faire défiler jusqu'en haut de l'écran.

command-scroll-to-bottom = Faire défiler vers le bas
    .description = Faire défiler jusqu'en bas de l'écran.

command-scroll-to-selection = Faire défiler vers la sélection
    .description = Faire défiler jusqu'au texte sélectionné.

command-scroll-page-up = Faire défiler d'une page vers le haut
    .description = Faire défiler l'écran d'une page vers le haut.

command-scroll-page-down = Faire défiler d'une page vers le bas
    .description = Faire défiler l'écran d'une page vers le bas.

command-write-screen-file-copy = Copier l'écran dans un fichier temporaire et copier le chemin
    .description = Copier le contenu de l'écran dans un fichier temporaire et copier le chemin dans le presse-papiers.

command-write-screen-file-paste = Copier l'écran dans un fichier temporaire et coller le chemin
    .description = Copier le contenu de l'écran dans un fichier temporaire et coller le chemin du fichier.

command-write-screen-file-open = Copier l'écran dans un fichier temporaire et l'ouvrir
    .description = Copier le contenu de l'écran dans un fichier temporaire et l'ouvrir.

command-write-screen-file-copy-html = Copier l'écran en HTML dans un fichier temporaire et copier le chemin
    .description = Copier le contenu de l'écran en HTML dans un fichier temporaire et copier le chemin dans le presse-papiers.

command-write-screen-file-paste-html = Copier l'écran en HTML dans un fichier temporaire et coller le chemin
    .description = Copier le contenu de l'écran en HTML dans un fichier temporaire et coller le chemin du fichier.

command-write-screen-file-open-html = Copier l'écran en HTML dans un fichier temporaire et l'ouvrir
    .description = Copier le contenu de l'écran en HTML dans un fichier temporaire et l'ouvrir.

command-write-screen-file-copy-vt = Copier l'écran en séquences ANSI dans un fichier temporaire et copier le chemin
    .description = Copier le contenu de l'écran en séquences d'échappement ANSI dans un fichier temporaire et copier le chemin dans le presse-papiers.

command-write-screen-file-paste-vt = Copier l'écran en séquences ANSI dans un fichier temporaire et coller le chemin
    .description = Copier le contenu de l'écran en séquences d'échappement ANSI dans un fichier temporaire et coller le chemin du fichier.

command-write-screen-file-open-vt = Copier l'écran en séquences ANSI dans un fichier temporaire et l'ouvrir
    .description = Copier le contenu de l'écran en séquences d'échappement ANSI dans un fichier temporaire et l'ouvrir.

command-write-selection-file-copy = Copier la sélection dans un fichier temporaire et copier le chemin
    .description = Copier le contenu de la sélection dans un fichier temporaire et copier le chemin dans le presse-papiers.

command-write-selection-file-paste = Copier la sélection dans un fichier temporaire et coller le chemin
    .description = Copier le contenu de la sélection dans un fichier temporaire et coller le chemin du fichier.

command-write-selection-file-open = Copier la sélection dans un fichier temporaire et l'ouvrir
    .description = Copier le contenu de la sélection dans un fichier temporaire et l'ouvrir.

command-write-selection-file-copy-html = Copier la sélection en HTML dans un fichier temporaire et copier le chemin
    .description = Copier le contenu de la sélection en HTML dans un fichier temporaire et copier le chemin dans le presse-papiers.

command-write-selection-file-paste-html = Copier la sélection en HTML dans un fichier temporaire et coller le chemin
    .description = Copier le contenu de la sélection en HTML dans un fichier temporaire et coller le chemin du fichier.

command-write-selection-file-open-html = Copier la sélection en HTML dans un fichier temporaire et l'ouvrir
    .description = Copier le contenu de la sélection en HTML dans un fichier temporaire et l'ouvrir.

command-write-selection-file-copy-vt = Copier la sélection en séquences ANSI dans un fichier temporaire et copier le chemin
    .description = Copier le contenu de la sélection en séquences d'échappement ANSI dans un fichier temporaire et copier le chemin dans le presse-papiers.

command-write-selection-file-paste-vt = Copier la sélection en séquences ANSI dans un fichier temporaire et coller le chemin
    .description = Copier le contenu de la sélection en séquences d'échappement ANSI dans un fichier temporaire et coller le chemin du fichier.

command-write-selection-file-open-vt = Copier la sélection en séquences ANSI dans un fichier temporaire et l'ouvrir
    .description = Copier le contenu de la sélection en séquences d'échappement ANSI dans un fichier temporaire et l'ouvrir.

command-new-window = Nouvelle fenêtre
    .description = Ouvrir une nouvelle fenêtre.

command-new-tab = Nouvel onglet
    .description = Ouvrir un nouvel onglet.

command-move-tab-left = Déplacer l'onglet à gauche
    .description = Déplacer l'onglet actuel vers la gauche.

command-move-tab-right = Déplacer l'onglet à droite
    .description = Déplacer l'onglet actuel vers la droite.

command-move-tab-to-new-window = Déplacer l'onglet dans une nouvelle fenêtre
    .description = Déplacer l'onglet actuel dans une nouvelle fenêtre.

command-toggle-tab-overview = Activer/désactiver l'aperçu des onglets
    .description = Activer ou désactiver l'aperçu des onglets.

command-prompt-surface-title = Changer le titre du terminal…
    .description = Demander un nouveau titre pour le terminal actuel.

command-prompt-tab-title = Changer le titre de l'onglet…
    .description = Demander un nouveau titre pour l'onglet actuel.

command-prompt-window-title = Changer le titre de la fenêtre…

command-new-split-left = Diviser vers la gauche
    .description = Diviser le terminal vers la gauche.

command-new-split-right = Diviser vers la droite
    .description = Diviser le terminal vers la droite.

command-new-split-up = Diviser vers le haut
    .description = Diviser le terminal vers le haut.

command-new-split-down = Diviser vers le bas
    .description = Diviser le terminal vers le bas.

command-goto-split-previous = Donner le focus au panneau : précédent
    .description = Donner le focus au panneau précédent, s'il y en a un.

command-goto-split-next = Donner le focus au panneau : suivant
    .description = Donner le focus au panneau suivant, s'il y en a un.

command-goto-split-left = Donner le focus au panneau : gauche
    .description = Donner le focus au panneau à gauche, s'il existe.

command-goto-split-right = Donner le focus au panneau : droite
    .description = Donner le focus au panneau à droite, s'il existe.

command-goto-split-up = Donner le focus au panneau : haut
    .description = Donner le focus au panneau au-dessus, s'il existe.

command-goto-split-down = Donner le focus au panneau : bas
    .description = Donner le focus au panneau en dessous, s'il existe.

command-goto-window-previous = Donner le focus à la fenêtre : précédente
    .description = Donner le focus à la fenêtre précédente, s'il y en a une.

command-goto-window-next = Donner le focus à la fenêtre : suivante
    .description = Donner le focus à la fenêtre suivante, s'il y en a une.

command-toggle-split-zoom = Activer/désactiver le zoom du panneau
    .description = Activer ou désactiver le zoom du panneau actuel.

command-toggle-readonly = Activer/désactiver le mode lecture seule
    .description = Activer ou désactiver le mode lecture seule pour la surface actuelle.

command-equalize-splits = Égaliser les panneaux
    .description = Égaliser la taille de tous les panneaux.

command-reset-window-size = Réinitialiser la taille de la fenêtre
    .description = Réinitialiser la taille de la fenêtre à sa valeur par défaut.

command-inspector-toggle = Afficher/masquer l'inspecteur
    .description = Afficher ou masquer l'inspecteur.

command-show-gtk-inspector = Afficher l'inspecteur GTK
    .description = Afficher l'inspecteur GTK.

command-show-on-screen-keyboard = Afficher le clavier virtuel
    .description = Afficher le clavier virtuel s'il est présent.

command-open-config-os-open = Ouvrir la configuration avec l'éditeur du système
    .description = Ouvrir le fichier de configuration avec l'éditeur par défaut du système.

command-open-config-new-window = Ouvrir la configuration dans une nouvelle fenêtre de terminal
    .description = Ouvrir le fichier de configuration dans une nouvelle fenêtre avec $EDITOR ou $VISUAL.

command-reload-config = Recharger la configuration
    .description = Recharger le fichier de configuration.

command-close-surface = Fermer le terminal
    .description = Fermer le terminal actuel.

command-close-tab-this = Fermer l'onglet
    .description = Fermer l'onglet actuel.

command-close-tab-other = Fermer les autres onglets
    .description = Fermer tous les onglets de cette fenêtre sauf l'onglet actuel.

command-close-tab-right = Fermer les onglets à droite
    .description = Fermer tous les onglets à droite de l'onglet actuel.

command-close-window = Fermer la fenêtre
    .description = Fermer la fenêtre actuelle.

command-close-all-windows = Fermer toutes les fenêtres
    .description = Fermer toutes les fenêtres.

command-toggle-maximize = Activer/désactiver l'agrandissement
    .description = Activer ou désactiver l'état agrandi de la fenêtre actuelle.

command-toggle-fullscreen = Activer/désactiver le plein écran
    .description = Activer ou désactiver le plein écran de la fenêtre actuelle.

command-toggle-window-decorations = Activer/désactiver les décorations de fenêtre
    .description = Activer ou désactiver les décorations de la fenêtre.

command-toggle-window-float-on-top = Activer/désactiver le maintien au premier plan
    .description = Activer ou désactiver le maintien de la fenêtre actuelle au premier plan.

command-toggle-secure-input = Activer/désactiver la saisie sécurisée
    .description = Activer ou désactiver le mode de saisie sécurisée.

command-toggle-mouse-reporting = Activer/désactiver le rapport de souris
    .description = Activer ou désactiver le signalement des événements de souris aux applications du terminal.

command-toggle-background-opacity = Activer/désactiver l'opacité de l'arrière-plan
    .description = Activer ou désactiver l'opacité de l'arrière-plan d'une fenêtre qui a démarré transparente.

command-check-for-updates = Rechercher des mises à jour
    .description = Rechercher des mises à jour pour l'application.

command-undo = Annuler
    .description = Annuler la dernière action.

command-redo = Rétablir
    .description = Rétablir la dernière action annulée.

command-quit = Quitter
    .description = Quitter l'application.

command-text-ghost =
    .description = Mettre un petit { -app-name } dans votre terminal.
