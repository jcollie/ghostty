### Japanese translations for com.mitchellh.ghostty package
### com.mitchellh.ghostty パッケージに対する和訳.
### Copyright (C) 2025 Mitchell Hashimoto, Ghostty contributors
### This file is distributed under the same license as the com.mitchellh.ghostty package.
### Lon Sagisawa <lon@sagisawa.me>, 2025.
### ekusiadadus <ekusiadadus@gmail.com>, 2026.
### Jun <jun@clavinjune.dev>, 2026.

# The product name, so that a language which declines or transliterates it
# can do so once, here, rather than in every message that uses it.
-app-name = Ghostty

about-dialog =
    .developer-name = { -app-name } 開発者

global-keybind-unavailable = グローバルキーバインドが利用できません
    .revoked = キーバインドがシステムによって解除されました。
    .denied = キーバインドがシステムによって拒否されました。

export-io-events-dialog = ターミナルのI/Oイベントをエクスポート
    .accept = エクスポート
    .cancel = キャンセル

config-editor-window-title = 設定ファイルの編集中 { $path }

clipboard-confirm-dialog = クリップボードへのアクセスを承認
    .deny = 拒否
    .allow = 許可
    .write-body = アプリケーションがクリップボードに書き込もうとしています。現在のクリップボードの内容は以下の通りです。
    .read-body = アプリケーションがクリップボードを読み取ろうとしています。現在のクリップボードの内容は以下の通りです。
    .unsafe-paste-heading = 警告: 危険な可能性のある貼り付け
    .unsafe-paste-body = このテキストをターミナルに貼り付けるとコマンドが実行される可能性があり、危険な場合があります。
    .remember = この分割ウィンドウに対して設定を記憶する
    .remember-hint = このプロンプトを再び表示するには設定を再読み込みしてください

close-confirm-dialog =
    { $target ->
        [app] { -app-name } を終了しますか?
        [tab] タブを閉じますか?
        [window] ウィンドウを閉じますか?
       *[surface] 分割ウィンドウを閉じますか?
    }
    .body =
        { $target ->
            [app] すべてのターミナルセッションが終了します。
            [tab] タブ内のすべてのターミナルセッションが終了します。
            [window] ウィンドウ内のすべてのターミナルセッションが終了します。
           *[surface] この分割ウィンドウで現在実行中のプロセスが終了します。
        }
    .cancel = キャンセル
    .close = 閉じる

command-palette =
    .placeholder = コマンドを実行…
    .focus = フォーカス: { $title }
    .untitled = 無題

command-finished-notification =
    .finished = コマンド実行終了
    .succeeded = コマンド実行成功
    .failed = コマンド実行失敗

child-exited-banner =
    .succeeded = コマンド実行成功
    .failed = コマンド実行失敗
    .close = 閉じる

config-errors-dialog = 設定ファイルにエラーがあります
    .body = 設定ファイルにエラーがあります。以下のエラーを確認し、設定ファイルの再読み込みをするか、無視してください。
    .ignore = 無視
    .reload = 設定ファイルの再読み込み

debug-warning = ⚠️ { -app-name } のデバッグビルドを実行しています! パフォーマンスが低下しています。

inspector-window = { -app-name }: 端末インスペクター

search-overlay =
    .placeholder = 検索…
    .previous = 前の一致
    .next = 次の一致
    .close = 閉じる

surface-error-page = おっと。
    .description = レンダリング用のOpenGLコンテキストを取得できませんでした。

surface-read-only = 読み取り専用
    .tooltip = このターミナルは読み取り専用モードです。コンテンツの表示、選択、スクロールは可能ですが、入力イベントは実行中のアプリケーションに送信されません。

surface-context-menu =
    .copy = コピー
    .paste = 貼り付け
    .notify-on-next-command-finish = 次のコマンド実行終了時に通知する
    .clear = クリア
    .reset = リセット
    .split = 分割
    .change-title = タイトルを変更…
    .split-up = 上に分割
    .split-down = 下に分割
    .split-left = 左に分割
    .split-right = 右に分割
    .close-split = 分割ウィンドウを閉じる
    .tab = タブ
    .change-tab-title = タブのタイトルを変更…
    .new-tab = 新しいタブ
    .close-tab = タブを閉じる
    .window = ウィンドウ
    .change-window-title = ウィンドウのタイトルを変更…
    .new-window = 新しいウィンドウ
    .close-window = ウィンドウを閉じる
    .config = 設定
    .open-config = OS既定のエディターで設定ファイルを開く
    .open-config-new-window = 新しいウィンドウで設定ファイルを開く
    .reload-config = 設定ファイルの再読み込み

tab-color-dialog = タブの色
    .cancel = キャンセル
    .none = なし
    .blue = 青
    .teal = 青緑
    .green = 緑
    .yellow = 黄
    .orange = オレンジ
    .red = 赤
    .pink = ピンク
    .purple = 紫

title-dialog =
    { $target ->
        [tab] タブのタイトルを変更する
        [window] ウィンドウのタイトルを変更する
       *[surface] ターミナルのタイトルを変更する
    }
    .body = 空白にした場合、デフォルトのタイトルを使用します。
    .cancel = キャンセル
    .ok = OK

window-header =
    .new-tab = 新しいタブ
    .new-split = 新しい分割
    .view-open-tabs = 開いているすべてのタブを表示
    .main-menu = メインメニュー

window-toast =
    .config-reloaded = 設定を再読み込みしました
    .copied = クリップボードにコピーしました
    .cleared = クリップボードを空にしました

window-split-menu =
    .split-up = 上に分割
    .split-down = 下に分割
    .split-left = 左に分割
    .split-right = 右に分割

window-main-menu =
    .copy = コピー
    .paste = 貼り付け
    .change-window-title = ウィンドウのタイトルを変更…
    .new-window = 新しいウィンドウ
    .close-window = ウィンドウを閉じる
    .change-tab-title = タブのタイトルを変更…
    .new-tab = 新しいタブ
    .close-tab = タブを閉じる
    .split = 分割
    .change-title = タイトルを変更…
    .split-up = 上に分割
    .split-down = 下に分割
    .split-left = 左に分割
    .split-right = 右に分割
    .clear = クリア
    .reset = リセット
    .command-palette = コマンドパレット
    .terminal-inspector = 端末インスペクター
    .config = 設定
    .open-config = OS既定のエディターで設定ファイルを開く
    .open-config-new-window = 新しいウィンドウで設定ファイルを開く
    .reload-config = 設定ファイルの再読み込み
    .about = { -app-name } について
    .quit = 終了

window-tab-menu =
    .change-tab-title = タブのタイトルを変更…
    .change-tab-color = タブの色を変更…

command-reset = ターミナルをリセット
    .description = ターミナルの状態をリセットします。

command-copy-to-clipboard-mixed = クリップボードにコピー
    .description = 選択したテキストを、プレーンテキストと書式付きの両方の形式でクリップボードにコピーします。

command-copy-to-clipboard-plain = 選択範囲をプレーンテキストでコピー
    .description = 選択したテキストをプレーンテキストとしてクリップボードにコピーします。

command-copy-to-clipboard-vt = 選択範囲をANSIシーケンスとしてコピー
    .description = 選択したテキストをANSIエスケープシーケンスとしてクリップボードにコピーします。

command-copy-to-clipboard-html = 選択範囲をHTML形式でコピー
    .description = 選択したテキストをHTML形式でクリップボードにコピーします。

command-copy-url-to-clipboard = URLをコピー
    .description = カーソル位置のURLをクリップボードにコピーします。

command-copy-title-to-clipboard = ターミナルのタイトルをコピー
    .description = ターミナルのタイトルをクリップボードにコピーします。タイトルが設定されていない場合は何もしません。

command-paste-from-clipboard = クリップボードから貼り付け
    .description = 通常のクリップボードの内容を貼り付けます。

command-paste-from-selection = 選択クリップボードから貼り付け
    .description = 選択クリップボードの内容を貼り付けます。

command-start-search = 検索を開始
    .description = 検索中でない場合は検索を開始します。

command-search-selection = 選択中のテキストを検索
    .description = 現在選択しているテキストで検索を開始します。

command-end-search = 検索を終了
    .description = 検索中の場合は検索を終了し、検索用のUIを非表示にします。

command-navigate-search-next = 次の検索結果
    .description = 次の検索結果がある場合はそこへ移動します。

command-navigate-search-previous = 前の検索結果
    .description = 前の検索結果がある場合はそこへ移動します。

command-increase-font-size = フォントサイズを大きくする
    .description = フォントサイズを1ポイント大きくします。

command-decrease-font-size = フォントサイズを小さくする
    .description = フォントサイズを1ポイント小さくします。

command-reset-font-size = フォントサイズをリセット
    .description = フォントサイズをデフォルトに戻します。

command-clear-screen = 画面をクリア
    .description = 画面とスクロールバックをクリアします。

command-select-all = すべて選択
    .description = 画面上のすべてのテキストを選択します。

command-scroll-to-top = 最上部へスクロール
    .description = 画面の最上部までスクロールします。

command-scroll-to-bottom = 最下部へスクロール
    .description = 画面の最下部までスクロールします。

command-scroll-to-selection = 選択範囲へスクロール
    .description = 選択したテキストまでスクロールします。

command-scroll-page-up = 1ページ上へスクロール
    .description = 画面を1ページ分上へスクロールします。

command-scroll-page-down = 1ページ下へスクロール
    .description = 画面を1ページ分下へスクロールします。

command-write-screen-file-copy = 画面を一時ファイルに保存してパスをコピー
    .description = 画面の内容を一時ファイルに保存し、そのパスをクリップボードにコピーします。

command-write-screen-file-paste = 画面を一時ファイルに保存してパスを貼り付け
    .description = 画面の内容を一時ファイルに保存し、そのパスをターミナルに貼り付けます。

command-write-screen-file-open = 画面を一時ファイルに保存して開く
    .description = 画面の内容を一時ファイルに保存し、そのファイルを開きます。

command-write-screen-file-copy-html = 画面をHTML形式で一時ファイルに保存してパスをコピー
    .description = 画面の内容をHTML形式で一時ファイルに保存し、そのパスをクリップボードにコピーします。

command-write-screen-file-paste-html = 画面をHTML形式で一時ファイルに保存してパスを貼り付け
    .description = 画面の内容をHTML形式で一時ファイルに保存し、そのパスをターミナルに貼り付けます。

command-write-screen-file-open-html = 画面をHTML形式で一時ファイルに保存して開く
    .description = 画面の内容をHTML形式で一時ファイルに保存し、そのファイルを開きます。

command-write-screen-file-copy-vt = 画面をANSIシーケンスとして一時ファイルに保存してパスをコピー
    .description = 画面の内容をANSIエスケープシーケンスとして一時ファイルに保存し、そのパスをクリップボードにコピーします。

command-write-screen-file-paste-vt = 画面をANSIシーケンスとして一時ファイルに保存してパスを貼り付け
    .description = 画面の内容をANSIエスケープシーケンスとして一時ファイルに保存し、そのパスをターミナルに貼り付けます。

command-write-screen-file-open-vt = 画面をANSIシーケンスとして一時ファイルに保存して開く
    .description = 画面の内容をANSIエスケープシーケンスとして一時ファイルに保存し、そのファイルを開きます。

command-write-selection-file-copy = 選択範囲を一時ファイルに保存してパスをコピー
    .description = 選択範囲の内容を一時ファイルに保存し、そのパスをクリップボードにコピーします。

command-write-selection-file-paste = 選択範囲を一時ファイルに保存してパスを貼り付け
    .description = 選択範囲の内容を一時ファイルに保存し、そのパスをターミナルに貼り付けます。

command-write-selection-file-open = 選択範囲を一時ファイルに保存して開く
    .description = 選択範囲の内容を一時ファイルに保存し、そのファイルを開きます。

command-write-selection-file-copy-html = 選択範囲をHTML形式で一時ファイルに保存してパスをコピー
    .description = 選択範囲の内容をHTML形式で一時ファイルに保存し、そのパスをクリップボードにコピーします。

command-write-selection-file-paste-html = 選択範囲をHTML形式で一時ファイルに保存してパスを貼り付け
    .description = 選択範囲の内容をHTML形式で一時ファイルに保存し、そのパスをターミナルに貼り付けます。

command-write-selection-file-open-html = 選択範囲をHTML形式で一時ファイルに保存して開く
    .description = 選択範囲の内容をHTML形式で一時ファイルに保存し、そのファイルを開きます。

command-write-selection-file-copy-vt = 選択範囲をANSIシーケンスとして一時ファイルに保存してパスをコピー
    .description = 選択範囲の内容をANSIエスケープシーケンスとして一時ファイルに保存し、そのパスをクリップボードにコピーします。

command-write-selection-file-paste-vt = 選択範囲をANSIシーケンスとして一時ファイルに保存してパスを貼り付け
    .description = 選択範囲の内容をANSIエスケープシーケンスとして一時ファイルに保存し、そのパスをターミナルに貼り付けます。

command-write-selection-file-open-vt = 選択範囲をANSIシーケンスとして一時ファイルに保存して開く
    .description = 選択範囲の内容をANSIエスケープシーケンスとして一時ファイルに保存し、そのファイルを開きます。

command-new-window = 新しいウィンドウ
    .description = 新しいウィンドウを開きます。

command-new-tab = 新しいタブ
    .description = 新しいタブを開きます。

command-move-tab-left = タブを左に移動
    .description = 現在のタブを左に移動します。

command-move-tab-right = タブを右に移動
    .description = 現在のタブを右に移動します。

command-move-tab-to-new-window = タブを新しいウィンドウに移動
    .description = 現在のタブを新しいウィンドウに移動します。

command-toggle-tab-overview = タブの一覧表示を切り替え
    .description = タブ一覧の表示と非表示を切り替えます。

command-prompt-surface-title = ターミナルのタイトルを変更…
    .description = 現在のターミナルのタイトルを入力するダイアログを開きます。

command-prompt-tab-title = タブのタイトルを変更…
    .description = 現在のタブのタイトルを入力するダイアログを開きます。

command-prompt-window-title = ウィンドウのタイトルを変更…

command-new-split-left = 左に分割
    .description = ターミナルを左に分割します。

command-new-split-right = 右に分割
    .description = ターミナルを右に分割します。

command-new-split-up = 上に分割
    .description = ターミナルを上に分割します。

command-new-split-down = 下に分割
    .description = ターミナルを下に分割します。

command-goto-split-previous = 前の分割ウィンドウにフォーカス
    .description = 前の分割ウィンドウがあればフォーカスを移動します。

command-goto-split-next = 次の分割ウィンドウにフォーカス
    .description = 次の分割ウィンドウがあればフォーカスを移動します。

command-goto-split-left = 左の分割ウィンドウにフォーカス
    .description = 左の分割ウィンドウがあればフォーカスを移動します。

command-goto-split-right = 右の分割ウィンドウにフォーカス
    .description = 右の分割ウィンドウがあればフォーカスを移動します。

command-goto-split-up = 上の分割ウィンドウにフォーカス
    .description = 上の分割ウィンドウがあればフォーカスを移動します。

command-goto-split-down = 下の分割ウィンドウにフォーカス
    .description = 下の分割ウィンドウがあればフォーカスを移動します。

command-goto-window-previous = 前のウィンドウにフォーカス
    .description = 前のウィンドウがあればフォーカスを移動します。

command-goto-window-next = 次のウィンドウにフォーカス
    .description = 次のウィンドウがあればフォーカスを移動します。

command-toggle-split-zoom = 分割ウィンドウの拡大表示を切り替え
    .description = 現在の分割ウィンドウの拡大表示を切り替えます。

command-toggle-readonly = 読み取り専用モードを切り替え
    .description = 現在のターミナルの読み取り専用モードの有効と無効を切り替えます。

command-equalize-splits = 分割ウィンドウのサイズを均等にする
    .description = すべての分割ウィンドウのサイズを均等にします。

command-reset-window-size = ウィンドウサイズをリセット
    .description = ウィンドウのサイズをデフォルトに戻します。

command-inspector-toggle = インスペクターの表示を切り替え
    .description = インスペクターの表示と非表示を切り替えます。

command-show-gtk-inspector = GTKインスペクターを表示
    .description = GTKインスペクターを表示します。

command-show-on-screen-keyboard = スクリーンキーボードを表示
    .description = スクリーンキーボードが利用可能な場合に表示します。

command-open-config-os-open = OS既定のエディターで設定ファイルを開く
    .description = OS既定のエディターで設定ファイルを開きます。

command-open-config-new-window = 新しいターミナルウィンドウで設定ファイルを開く
    .description = $EDITOR または $VISUAL で指定されたエディターを使い、新しいウィンドウで設定ファイルを開きます。

command-reload-config = 設定ファイルの再読み込み
    .description = 設定ファイルを再読み込みします。

command-close-surface = ターミナルを閉じる
    .description = 現在のターミナルを閉じます。

command-close-tab-this = タブを閉じる
    .description = 現在のタブを閉じます。

command-close-tab-other = 他のタブを閉じる
    .description = 現在のタブを除き、このウィンドウ内のすべてのタブを閉じます。

command-close-tab-right = 右側のタブを閉じる
    .description = 現在のタブより右側にあるすべてのタブを閉じます。

command-close-window = ウィンドウを閉じる
    .description = 現在のウィンドウを閉じます。

command-close-all-windows = すべてのウィンドウを閉じる
    .description = すべてのウィンドウを閉じます。

command-toggle-maximize = 最大化を切り替え
    .description = 現在のウィンドウの最大化状態を切り替えます。

command-toggle-fullscreen = 全画面表示を切り替え
    .description = 現在のウィンドウの全画面表示を切り替えます。

command-toggle-window-decorations = ウィンドウ装飾の表示を切り替え
    .description = ウィンドウ装飾の表示と非表示を切り替えます。

command-toggle-window-float-on-top = 最前面表示を切り替え
    .description = 現在のウィンドウを常に最前面に表示するかどうかを切り替えます。

command-toggle-secure-input = セキュア入力を切り替え
    .description = セキュア入力モードの有効と無効を切り替えます。

command-toggle-mouse-reporting = マウスイベントの送信を切り替え
    .description = ターミナルで実行中のアプリケーションにマウスイベントを送信するかどうかを切り替えます。

command-toggle-background-opacity = 背景の不透明度を切り替え
    .description = 透過設定で起動したウィンドウの背景の不透明度を切り替えます。

command-check-for-updates = 更新を確認
    .description = アプリケーションの更新を確認します。

command-undo = 元に戻す
    .description = 直前の操作を元に戻します。

command-redo = やり直す
    .description = 直前に取り消した操作をやり直します。

command-quit = 終了
    .description = アプリケーションを終了します。

command-text-ghost =
    .description = ターミナルに { -app-name }（👻）を入力します。
