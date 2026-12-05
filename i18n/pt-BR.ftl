### Portuguese translations for com.mitchellh.ghostty package
### Traduções em português brasileiro para o pacote com.mitchellh.ghostty.
### Copyright (C) 2025 Mitchell Hashimoto, Ghostty contributors
### This file is distributed under the same license as the com.mitchellh.ghostty package.
### Gustavo Peres <gsodevel@gmail.com>, 2025.
### Guilherme Tiscoski <github@guilhermetiscoski.com>, 2025.
### Nilton Perim Neto <niltonperimneto@gmail.com>, 2025.

# The product name, so that a language which declines or transliterates it
# can do so once, here, rather than in every message that uses it.
-app-name = Ghostty

about-dialog =
    .developer-name = Desenvolvedores do { -app-name }

global-keybind-unavailable = Atalho de teclado global indisponível
    .revoked = O atalho de teclado foi revogado pelo sistema.
    .denied = O atalho de teclado foi negado pelo sistema.

export-io-events-dialog = Exportar eventos de E/S do terminal
    .accept = Exportar
    .cancel = Cancelar

config-editor-window-title = Editando arquivo de configuração { $path }

clipboard-confirm-dialog = Autorizar acesso à área de transferência
    .deny = Negar
    .allow = Permitir
    .write-body = Um aplicativo está tentando escrever na área de transferência. O conteúdo atual da área de transferência está aparecendo abaixo.
    .read-body = Um aplicativo está tentando ler da área de transferência. O conteúdo atual da área de transferência está sendo exibido abaixo.
    .unsafe-paste-heading = Aviso: Conteúdo potencialmente inseguro
    .unsafe-paste-body = Colar esse texto em um terminal pode ser perigoso, pois parece que alguns comandos podem ser executados.
    .remember = Lembrar escolha para esta divisão
    .remember-hint = Recarregue a configuração para mostrar este aviso novamente

close-confirm-dialog =
    { $target ->
        [app] Fechar { -app-name }?
        [tab] Fechar aba?
        [window] Fechar janela?
       *[surface] Fechar divisão?
    }
    .body =
        { $target ->
            [app] Todas as sessões de terminal serão finalizadas.
            [tab] Todas as sessões de terminal nessa aba serão finalizadas.
            [window] Todas as sessões de terminal nessa janela serão finalizadas.
           *[surface] O processo atual rodando nessa divisão será finalizado.
        }
    .cancel = Cancelar
    .close = Fechar

command-palette =
    .placeholder = Executar um comando…

command-finished-notification =
    .finished = Comando finalizado
    .succeeded = Comando bem-sucedido
    .failed = Comando falhou

child-exited-banner =
    .succeeded = Comando bem-sucedido
    .failed = Comando falhou
    .close = Fechar

config-errors-dialog = Erros de configuração
    .body = Um ou mais erros de configuração encontrados. Por favor revise os erros abaixo, e ou recarregue sua configuração, ou ignore esses erros.
    .ignore = Ignorar
    .reload = Recarregar configuração

debug-warning = ⚠️ Você está rodando uma build de debug do { -app-name }! O desempenho será afetado.

inspector-window = { -app-name }: Inspetor do terminal

search-overlay =
    .placeholder = Buscar…
    .previous = Resultado anterior
    .next = Próximo resultado
    .close = Fechar

surface-error-page = Ah, não.
    .description = Não foi possível obter um contexto OpenGL para renderização.

surface-read-only = Somente leitura
    .tooltip = Este terminal está em modo somente leitura. Você ainda pode visualizar, selecionar e rolar o conteúdo, mas nenhum evento de entrada será enviado para o aplicativo em execução.

surface-context-menu =
    .copy = Copiar
    .paste = Colar
    .notify-on-next-command-finish = Notificar ao finalizar o próximo comando
    .clear = Limpar
    .reset = Redefinir
    .split = Dividir
    .change-title = Mudar título…
    .split-up = Dividir para cima
    .split-down = Dividir para baixo
    .split-left = Dividir à esquerda
    .split-right = Dividir à direita
    .close-split = Fechar divisão
    .tab = Aba
    .change-tab-title = Mudar título da aba…
    .new-tab = Nova aba
    .close-tab = Fechar aba
    .window = Janela
    .change-window-title = Mudar título da janela…
    .new-window = Nova janela
    .close-window = Fechar janela
    .config = Configurar
    .open-config = Abrir configuração no editor do sistema operacional
    .open-config-new-window = Abrir configuração em uma nova janela
    .reload-config = Recarregar configuração

tab-color-dialog =
    .cancel = Cancelar

title-dialog =
    { $target ->
        [tab] Mudar título da aba
        [window] Mudar título da janela
       *[surface] Mudar título do terminal
    }
    .body = Deixe em branco para restaurar o título padrão.
    .cancel = Cancelar
    .ok = OK

window-header =
    .new-tab = Nova aba
    .new-split = Nova divisão
    .view-open-tabs = Visualizar abas abertas
    .main-menu = Menu principal

window-toast =
    .config-reloaded = Configuração recarregada
    .copied = Copiado para a área de transferência
    .cleared = Área de transferência limpa

window-split-menu =
    .split-up = Dividir para cima
    .split-down = Dividir para baixo
    .split-left = Dividir à esquerda
    .split-right = Dividir à direita

window-main-menu =
    .copy = Copiar
    .paste = Colar
    .change-window-title = Mudar título da janela…
    .new-window = Nova janela
    .close-window = Fechar janela
    .change-tab-title = Mudar título da aba…
    .new-tab = Nova aba
    .close-tab = Fechar aba
    .split = Dividir
    .change-title = Mudar título…
    .split-up = Dividir para cima
    .split-down = Dividir para baixo
    .split-left = Dividir à esquerda
    .split-right = Dividir à direita
    .clear = Limpar
    .reset = Redefinir
    .command-palette = Paleta de comandos
    .terminal-inspector = Inspetor de terminal
    .config = Configurar
    .open-config = Abrir configuração no editor do sistema operacional
    .open-config-new-window = Abrir configuração em uma nova janela
    .reload-config = Recarregar configuração
    .about = Sobre o { -app-name }
    .quit = Sair

window-tab-menu =
    .change-tab-title = Mudar título da aba…

command-reset = Redefinir terminal
    .description = Redefinir o terminal para um estado limpo.

command-copy-to-clipboard-mixed = Copiar para a área de transferência
    .description = Copiar o texto selecionado para a área de transferência nos formatos de texto simples e estilizado.

command-copy-to-clipboard-plain = Copiar seleção como texto simples para a área de transferência
    .description = Copiar o texto selecionado como texto simples para a área de transferência.

command-copy-to-clipboard-vt = Copiar seleção como sequências ANSI para a área de transferência
    .description = Copiar o texto selecionado como sequências de escape ANSI para a área de transferência.

command-copy-to-clipboard-html = Copiar seleção como HTML para a área de transferência
    .description = Copiar o texto selecionado como HTML para a área de transferência.

command-copy-url-to-clipboard = Copiar URL para a área de transferência
    .description = Copiar a URL sob o cursor para a área de transferência.

command-copy-title-to-clipboard = Copiar título do terminal para a área de transferência
    .description = Copiar o título do terminal para a área de transferência. Se o título do terminal não estiver definido, isso não terá efeito.

command-paste-from-clipboard = Colar da área de transferência
    .description = Colar o conteúdo da área de transferência principal.

command-paste-from-selection = Colar da seleção
    .description = Colar o conteúdo da área de transferência da seleção.

command-start-search = Iniciar busca
    .description = Iniciar uma busca se ainda não houver uma ativa.

command-search-selection = Buscar seleção
    .description = Iniciar uma busca pela seleção de texto atual.

command-end-search = Encerrar busca
    .description = Encerrar a busca atual, se houver, e ocultar todos os elementos da interface gráfica.

command-navigate-search-next = Próximo resultado da busca
    .description = Navegar até o próximo resultado da busca, se houver.

command-navigate-search-previous = Resultado anterior da busca
    .description = Navegar até o resultado anterior da busca, se houver.

command-increase-font-size = Aumentar tamanho da fonte
    .description = Aumentar o tamanho da fonte em 1 ponto.

command-decrease-font-size = Diminuir tamanho da fonte
    .description = Diminuir o tamanho da fonte em 1 ponto.

command-reset-font-size = Redefinir tamanho da fonte
    .description = Redefinir o tamanho da fonte para o padrão.

command-clear-screen = Limpar tela
    .description = Limpar a tela e o histórico de rolagem.

command-select-all = Selecionar tudo
    .description = Selecionar todo o texto na tela.

command-scroll-to-top = Rolar para o início
    .description = Rolar para o início da tela.

command-scroll-to-bottom = Rolar para o final
    .description = Rolar para o final da tela.

command-scroll-to-selection = Rolar até a seleção
    .description = Rolar até o texto selecionado.

command-scroll-page-up = Rolar uma página para cima
    .description = Rolar a tela uma página para cima.

command-scroll-page-down = Rolar uma página para baixo
    .description = Rolar a tela uma página para baixo.

command-write-screen-file-copy = Copiar tela para arquivo temporário e copiar caminho
    .description = Copiar o conteúdo da tela para um arquivo temporário e copiar o caminho para a área de transferência.

command-write-screen-file-paste = Copiar tela para arquivo temporário e colar caminho
    .description = Copiar o conteúdo da tela para um arquivo temporário e colar o caminho do arquivo.

command-write-screen-file-open = Copiar tela para arquivo temporário e abrir
    .description = Copiar o conteúdo da tela para um arquivo temporário e abri-lo.

command-write-screen-file-copy-html = Copiar tela como HTML para arquivo temporário e copiar caminho
    .description = Copiar o conteúdo da tela como HTML para um arquivo temporário e copiar o caminho para a área de transferência.

command-write-screen-file-paste-html = Copiar tela como HTML para arquivo temporário e colar caminho
    .description = Copiar o conteúdo da tela como HTML para um arquivo temporário e colar o caminho do arquivo.

command-write-screen-file-open-html = Copiar tela como HTML para arquivo temporário e abrir
    .description = Copiar o conteúdo da tela como HTML para um arquivo temporário e abri-lo.

command-write-screen-file-copy-vt = Copiar tela como sequências ANSI para arquivo temporário e copiar caminho
    .description = Copiar o conteúdo da tela como sequências de escape ANSI para um arquivo temporário e copiar o caminho para a área de transferência.

command-write-screen-file-paste-vt = Copiar tela como sequências ANSI para arquivo temporário e colar caminho
    .description = Copiar o conteúdo da tela como sequências de escape ANSI para um arquivo temporário e colar o caminho do arquivo.

command-write-screen-file-open-vt = Copiar tela como sequências ANSI para arquivo temporário e abrir
    .description = Copiar o conteúdo da tela como sequências de escape ANSI para um arquivo temporário e abri-lo.

command-write-selection-file-copy = Copiar seleção para arquivo temporário e copiar caminho
    .description = Copiar o conteúdo da seleção para um arquivo temporário e copiar o caminho para a área de transferência.

command-write-selection-file-paste = Copiar seleção para arquivo temporário e colar caminho
    .description = Copiar o conteúdo da seleção para um arquivo temporário e colar o caminho do arquivo.

command-write-selection-file-open = Copiar seleção para arquivo temporário e abrir
    .description = Copiar o conteúdo da seleção para um arquivo temporário e abri-lo.

command-write-selection-file-copy-html = Copiar seleção como HTML para arquivo temporário e copiar caminho
    .description = Copiar o conteúdo da seleção como HTML para um arquivo temporário e copiar o caminho para a área de transferência.

command-write-selection-file-paste-html = Copiar seleção como HTML para arquivo temporário e colar caminho
    .description = Copiar o conteúdo da seleção como HTML para um arquivo temporário e colar o caminho do arquivo.

command-write-selection-file-open-html = Copiar seleção como HTML para arquivo temporário e abrir
    .description = Copiar o conteúdo da seleção como HTML para um arquivo temporário e abri-lo.

command-write-selection-file-copy-vt = Copiar seleção como sequências ANSI para arquivo temporário e copiar caminho
    .description = Copiar o conteúdo da seleção como sequências de escape ANSI para um arquivo temporário e copiar o caminho para a área de transferência.

command-write-selection-file-paste-vt = Copiar seleção como sequências ANSI para arquivo temporário e colar caminho
    .description = Copiar o conteúdo da seleção como sequências de escape ANSI para um arquivo temporário e colar o caminho do arquivo.

command-write-selection-file-open-vt = Copiar seleção como sequências ANSI para arquivo temporário e abrir
    .description = Copiar o conteúdo da seleção como sequências de escape ANSI para um arquivo temporário e abri-lo.

command-new-window = Nova janela
    .description = Abrir uma nova janela.

command-new-tab = Nova aba
    .description = Abrir uma nova aba.

command-move-tab-left = Mover aba para a esquerda
    .description = Mover a aba atual para a esquerda.

command-move-tab-right = Mover aba para a direita
    .description = Mover a aba atual para a direita.

command-move-tab-to-new-window = Mover aba para uma nova janela
    .description = Mover a aba atual para uma nova janela.

command-toggle-tab-overview = Alternar visão geral das abas
    .description = Alternar a visão geral das abas.

command-prompt-surface-title = Mudar título do terminal…
    .description = Solicitar um novo título para o terminal atual.

command-prompt-tab-title = Mudar título da aba…
    .description = Solicitar um novo título para a aba atual.

command-prompt-window-title = Mudar título da janela…

command-new-split-left = Dividir à esquerda
    .description = Dividir o terminal à esquerda.

command-new-split-right = Dividir à direita
    .description = Dividir o terminal à direita.

command-new-split-up = Dividir para cima
    .description = Dividir o terminal para cima.

command-new-split-down = Dividir para baixo
    .description = Dividir o terminal para baixo.

command-goto-split-previous = Focar divisão: anterior
    .description = Focar a divisão anterior, se houver.

command-goto-split-next = Focar divisão: próxima
    .description = Focar a próxima divisão, se houver.

command-goto-split-left = Focar divisão: esquerda
    .description = Focar a divisão à esquerda, se ela existir.

command-goto-split-right = Focar divisão: direita
    .description = Focar a divisão à direita, se ela existir.

command-goto-split-up = Focar divisão: acima
    .description = Focar a divisão acima, se ela existir.

command-goto-split-down = Focar divisão: abaixo
    .description = Focar a divisão abaixo, se ela existir.

command-goto-window-previous = Focar janela: anterior
    .description = Focar a janela anterior, se houver.

command-goto-window-next = Focar janela: próxima
    .description = Focar a próxima janela, se houver.

command-toggle-split-zoom = Alternar zoom da divisão
    .description = Alternar o estado de zoom da divisão atual.

command-toggle-readonly = Alternar modo somente leitura
    .description = Alternar o modo somente leitura do terminal atual.

command-equalize-splits = Equalizar divisões
    .description = Equalizar o tamanho de todas as divisões.

command-reset-window-size = Redefinir tamanho da janela
    .description = Redefinir o tamanho da janela para o padrão.

command-inspector-toggle = Alternar inspetor
    .description = Alternar o inspetor.

command-show-gtk-inspector = Mostrar o inspetor GTK
    .description = Mostrar o inspetor GTK.

command-show-on-screen-keyboard = Mostrar teclado virtual
    .description = Mostrar o teclado virtual, se disponível.

command-open-config-os-open = Abrir configuração usando o editor do sistema operacional
    .description = Abrir o arquivo de configuração com o editor padrão do sistema operacional.

command-open-config-new-window = Abrir configuração em uma nova janela do terminal
    .description = Abrir o arquivo de configuração em uma nova janela usando $EDITOR ou $VISUAL.

command-reload-config = Recarregar configuração
    .description = Recarregar o arquivo de configuração.

command-close-surface = Fechar terminal
    .description = Fechar o terminal atual.

command-close-tab-this = Fechar aba
    .description = Fechar a aba atual.

command-close-tab-other = Fechar outras abas
    .description = Fechar todas as abas desta janela, exceto a atual.

command-close-tab-right = Fechar abas à direita
    .description = Fechar todas as abas à direita da atual.

command-close-window = Fechar janela
    .description = Fechar a janela atual.

command-close-all-windows = Fechar todas as janelas
    .description = Fechar todas as janelas.

command-toggle-maximize = Alternar maximização
    .description = Alternar o estado maximizado da janela atual.

command-toggle-fullscreen = Alternar tela cheia
    .description = Alternar o estado de tela cheia da janela atual.

command-toggle-window-decorations = Alternar decorações da janela
    .description = Alternar as decorações da janela.

command-toggle-window-float-on-top = Alternar janela sempre no topo
    .description = Alternar se a janela atual deve permanecer sempre no topo.

command-toggle-secure-input = Alternar entrada segura
    .description = Alternar o modo de entrada segura.

command-toggle-mouse-reporting = Alternar envio de eventos do mouse
    .description = Alternar o envio de eventos do mouse aos aplicativos do terminal.

command-toggle-background-opacity = Alternar opacidade do plano de fundo
    .description = Alternar a opacidade do plano de fundo de uma janela iniciada com transparência.

command-check-for-updates = Verificar atualizações
    .description = Verificar se há atualizações para o aplicativo.

command-undo = Desfazer
    .description = Desfazer a última ação.

command-redo = Refazer
    .description = Refazer a última ação desfeita.

command-quit = Sair
    .description = Sair do aplicativo.

command-text-ghost =
    .description = Colocar um pouco de { -app-name } no seu terminal.
