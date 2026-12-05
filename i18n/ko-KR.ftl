### Korean translations for com.mitchellh.ghostty package.
### Copyright (C) 2025 Mitchell Hashimoto
### This file is distributed under the same license as the com.mitchellh.ghostty package.
### Ruben Engelbrecht <hey@rme.gg>, 2025.
### GyuYong Jung <obliviscence@gmail.com>, 2026.
### dobbylee <leekw1245@gmail.com>, 2026.

# The product name, so that a language which declines or transliterates it
# can do so once, here, rather than in every message that uses it.
-app-name = Ghostty

about-dialog =
    .developer-name = { -app-name } 개발자들

global-keybind-unavailable = 전역 단축키를 사용할 수 없음
    .revoked = 시스템에서 단축키 등록을 취소했습니다.
    .denied = 시스템에서 단축키 등록을 거부했습니다.

export-io-events-dialog = 터미널 입출력 이벤트 내보내기
    .accept = 내보내기
    .cancel = 취소

config-editor-window-title = 설정 파일 편집 중 { $path }

clipboard-confirm-dialog = 클립보드 액세스 권한 부여
    .deny = 거부
    .allow = 허용
    .write-body = 응용 프로그램이 클립보드에 쓰기를 시도하고 있습니다. 현재 클립보드 내용은 아래와 같습니다.
    .read-body = 응용 프로그램이 클립보드에서 읽기를 시도하고 있습니다. 현재 클립보드 내용은 아래와 같습니다.
    .unsafe-paste-heading = 경고: 잠재적으로 안전하지 않은 붙여넣기
    .unsafe-paste-body = 이 텍스트를 터미널에 붙여넣으면 일부 명령이 실행될 수 있어 위험할 수 있습니다.
    .remember = 이 분할에 대한 선택 기억하기
    .remember-hint = 이 창을 다시 보려면 설정을 다시 불러오세요

close-confirm-dialog =
    { $target ->
        [app] { -app-name }를 종료하시겠습니까?
        [tab] 탭을 닫으시겠습니까?
        [window] 창을 닫으시겠습니까?
       *[surface] 분할을 닫으시겠습니까?
    }
    .body =
        { $target ->
            [app] 모든 터미널 세션이 종료됩니다.
            [tab] 이 탭의 모든 터미널 세션이 종료됩니다.
            [window] 이 창의 모든 터미널 세션이 종료됩니다.
           *[surface] 이 분할에서 현재 실행 중인 프로세스가 종료됩니다.
        }
    .cancel = 취소
    .close = 닫기

command-palette =
    .placeholder = 명령을 실행하세요…

command-finished-notification =
    .finished = 명령 완료
    .succeeded = 명령 성공
    .failed = 명령 실패

child-exited-banner =
    .succeeded = 명령 성공
    .failed = 명령 실패
    .close = 닫기

config-errors-dialog = 설정 오류
    .body = 설정에 하나 이상의 문제가 발견되었습니다. 아래 오류를 확인한 후 설정을 다시 불러오거나 무시하세요.
    .ignore = 무시
    .reload = 설정 값 다시 불러오기

debug-warning = ⚠️ { -app-name } 디버그 빌드로 실행 중입니다! 성능이 저하됩니다.

inspector-window = { -app-name }: 터미널 인스펙터

search-overlay =
    .placeholder = 찾기…
    .previous = 이전 결과
    .next = 다음 결과
    .close = 닫기

surface-error-page = 이런!
    .description = 렌더링을 위한 OpenGL 컨텍스트를 가져올 수 없습니다.

surface-read-only = 읽기 전용
    .tooltip = 이 터미널은 읽기 전용 모드입니다. 콘텐츠를 보고 선택하고 스크롤할 수는 있지만 실행 중인 애플리케이션으로 입력 이벤트가 전송되지 않습니다.

surface-context-menu =
    .copy = 복사
    .paste = 붙여넣기
    .notify-on-next-command-finish = 다음 명령 완료 시 알림
    .clear = 지우기
    .reset = 초기화
    .split = 나누기
    .change-title = 제목 변경…
    .split-up = 위로 창 나누기
    .split-down = 아래로 창 나누기
    .split-left = 왼쪽으로 창 나누기
    .split-right = 오른쪽으로 창 나누기
    .close-split = 분할 닫기
    .tab = 탭
    .change-tab-title = 탭 제목 변경…
    .new-tab = 새 탭
    .close-tab = 탭 닫기
    .window = 창
    .change-window-title = 창 제목 변경…
    .new-window = 새 창
    .close-window = 창 닫기
    .config = 설정
    .open-config = 시스템 기본 편집기에서 설정 열기
    .open-config-new-window = 새 창에서 설정 열기
    .reload-config = 설정 값 다시 불러오기

tab-color-dialog =
    .cancel = 취소

title-dialog =
    { $target ->
        [tab] 탭 제목 변경
        [window] 창 제목 변경
       *[surface] 터미널 제목 변경
    }
    .body = 제목란을 비워 두면 기본값으로 복원됩니다.
    .cancel = 취소
    .ok = 확인

window-header =
    .new-tab = 새 탭
    .new-split = 새 분할
    .view-open-tabs = 열린 탭 보기
    .main-menu = 메인 메뉴

window-toast =
    .config-reloaded = 설정값을 다시 불러왔습니다
    .copied = 클립보드에 복사됨
    .cleared = 클립보드 지워짐

window-split-menu =
    .split-up = 위로 창 나누기
    .split-down = 아래로 창 나누기
    .split-left = 왼쪽으로 창 나누기
    .split-right = 오른쪽으로 창 나누기

window-main-menu =
    .copy = 복사
    .paste = 붙여넣기
    .change-window-title = 창 제목 변경…
    .new-window = 새 창
    .close-window = 창 닫기
    .change-tab-title = 탭 제목 변경…
    .new-tab = 새 탭
    .close-tab = 탭 닫기
    .split = 나누기
    .change-title = 제목 변경…
    .split-up = 위로 창 나누기
    .split-down = 아래로 창 나누기
    .split-left = 왼쪽으로 창 나누기
    .split-right = 오른쪽으로 창 나누기
    .clear = 지우기
    .reset = 초기화
    .command-palette = 명령 팔레트
    .terminal-inspector = 터미널 인스펙터
    .config = 설정
    .open-config = 시스템 기본 편집기에서 설정 열기
    .open-config-new-window = 새 창에서 설정 열기
    .reload-config = 설정 값 다시 불러오기
    .about = { -app-name } 정보
    .quit = 종료

window-tab-menu =
    .change-tab-title = 탭 제목 변경…

command-reset = 터미널 초기화
    .description = 터미널을 초기 상태로 되돌립니다.

command-copy-to-clipboard-mixed = 클립보드에 복사
    .description = 선택한 텍스트를 일반 텍스트와 서식 있는 텍스트 형식으로 클립보드에 복사합니다.

command-copy-to-clipboard-plain = 선택 영역을 일반 텍스트로 클립보드에 복사
    .description = 선택한 텍스트를 일반 텍스트로 클립보드에 복사합니다.

command-copy-to-clipboard-vt = 선택 영역을 ANSI 시퀀스로 클립보드에 복사
    .description = 선택한 텍스트를 ANSI 이스케이프 시퀀스로 클립보드에 복사합니다.

command-copy-to-clipboard-html = 선택 영역을 HTML로 클립보드에 복사
    .description = 선택한 텍스트를 HTML로 클립보드에 복사합니다.

command-copy-url-to-clipboard = URL을 클립보드에 복사
    .description = 마우스 커서가 가리키는 URL을 클립보드에 복사합니다.

command-copy-title-to-clipboard = 터미널 제목을 클립보드에 복사
    .description = 터미널 제목을 클립보드에 복사합니다. 터미널 제목이 설정되지 않은 경우에는 아무 작업도 하지 않습니다.

command-paste-from-clipboard = 클립보드에서 붙여넣기
    .description = 기본 클립보드의 내용을 붙여넣습니다.

command-paste-from-selection = 선택 클립보드에서 붙여넣기
    .description = 선택 클립보드의 내용을 붙여넣습니다.

command-start-search = 검색 시작
    .description = 진행 중인 검색이 없으면 검색을 시작합니다.

command-search-selection = 선택 영역 검색
    .description = 현재 선택한 텍스트를 검색합니다.

command-end-search = 검색 종료
    .description = 진행 중인 검색을 종료하고 관련 화면 요소를 숨깁니다.

command-navigate-search-next = 다음 검색 결과
    .description = 다음 검색 결과가 있으면 해당 결과로 이동합니다.

command-navigate-search-previous = 이전 검색 결과
    .description = 이전 검색 결과가 있으면 해당 결과로 이동합니다.

command-increase-font-size = 글꼴 크기 키우기
    .description = 글꼴 크기를 1포인트 키웁니다.

command-decrease-font-size = 글꼴 크기 줄이기
    .description = 글꼴 크기를 1포인트 줄입니다.

command-reset-font-size = 글꼴 크기 초기화
    .description = 글꼴 크기를 기본값으로 되돌립니다.

command-clear-screen = 화면 지우기
    .description = 화면과 스크롤백을 지웁니다.

command-select-all = 모두 선택
    .description = 화면의 모든 텍스트를 선택합니다.

command-scroll-to-top = 맨 위로 스크롤
    .description = 화면 맨 위로 스크롤합니다.

command-scroll-to-bottom = 맨 아래로 스크롤
    .description = 화면 맨 아래로 스크롤합니다.

command-scroll-to-selection = 선택 영역으로 스크롤
    .description = 선택한 텍스트가 있는 위치로 스크롤합니다.

command-scroll-page-up = 한 페이지 위로 스크롤
    .description = 화면을 한 페이지 위로 스크롤합니다.

command-scroll-page-down = 한 페이지 아래로 스크롤
    .description = 화면을 한 페이지 아래로 스크롤합니다.

command-write-screen-file-copy = 화면을 임시 파일에 저장하고 경로 복사
    .description = 화면 내용을 임시 파일에 저장하고 파일 경로를 클립보드에 복사합니다.

command-write-screen-file-paste = 화면을 임시 파일에 저장하고 경로 붙여넣기
    .description = 화면 내용을 임시 파일에 저장하고 파일 경로를 붙여넣습니다.

command-write-screen-file-open = 화면을 임시 파일에 저장하고 열기
    .description = 화면 내용을 임시 파일에 저장하고 파일을 엽니다.

command-write-screen-file-copy-html = 화면을 HTML 형식으로 임시 파일에 저장하고 경로 복사
    .description = 화면 내용을 HTML 형식으로 임시 파일에 저장하고 파일 경로를 클립보드에 복사합니다.

command-write-screen-file-paste-html = 화면을 HTML 형식으로 임시 파일에 저장하고 경로 붙여넣기
    .description = 화면 내용을 HTML 형식으로 임시 파일에 저장하고 파일 경로를 붙여넣습니다.

command-write-screen-file-open-html = 화면을 HTML 형식으로 임시 파일에 저장하고 열기
    .description = 화면 내용을 HTML 형식으로 임시 파일에 저장하고 파일을 엽니다.

command-write-screen-file-copy-vt = 화면을 ANSI 시퀀스로 임시 파일에 저장하고 경로 복사
    .description = 화면 내용을 ANSI 이스케이프 시퀀스로 임시 파일에 저장하고 파일 경로를 클립보드에 복사합니다.

command-write-screen-file-paste-vt = 화면을 ANSI 시퀀스로 임시 파일에 저장하고 경로 붙여넣기
    .description = 화면 내용을 ANSI 이스케이프 시퀀스로 임시 파일에 저장하고 파일 경로를 붙여넣습니다.

command-write-screen-file-open-vt = 화면을 ANSI 시퀀스로 임시 파일에 저장하고 열기
    .description = 화면 내용을 ANSI 이스케이프 시퀀스로 임시 파일에 저장하고 파일을 엽니다.

command-write-selection-file-copy = 선택 영역을 임시 파일에 저장하고 경로 복사
    .description = 선택 영역을 임시 파일에 저장하고 파일 경로를 클립보드에 복사합니다.

command-write-selection-file-paste = 선택 영역을 임시 파일에 저장하고 경로 붙여넣기
    .description = 선택 영역을 임시 파일에 저장하고 파일 경로를 붙여넣습니다.

command-write-selection-file-open = 선택 영역을 임시 파일에 저장하고 열기
    .description = 선택 영역을 임시 파일에 저장하고 파일을 엽니다.

command-write-selection-file-copy-html = 선택 영역을 HTML 형식으로 임시 파일에 저장하고 경로 복사
    .description = 선택 영역을 HTML 형식으로 임시 파일에 저장하고 파일 경로를 클립보드에 복사합니다.

command-write-selection-file-paste-html = 선택 영역을 HTML 형식으로 임시 파일에 저장하고 경로 붙여넣기
    .description = 선택 영역을 HTML 형식으로 임시 파일에 저장하고 파일 경로를 붙여넣습니다.

command-write-selection-file-open-html = 선택 영역을 HTML 형식으로 임시 파일에 저장하고 열기
    .description = 선택 영역을 HTML 형식으로 임시 파일에 저장하고 파일을 엽니다.

command-write-selection-file-copy-vt = 선택 영역을 ANSI 시퀀스로 임시 파일에 저장하고 경로 복사
    .description = 선택 영역을 ANSI 이스케이프 시퀀스로 임시 파일에 저장하고 파일 경로를 클립보드에 복사합니다.

command-write-selection-file-paste-vt = 선택 영역을 ANSI 시퀀스로 임시 파일에 저장하고 경로 붙여넣기
    .description = 선택 영역을 ANSI 이스케이프 시퀀스로 임시 파일에 저장하고 파일 경로를 붙여넣습니다.

command-write-selection-file-open-vt = 선택 영역을 ANSI 시퀀스로 임시 파일에 저장하고 열기
    .description = 선택 영역을 ANSI 이스케이프 시퀀스로 임시 파일에 저장하고 파일을 엽니다.

command-new-window = 새 창
    .description = 새 창을 엽니다.

command-new-tab = 새 탭
    .description = 새 탭을 엽니다.

command-move-tab-left = 탭을 왼쪽으로 이동
    .description = 현재 탭을 왼쪽으로 이동합니다.

command-move-tab-right = 탭을 오른쪽으로 이동
    .description = 현재 탭을 오른쪽으로 이동합니다.

command-move-tab-to-new-window = 탭을 새 창으로 이동
    .description = 현재 탭을 새 창으로 이동합니다.

command-toggle-tab-overview = 탭 개요 표시 전환
    .description = 탭 개요를 표시하거나 숨깁니다.

command-prompt-surface-title = 터미널 제목 변경…
    .description = 현재 터미널의 새 제목을 입력합니다.

command-prompt-tab-title = 탭 제목 변경…
    .description = 현재 탭의 새 제목을 입력합니다.

command-prompt-window-title = 창 제목 변경…

command-new-split-left = 왼쪽으로 창 나누기
    .description = 터미널을 왼쪽으로 나눕니다.

command-new-split-right = 오른쪽으로 창 나누기
    .description = 터미널을 오른쪽으로 나눕니다.

command-new-split-up = 위로 창 나누기
    .description = 터미널을 위로 나눕니다.

command-new-split-down = 아래로 창 나누기
    .description = 터미널을 아래로 나눕니다.

command-goto-split-previous = 이전 분할로 포커스 이동
    .description = 이전 분할이 있으면 포커스를 이동합니다.

command-goto-split-next = 다음 분할로 포커스 이동
    .description = 다음 분할이 있으면 포커스를 이동합니다.

command-goto-split-left = 왼쪽 분할로 포커스 이동
    .description = 왼쪽 분할이 있으면 포커스를 이동합니다.

command-goto-split-right = 오른쪽 분할로 포커스 이동
    .description = 오른쪽 분할이 있으면 포커스를 이동합니다.

command-goto-split-up = 위쪽 분할로 포커스 이동
    .description = 위쪽 분할이 있으면 포커스를 이동합니다.

command-goto-split-down = 아래쪽 분할로 포커스 이동
    .description = 아래쪽 분할이 있으면 포커스를 이동합니다.

command-goto-window-previous = 이전 창으로 포커스 이동
    .description = 이전 창이 있으면 포커스를 이동합니다.

command-goto-window-next = 다음 창으로 포커스 이동
    .description = 다음 창이 있으면 포커스를 이동합니다.

command-toggle-split-zoom = 분할 확대/축소 전환
    .description = 현재 분할을 확대하거나 원래 크기로 되돌립니다.

command-toggle-readonly = 읽기 전용 모드 전환
    .description = 현재 터미널의 읽기 전용 모드를 켜거나 끕니다.

command-equalize-splits = 분할 크기 균등화
    .description = 모든 분할의 크기를 균등하게 맞춥니다.

command-reset-window-size = 창 크기 초기화
    .description = 창 크기를 기본값으로 되돌립니다.

command-inspector-toggle = 인스펙터 표시 전환
    .description = 인스펙터를 표시하거나 숨깁니다.

command-show-gtk-inspector = GTK 인스펙터 표시
    .description = GTK 인스펙터를 표시합니다.

command-show-on-screen-keyboard = 화상 키보드 표시
    .description = 화상 키보드를 사용할 수 있으면 표시합니다.

command-open-config-os-open = 시스템 기본 편집기에서 설정 열기
    .description = 시스템 기본 편집기로 설정 파일을 엽니다.

command-open-config-new-window = 새 터미널 창에서 설정 열기
    .description = $EDITOR 또는 $VISUAL을 사용하여 새 창에서 설정 파일을 엽니다.

command-reload-config = 설정 값 다시 불러오기
    .description = 설정 파일을 다시 불러옵니다.

command-close-surface = 터미널 닫기
    .description = 현재 터미널을 닫습니다.

command-close-tab-this = 탭 닫기
    .description = 현재 탭을 닫습니다.

command-close-tab-other = 다른 탭 닫기
    .description = 이 창에서 현재 탭을 제외한 모든 탭을 닫습니다.

command-close-tab-right = 오른쪽 탭 닫기
    .description = 현재 탭 오른쪽의 모든 탭을 닫습니다.

command-close-window = 창 닫기
    .description = 현재 창을 닫습니다.

command-close-all-windows = 모든 창 닫기
    .description = 모든 창을 닫습니다.

command-toggle-maximize = 창 최대화 전환
    .description = 현재 창을 최대화하거나 원래 크기로 복원합니다.

command-toggle-fullscreen = 전체 화면 전환
    .description = 현재 창의 전체 화면 모드를 켜거나 끕니다.

command-toggle-window-decorations = 창 장식 표시 전환
    .description = 창 장식을 표시하거나 숨깁니다.

command-toggle-window-float-on-top = 항상 위에 표시 전환
    .description = 현재 창의 항상 위에 표시 기능을 켜거나 끕니다.

command-toggle-secure-input = 보안 입력 전환
    .description = 보안 입력 모드를 켜거나 끕니다.

command-toggle-mouse-reporting = 마우스 이벤트 전달 전환
    .description = 터미널 애플리케이션에 마우스 이벤트를 전달하는 기능을 켜거나 끕니다.

command-toggle-background-opacity = 배경 불투명도 전환
    .description = 투명하게 시작된 창의 배경을 불투명하게 표시하거나 원래 투명도로 되돌립니다.

command-check-for-updates = 업데이트 확인
    .description = 애플리케이션의 업데이트를 확인합니다.

command-undo = 실행 취소
    .description = 마지막 작업을 실행 취소합니다.

command-redo = 다시 실행
    .description = 마지막으로 실행 취소한 작업을 다시 실행합니다.

command-quit = 종료
    .description = 애플리케이션을 종료합니다.

command-text-ghost =
    .description = 터미널에 작은 유령 하나를 입력합니다.
