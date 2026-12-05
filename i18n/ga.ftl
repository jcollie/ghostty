### Irish translations for com.mitchellh.ghostty package.
### Copyright (C) 2025 Mitchell Hashimoto, Ghostty contributors
### This file is distributed under the same license as the com.mitchellh.ghostty package.
### Aindriú Mac Giolla Eoin <aindriu80@yahoo.com>, 2026.

# The product name, so that a language which declines or transliterates it
# can do so once, here, rather than in every message that uses it.
-app-name = Ghostty

about-dialog =
    .developer-name = Forbróirí { -app-name }

global-keybind-unavailable = Níl ceangal eochrach uilíoch inúsáidte
    .revoked = Chuir an córas an ceangal eochrach ar ceal.
    .denied = Dhiúltaigh an córas an ceangal eochrach.

export-io-events-dialog = Easpórtáil imeachtaí I/O teirminéil
    .accept = Easpórtáil
    .cancel = Cealaigh

config-editor-window-title = Comhad cumraíochta á chur in eagar { $path }

clipboard-confirm-dialog = Údarú rochtain ar an ngearrthaisce
    .deny = Diúltaigh
    .allow = Ceadaigh
    .write-body = Tá feidhmchlár ag iarraidh scríobh chuig an ngearrthaisce. Taispeántar ábhar reatha an ghearrthaisce thíos.
    .read-body = Tá feidhmchlár ag iarraidh léamh ón ngearrthaisce. Taispeántar ábhar reatha an ghearrthaisce thíos.
    .unsafe-paste-heading = Rabhadh: Greamaigh a d'fhéadfadh a bheith neamhshábháilte
    .unsafe-paste-body = D’fhéadfadh sé a bheith contúirteach an téacs seo a ghreamú isteach sa teirminéal, toisc go d'fhéadfadh roinnt orduithe a fhorghníomhú.
    .remember = Sábháil an rogha don scoilt seo
    .remember-hint = Athlódáil an chumraíocht chun an teachtaireacht seo a thaispeáint arís

close-confirm-dialog =
    { $target ->
        [app] Scoir { -app-name }?
        [tab] Dún táb?
        [window] Dún fuinneog?
       *[surface] Dún an scoilt?
    }
    .body =
        { $target ->
            [app] Cuirfear deireadh le gach seisiún teirminéil.
            [tab] Cuirfear deireadh le gach seisiún teirminéil sa táb seo.
            [window] Cuirfear deireadh le gach seisiún teirminéil san fhuinneog seo.
           *[surface] Cuirfear deireadh leis an bpróiseas atá ar siúl faoi láthair sa scoilt seo.
        }
    .cancel = Cealaigh
    .close = Dún

command-palette =
    .placeholder = Rith ordú…

command-finished-notification =
    .finished = Ordú críochnaithe
    .succeeded = D’éirigh leis an ordú
    .failed = Theip ar an ordú

child-exited-banner =
    .succeeded = D’éirigh leis an ordú
    .failed = Theip ar an ordú
    .close = Dún

config-errors-dialog = Earráidí cumraíochta
    .body = Fuarthas earráid chumraíochta amháin nó níos mó. Athbhreithnigh na hearráidí thíos, agus athlódáil do chumraíocht nó déan neamhaird de na hearráidí seo.
    .ignore = Déan neamhaird de
    .reload = Athlódáil cumraíocht

debug-warning = ⚠️ Tá leagan dífhabhtaithe de { -app-name } á rith agat! Laghdófar an fheidhmíocht.

inspector-window = { -app-name }: Cigire teirminéil

search-overlay =
    .placeholder = Cuardaigh…
    .previous = An toradh roimhe seo
    .next = An chéad toradh eile
    .close = Dún

surface-error-page = Ó, fadbh.
    .description = Ní féidir comhthéacs OpenGL a fháil le haghaidh rindreála.

surface-read-only = Inléite amháin
    .tooltip = Tá an teirminéal seo i mód inléite amháin. Is féidir leat fós féachaint, roghnú agus scroláil tríd an ábhar, ach ní seolfar aon teagmhais ionchuir chuig an bhfeidhmchlár atá ag rith.

surface-context-menu =
    .copy = Cóipeáil
    .paste = Greamaigh
    .notify-on-next-command-finish = Seol fógra nuair a chríochnaíonn an chéad ordú eile
    .clear = Glan
    .reset = Athshocraigh
    .split = Scoilt
    .change-title = Athraigh teideal…
    .split-up = Scoilt suas
    .split-down = Scoilt síos
    .split-left = Scoilt ar chlé
    .split-right = Scoilt ar dheis
    .close-split = Dún scoilt
    .tab = Táb
    .change-tab-title = Athraigh teideal an táb…
    .new-tab = Táb nua
    .close-tab = Dún táb
    .window = Fuinneog
    .change-window-title = Athraigh teideal na fuinneoige…
    .new-window = Fuinneog nua
    .close-window = Dún fuinneog
    .config = Cumraíocht
    .open-config = Oscail an chumraíocht in eagarthóir an OS
    .open-config-new-window = Oscail an chumraíocht i bhfuinneog nua
    .reload-config = Athlódáil cumraíocht

tab-color-dialog =
    .cancel = Cealaigh

title-dialog =
    { $target ->
        [tab] Athraigh teideal an táb
        [window] Athraigh teideal na fuinneoige
       *[surface] Athraigh teideal teirminéil
    }
    .body = Fág bán chun an teideal réamhshocraithe a athbhunú.
    .cancel = Cealaigh
    .ok = Ceart go leor

window-header =
    .new-tab = Táb nua
    .new-split = Scoilt nua
    .view-open-tabs = Féach ar na táib oscailte
    .main-menu = Príomh-Roghchlár

window-toast =
    .config-reloaded = Tá an chumraíocht athlódáilte
    .copied = Cóipeáilte chuig an ghearrthaisce
    .cleared = Gearrthaisce glanta

window-split-menu =
    .split-up = Scoilt suas
    .split-down = Scoilt síos
    .split-left = Scoilt ar chlé
    .split-right = Scoilt ar dheis

window-main-menu =
    .copy = Cóipeáil
    .paste = Greamaigh
    .change-window-title = Athraigh teideal na fuinneoige…
    .new-window = Fuinneog nua
    .close-window = Dún fuinneog
    .change-tab-title = Athraigh teideal an táb…
    .new-tab = Táb nua
    .close-tab = Dún táb
    .split = Scoilt
    .change-title = Athraigh teideal…
    .split-up = Scoilt suas
    .split-down = Scoilt síos
    .split-left = Scoilt ar chlé
    .split-right = Scoilt ar dheis
    .clear = Glan
    .reset = Athshocraigh
    .command-palette = Pailéad ordaithe
    .terminal-inspector = Cigire teirminéil
    .config = Cumraíocht
    .open-config = Oscail an chumraíocht in eagarthóir an OS
    .open-config-new-window = Oscail an chumraíocht i bhfuinneog nua
    .reload-config = Athlódáil cumraíocht
    .about = Maidir le { -app-name }
    .quit = Scoir

window-tab-menu =
    .change-tab-title = Athraigh teideal an táb…

command-reset = Athshocraigh an teirminéal
    .description = Athshocraigh an teirminéal go staid ghlan.

command-copy-to-clipboard-mixed = Cóipeáil chuig an ngearrthaisce
    .description = Cóipeáil an téacs roghnaithe chuig an ghearrthaisce i bhformáidí simplí agus stílithe araon.

command-copy-to-clipboard-plain = Cóipeáil an roghnúchán mar ghnáth-théacs chuig an ngearrthaisce
    .description = Cóipeáil an roghnúchán mar ghnáth-théacs chuig an ngearrthaisce.

command-copy-to-clipboard-vt = Cóipeáil an roghnúchán mar sheichimh ANSI chuig an ngearrthaisce
    .description = Cóipeáil an téacs roghnaithe mar seicheamh éalúcháin ANSI chuig an ngearrthaisce.

command-copy-to-clipboard-html = Cóipeáil an roghnúchán mar HTML chuig an ngearrthaisce
    .description = Cóipeáil an téacs roghnaithe mar HTML chuig an ngearrthaisce.

command-copy-url-to-clipboard = Cóipeáil an URL chuig an ngearrthaisce
    .description = Cóipeáil an URL faoin gcúrsóir chuig an ngearrthaisce.

command-copy-title-to-clipboard = Cóipeáil teideal an teirminéil chuig an ngearrthaisce
    .description = Cóipeáil teideal an teirminéil chuig an ngearrthaisce. Mura bhfuil teideal an teirminéil socraithe, níl aon éifeacht aige seo.

command-paste-from-clipboard = Greamaigh ón ngearrthaisce
    .description = Greamaigh ábhar na príomhghearrthaisce.

command-paste-from-selection = Greamaigh ón roghnúchán
    .description = Greamaigh ábhar na gearrthaisce roghnúcháin.

command-start-search = Tosaigh cuardach
    .description = Tosaigh cuardach mura bhfuil ceann ar siúl cheana féin.

command-search-selection = Cuardaigh an roghnúchán
    .description = Tosaigh cuardach ar an roghnúchán téacs reatha.

command-end-search = Cuir deireadh leis an gcuardach
    .description = Cuir deireadh leis an gcuardach reatha, má tá ceann ann, agus folaigh aon eilimintí GUI.

command-navigate-search-next = An chéad toradh cuardaigh eile
    .description = Téigh go dtí an chéad toradh cuardaigh eile, má tá ceann ann.

command-navigate-search-previous = An toradh cuardaigh roimhe seo
    .description = Téigh go dtí an toradh cuardaigh roimhe seo, má tá ceann ann.

command-increase-font-size = Méadaigh méid an chló
    .description = Méadaigh méid an chló faoi 1 phointe.

command-decrease-font-size = Laghdaigh méid an chló
    .description = Laghdaigh méid an chló faoi phointe amháin.

command-reset-font-size = Athshocraigh méid an chló
    .description = Athshocraigh méid an chló go dtí an méid réamhshocraithe.

command-clear-screen = Glan an Scáileán
    .description = Glan an scáileán agus an scrollú siar.

command-select-all = Roghnaigh gach rud
    .description = Roghnaigh an téacs go léir ar an scáileán.

command-scroll-to-top = Scrollaigh go dtí an barr
    .description = Scrollaigh go barr an scáileáin.

command-scroll-to-bottom = Scrollaigh go dtí an bun
    .description = Scrollaigh go bun an scáileáin.

command-scroll-to-selection = Scrollaigh go dtí an roghnúchán
    .description = Scrollaigh go dtí an téacs roghnaithe.

command-scroll-page-up = Scrollaigh leathanach suas
    .description = Scrollaigh an scáileán suas leathanach amháin.

command-scroll-page-down = Scrollaigh leathanach síos
    .description = Scrollaigh an scáileán síos leathanach amháin.

command-write-screen-file-copy = Cóipeáil an scáileán chuig comhad sealadach agus cóipeáil an cosán
    .description = Cóipeáil ábhar an scáileáin chuig comhad sealadach agus cóipeáil an cosán chuig an ngearrthaisce.

command-write-screen-file-paste = Cóipeáil an scáileán chuig comhad sealadach agus greamaigh an cosán
    .description = Cóipeáil ábhar an scáileáin chuig comhad sealadach agus greamaigh cosán an chomhaid.

command-write-screen-file-open = Cóipeáil an scáileáin chuig comhad sealadach agus oscail
    .description = Cóipeáil ábhar an scáileáin chuig comhad sealadach agus oscail é.

command-write-screen-file-copy-html = Cóipeáil an scáileán mar HTML chuig comhad sealadach agus cóipeáil an cosán
    .description = Cóipeáil ábhar an scáileáin mar HTML chuig comhad sealadach agus cóipeáil an cosán chuig an ngearrthaisce.

command-write-screen-file-paste-html = Cóipeáil an scáileán mar HTML chuig comhad sealadach agus greamaigh an cosán
    .description = Cóipeáil ábhar an scáileáin mar HTML chuig comhad sealadach agus greamaigh cosán an chomhaid.

command-write-screen-file-open-html = Cóipeáil an scáileán mar HTML chuig comhad sealadach agus oscail
    .description = Cóipeáil ábhar an scáileáin mar HTML chuig comhad sealadach agus oscail é.

command-write-screen-file-copy-vt = Cóipeáil an Scáileán mar Sheichimh ANSI chuig Comhad Sealadach agus Cóipeáil an cosán
    .description = Cóipeáil ábhar an scáileáin mar seicheamh éalúcháin ANSI chuig comhad sealadach agus cóipeáil an cosán chuig an ngearrthaisce.

command-write-screen-file-paste-vt = Cóipeáil an scáileán mar sheichimh ANSI chuig comhad sealadach agus greamaigh an cosán
    .description = Cóipeáil ábhar an scáileáin mar sheichimh éalaithe ANSI chuig comhad sealadach agus greamaigh cosán an chomhaid.

command-write-screen-file-open-vt = Cóipeáil an scáileán mar sheichimh ANSI chuig comhad sealadach agus oscail
    .description = Cóipeáil ábhar an scáileáin mar seicheamh éalúcháin ANSI chuig comhad sealadach agus oscail é.

command-write-selection-file-copy = Cóipeáil an roghnúchán chuig comhad sealadach agus cóipeáil an cosán
    .description = Cóipeáil ábhar an roghnúcháin chuig comhad sealadach agus cóipeáil an cosán chuig an ngearrthaisce.

command-write-selection-file-paste = Cóipeáil an roghnúchán chuig comhad sealadach agus greamaigh an cosán
    .description = Cóipeáil ábhar an roghnúcháin chuig comhad sealadach agus greamaigh cosán an chomhaid.

command-write-selection-file-open = Cóipeáil an roghnúchán chuig comhad sealadach agus oscail
    .description = Cóipeáil ábhar an roghnúcháin chuig comhad sealadach agus oscail é.

command-write-selection-file-copy-html = Cóipeáil an roghnúchán mar HTML chuig comhad sealadach agus cóipeáil an cosán
    .description = Cóipeáil ábhar an roghnúcháin mar HTML chuig comhad sealadach agus cóipeáil an cosán chuig an ngearrthaisce.

command-write-selection-file-paste-html = Cóipeáil an roghnúchán mar HTML chuig comhad sealadach agus greamaigh an cosán
    .description = Cóipeáil ábhar an roghnúcháin mar HTML chuig comhad sealadach agus greamaigh cosán an chomhaid.

command-write-selection-file-open-html = Cóipeáil an roghnúchán mar HTML chuig comhad sealadach agus oscail
    .description = Cóipeáil ábhar an roghnúcháin mar HTML chuig comhad sealadach agus oscail é.

command-write-selection-file-copy-vt = Cóipeáil an roghnúchán mar sheichimh ANSI chuig comhad sealadach agus cóipeáil an cosán
    .description = Cóipeáil ábhar an roghnúcháin mar seicheamh éalúcháin ANSI chuig comhad sealadach agus cóipeáil an cosán chuig an ngearrthaisce.

command-write-selection-file-paste-vt = Cóipeáil an rogha mar sheichimh ANSI chuig comhad sealadach agus greamaigh an cosán
    .description = Cóipeáil ábhar an roghnúcháin mar seicheamh éalúcháin ANSI chuig comhad sealadach agus greamaigh cosán an chomhaid.

command-write-selection-file-open-vt = Cóipeáil an roghnúchán mar sheichimh ANSI chuig comhad sealadach agus oscail
    .description = Cóipeáil ábhar an roghnúcháin mar seicheamh éalúcháin ANSI chuig comhad sealadach agus oscail é.

command-new-window = Fuinneog nua
    .description = Oscail fuinneog nua.

command-new-tab = Táb nua
    .description = Oscail táb nua.

command-move-tab-left = Bog an táb ar chlé
    .description = Bog an táb reatha ar chlé.

command-move-tab-right = Bog an táb ar dheis
    .description = Bog an táb reatha ar dheis.

command-move-tab-to-new-window = Bog an táb go fuinneog nua
    .description = Bog an táb reatha go fuinneog nua.

command-toggle-tab-overview = Scoránaigh an forbhreathnú ar na táib
    .description = Scoránaigh an forbhreathnú ar na táib.

command-prompt-surface-title = Athraigh teideal an teirminéal…
    .description = Iarr teideal nua don teirminéal reatha.

command-prompt-tab-title = Athraigh teideal an táb…
    .description = Iarr teideal nua don táb reatha.

command-prompt-window-title = Athraigh teideal na fuinneoige…

command-new-split-left = Scoilt ar chlé
    .description = Scoilt an teirminéal ar chlé.

command-new-split-right = Scoilt ar dheis
    .description = Scoilt an teirminéal ar dheis.

command-new-split-up = Scoilt suas
    .description = Scoilt an teirminéal suas.

command-new-split-down = Scoilt síos
    .description = Scoilt an teirminéal síos.

command-goto-split-previous = Fócas ar scoilt: an ceann roimhe seo
    .description = Cuir an fócas ar an scoilt roimhe seo, má tá ceann ann.

command-goto-split-next = Fócas ar scoilt: an chéad cheann eile
    .description = Cuir an fócas ar an gcéad scoilt eile, má tá ceann ann.

command-goto-split-left = Fócas ar scoilt: an ceann ar chlé
    .description = Cuir an fócas ar an scoilt ar chlé, má tá ceann ann.

command-goto-split-right = Fócas ar scoilt: an ceann ar dheis
    .description = Cuir an fócas ar an scoilt ar dheis, má tá ceann ann.

command-goto-split-up = Fócas ar scoilt: an ceann thuas
    .description = Cuir an fócas ar an scoilt thuas, má tá ceann ann.

command-goto-split-down = Fócas ar scoilt: an ceann thíos
    .description = Cuir an fócas ar an scoilt thíos, má tá ceann ann.

command-goto-window-previous = Fócas ar fhuinneog: an ceann roimhe seo
    .description = Cuir an fócas ar an bhfuinneog roimhe seo, má tá ceann ann.

command-goto-window-next = Fócas ar fhuinneog: an chéad cheann eile
    .description = Cuir an fócas ar an gcéad fhuinneog eile, má tá ceann ann.

command-toggle-split-zoom = Scoránaigh uasmhéadú an phána
    .description = Athraigh staid súmála an scoilte reatha.

command-toggle-readonly = Scoránaigh an mód inléite amháin
    .description = Scoránaigh an mód inléite amháin don dromchla reatha.

command-equalize-splits = Cothromaigh na scoilteanna
    .description = Cothromaigh méid na scoilteanna uile.

command-reset-window-size = Athshocraigh méid na fuinneoige
    .description = Athshocraigh méid na fuinneoige go dtí an méid réamhshocraithe.

command-inspector-toggle = Scoránaigh an scrúdaitheoir
    .description = Scoránaigh an scrúdaitheoir.

command-show-gtk-inspector = Taispeáin an scrúdaitheoir GTK
    .description = Taispeáin an scrúdaitheoir GTK.

command-show-on-screen-keyboard = Taispeáin an méarchlár scáileáin
    .description = Taispeáin an méarchlár scáileáin, má tá ceann ann.

command-open-config-os-open = Oscail an chumraíocht in eagarthóir OS
    .description = Oscail an comhad cumraíochta le heagarthóir réamhshocraithe an OS.

command-open-config-new-window = Oscail an chumraíocht i bhfuinneog teirminéil nua
    .description = Oscail an comhad cumraíochta i bhfuinneog nua ag baint úsáide as $EDITOR nó $VISUAL.

command-reload-config = Athlódáil an chumraíocht
    .description = Athlódáil an comhad cumraíochta.

command-close-surface = Dún an teirminéal
    .description = Dún an teirminéal reatha.

command-close-tab-this = Dún táb
    .description = Dún an táb reatha.

command-close-tab-other = Dún na táib eile
    .description = Dún gach táb san fhuinneog seo seachas an ceann reatha.

command-close-tab-right = Dún na táib ar dheis
    .description = Dún na táib uile ar dheis an chinn reatha.

command-close-window = Dún fuinneog
    .description = Dún an fhuinneog reatha.

command-close-all-windows = Dún gach fuinneog
    .description = Dún na fuinneoga uile.

command-toggle-maximize = Scoránaigh uasmhéadú
    .description = Scoránaigh staid uasmhéadaithe na fuinneoige reatha.

command-toggle-fullscreen = Scoránaigh lánscáileán
    .description = Scoránaigh staid lánscáileáin na fuinneoige reatha.

command-toggle-window-decorations = Scoránaigh maisiúcháin na fuinneoige
    .description = Scoránaigh na maisiúcháin fuinneoige.

command-toggle-window-float-on-top = Scoránaigh snámh ar barr
    .description = Scoránaigh an staid snáimh ar barr don fhuinneog reatha.

command-toggle-secure-input = Scoránaigh ionchur slán
    .description = Scoránaigh an mód ionchuir shláin.

command-toggle-mouse-reporting = Scoránaigh tuairisciú luiche
    .description = Scoránaigh tuairisciú imeachtaí luiche chuig feidhmchláir teirminéil.

command-toggle-background-opacity = Scoránaigh teimhneacht an chúlra
    .description = Scoránaigh teimhneacht chúlra fuinneoige a bhí trédhearcach ar dtús.

command-check-for-updates = Lorg nuashonruithe
    .description = Lorg nuashonruithe ar an bhfeidhmchlár.

command-undo = Cealaigh
    .description = Cealaigh an gníomh deireanach.

command-redo = Athdhéan
    .description = Athdhéan an gníomh deireanach a cealaíodh.

command-quit = Scoir
    .description = Scoir an feidhmchlár.

command-text-ghost =
    .description = Cuir Ghosttín i do teirminéal.
