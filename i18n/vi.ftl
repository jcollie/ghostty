### Vietnamese translations for com.mitchellh.ghostty package.
### Copyright (C) 2026 "Mitchell Hashimoto, Ghostty contributors"
### This file is distributed under the same license as the com.mitchellh.ghostty package.
### Anh Thang <buianhthang89@gmail.com>, 2026.

# The product name, so that a language which declines or transliterates it
# can do so once, here, rather than in every message that uses it.
-app-name = Ghostty

about-dialog =
    .developer-name = Các nhà phát triển { -app-name }

global-keybind-unavailable = Tổ hợp phím toàn cục không khả dụng
    .revoked = Tổ hợp phím đã bị hệ thống thu hồi.
    .denied = Tổ hợp phím đã bị hệ thống từ chối.

export-io-events-dialog = Xuất các sự kiện I/O của terminal
    .accept = Xuất
    .cancel = Hủy

config-editor-window-title = Đang chỉnh sửa tệp cấu hình { $path }

clipboard-confirm-dialog = Cho phép truy cập Bảng tạm
    .deny = Từ chối
    .allow = Cho phép
    .write-body = Một ứng dụng đang cố gắng ghi vào bảng tạm. Nội dung hiện tại của bảng tạm được hiển thị bên dưới.
    .read-body = Một ứng dụng đang cố gắng đọc từ bảng tạm. Nội dung hiện tại của bảng tạm được hiển thị bên dưới.
    .unsafe-paste-heading = Cảnh báo: Thao tác Dán có thể không an toàn
    .unsafe-paste-body = Dán văn bản này vào terminal có thể nguy hiểm vì có vẻ như một số lệnh sẽ bị thực thi.
    .remember = Ghi nhớ lựa chọn cho phần chia màn hình này
    .remember-hint = Tải lại cấu hình để hiển thị lại thông báo này

close-confirm-dialog =
    { $target ->
        [app] Thoát { -app-name }?
        [tab] Đóng Tab?
        [window] Đóng cửa sổ?
       *[surface] Đóng phần chia màn hình?
    }
    .body =
        { $target ->
            [app] Tất cả các phiên làm việc terminal sẽ bị chấm dứt.
            [tab] Tất cả các phiên làm việc terminal trong tab này sẽ bị chấm dứt.
            [window] Tất cả các phiên làm việc terminal trong cửa sổ này sẽ bị chấm dứt.
           *[surface] Tiến trình đang chạy trong phần chia này sẽ bị chấm dứt.
        }
    .cancel = Hủy
    .close = Đóng

command-palette =
    .placeholder = Thực thi lệnh…

command-finished-notification =
    .finished = Lệnh đã kết thúc
    .succeeded = Lệnh đã thực thi thành công
    .failed = Lệnh thực thi thất bại

child-exited-banner =
    .succeeded = Lệnh đã thực thi thành công
    .failed = Lệnh thực thi thất bại
    .close = Đóng

config-errors-dialog = Lỗi cấu hình
    .body = Phát hiện một hoặc nhiều lỗi cấu hình. Vui lòng xem xét các lỗi bên dưới, sau đó tải lại cấu hình hoặc bỏ qua các lỗi này.
    .ignore = Bỏ qua
    .reload = Tải lại cấu hình

debug-warning = ⚠️ Bạn đang chạy bản build thử nghiệm (debug) của { -app-name }! Hiệu năng sẽ bị giảm.

inspector-window = { -app-name }: Bộ kiểm tra Terminal

search-overlay =
    .placeholder = Tìm kiếm…
    .previous = Kết quả trước đó
    .next = Kết quả tiếp theo
    .close = Đóng

surface-error-page = Ôi hỏng rồi.
    .description = Không thể lấy ngữ cảnh OpenGL để hiển thị.

surface-read-only = Chỉ đọc
    .tooltip = Terminal này đang ở chế độ chỉ đọc. Bạn vẫn có thể xem, chọn và cuộn nội dung, nhưng các sự kiện nhập liệu sẽ không được gửi đến ứng dụng.

surface-context-menu =
    .copy = Sao chép
    .paste = Dán
    .notify-on-next-command-finish = Thông báo khi lệnh tiếp theo kết thúc
    .clear = Xóa
    .reset = Đặt lại
    .split = Chia màn hình
    .change-title = Đổi tiêu đề…
    .split-up = Chia lên trên
    .split-down = Chia xuống dưới
    .split-left = Chia sang trái
    .split-right = Chia sang phải
    .close-split = Đóng chia màn hình
    .tab = Tab
    .change-tab-title = Đổi tiêu đề Tab…
    .new-tab = Tab mới
    .close-tab = Đóng Tab
    .window = Cửa sổ
    .change-window-title = Đổi tiêu đề cửa sổ…
    .new-window = Cửa sổ mới
    .close-window = Đóng cửa sổ
    .config = Cấu hình
    .open-config = Mở cấu hình bằng trình chỉnh sửa của hệ điều hành
    .open-config-new-window = Mở cấu hình trong cửa sổ mới
    .reload-config = Tải lại cấu hình

tab-color-dialog =
    .cancel = Hủy

title-dialog =
    { $target ->
        [tab] Đổi tiêu đề Tab
        [window] Đổi tiêu đề cửa sổ
       *[surface] Đổi tiêu đề Terminal
    }
    .body = Để trống để khôi phục tiêu đề mặc định.
    .cancel = Hủy
    .ok = Đồng ý

window-header =
    .new-tab = Tab mới
    .new-split = Chia màn hình mới
    .view-open-tabs = Xem các Tab đang mở
    .main-menu = Trình đơn chính

window-toast =
    .config-reloaded = Đã tải lại cấu hình
    .copied = Đã sao chép vào bảng tạm
    .cleared = Đã xóa sạch bảng tạm

window-split-menu =
    .split-up = Chia lên trên
    .split-down = Chia xuống dưới
    .split-left = Chia sang trái
    .split-right = Chia sang phải

window-main-menu =
    .copy = Sao chép
    .paste = Dán
    .change-window-title = Đổi tiêu đề cửa sổ…
    .new-window = Cửa sổ mới
    .close-window = Đóng cửa sổ
    .change-tab-title = Đổi tiêu đề Tab…
    .new-tab = Tab mới
    .close-tab = Đóng Tab
    .split = Chia màn hình
    .change-title = Đổi tiêu đề…
    .split-up = Chia lên trên
    .split-down = Chia xuống dưới
    .split-left = Chia sang trái
    .split-right = Chia sang phải
    .clear = Xóa
    .reset = Đặt lại
    .command-palette = Bảng lệnh
    .terminal-inspector = Bộ kiểm tra Terminal
    .config = Cấu hình
    .open-config = Mở cấu hình bằng trình chỉnh sửa của hệ điều hành
    .open-config-new-window = Mở cấu hình trong cửa sổ mới
    .reload-config = Tải lại cấu hình
    .about = Về { -app-name }
    .quit = Thoát

window-tab-menu =
    .change-tab-title = Đổi tiêu đề Tab…

command-reset = Đặt lại Terminal
    .description = Đặt lại terminal về trạng thái ban đầu.

command-copy-to-clipboard-mixed = Sao chép vào bảng tạm
    .description = Sao chép văn bản đã chọn vào bảng tạm dưới dạng thuần và có định dạng.

command-copy-to-clipboard-plain = Sao chép vùng chọn dưới dạng văn bản thuần vào bảng tạm
    .description = Sao chép văn bản đã chọn dưới dạng văn bản thuần vào bảng tạm.

command-copy-to-clipboard-vt = Sao chép vùng chọn dưới dạng chuỗi ANSI vào bảng tạm
    .description = Sao chép văn bản đã chọn dưới dạng chuỗi thoát ANSI vào bảng tạm.

command-copy-to-clipboard-html = Sao chép vùng chọn dưới dạng HTML vào bảng tạm
    .description = Sao chép văn bản đã chọn dưới dạng HTML vào bảng tạm.

command-copy-url-to-clipboard = Sao chép URL vào bảng tạm
    .description = Sao chép URL dưới con trỏ chuột vào bảng tạm.

command-copy-title-to-clipboard = Sao chép tiêu đề Terminal vào bảng tạm
    .description = Sao chép tiêu đề terminal vào bảng tạm. Nếu tiêu đề chưa được đặt, lệnh này không có hiệu lực.

command-paste-from-clipboard = Dán từ bảng tạm
    .description = Dán nội dung từ bảng tạm chính.

command-paste-from-selection = Dán từ vùng chọn
    .description = Dán nội dung từ bảng tạm vùng chọn.

command-start-search = Bắt đầu tìm kiếm
    .description = Bắt đầu tìm kiếm nếu chưa có tìm kiếm nào đang hoạt động.

command-search-selection = Tìm kiếm văn bản đã chọn
    .description = Bắt đầu tìm kiếm theo văn bản đang được chọn.

command-end-search = Kết thúc tìm kiếm
    .description = Kết thúc lượt tìm kiếm hiện tại (nếu có) và ẩn các phần tử giao diện.

command-navigate-search-next = Kết quả tìm kiếm tiếp theo
    .description = Chuyển đến kết quả tìm kiếm tiếp theo, nếu có.

command-navigate-search-previous = Kết quả tìm kiếm trước
    .description = Chuyển đến kết quả tìm kiếm trước đó, nếu có.

command-increase-font-size = Tăng cỡ chữ
    .description = Tăng cỡ chữ thêm 1 pt.

command-decrease-font-size = Giảm cỡ chữ
    .description = Giảm cỡ chữ đi 1 pt.

command-reset-font-size = Đặt lại cỡ chữ
    .description = Đặt lại cỡ chữ về mặc định.

command-clear-screen = Xóa màn hình
    .description = Xóa màn hình và lịch sử cuộn.

command-select-all = Chọn tất cả
    .description = Chọn toàn bộ văn bản trên màn hình.

command-scroll-to-top = Cuộn lên trên cùng
    .description = Cuộn lên đầu màn hình.

command-scroll-to-bottom = Cuộn xuống dưới cùng
    .description = Cuộn xuống cuối màn hình.

command-scroll-to-selection = Cuộn đến vùng chọn
    .description = Cuộn đến vị trí văn bản đang được chọn.

command-scroll-page-up = Cuộn lên một trang
    .description = Cuộn màn hình lên một trang.

command-scroll-page-down = Cuộn xuống một trang
    .description = Cuộn màn hình xuống một trang.

command-write-screen-file-copy = Sao chép màn hình vào tệp tạm và sao chép đường dẫn
    .description = Sao chép nội dung màn hình vào một tệp tạm và sao chép đường dẫn tệp vào bảng tạm.

command-write-screen-file-paste = Sao chép màn hình vào tệp tạm và dán đường dẫn
    .description = Sao chép nội dung màn hình vào một tệp tạm và dán đường dẫn tệp đó.

command-write-screen-file-open = Sao chép màn hình vào tệp tạm và mở
    .description = Sao chép nội dung màn hình vào một tệp tạm và mở tệp đó.

command-write-screen-file-copy-html = Sao chép màn hình dưới dạng HTML vào tệp tạm và sao chép đường dẫn
    .description = Sao chép nội dung màn hình dưới dạng HTML vào tệp tạm và sao chép đường dẫn vào bảng tạm.

command-write-screen-file-paste-html = Sao chép màn hình dưới dạng HTML vào tệp tạm và dán đường dẫn
    .description = Sao chép nội dung màn hình dưới dạng HTML vào tệp tạm và dán đường dẫn tệp đó.

command-write-screen-file-open-html = Sao chép màn hình dưới dạng HTML vào tệp tạm và mở
    .description = Sao chép nội dung màn hình dưới dạng HTML vào tệp tạm và mở tệp đó.

command-write-screen-file-copy-vt = Sao chép màn hình dưới dạng chuỗi ANSI vào tệp tạm và sao chép đường dẫn
    .description = Sao chép nội dung màn hình dưới dạng chuỗi thoát ANSI vào tệp tạm và sao chép đường dẫn vào bảng tạm.

command-write-screen-file-paste-vt = Sao chép màn hình dưới dạng chuỗi ANSI vào tệp tạm và dán đường dẫn
    .description = Sao chép nội dung màn hình dưới dạng chuỗi thoát ANSI vào tệp tạm và dán đường dẫn tệp đó.

command-write-screen-file-open-vt = Sao chép màn hình dưới dạng chuỗi ANSI vào tệp tạm và mở
    .description = Sao chép nội dung màn hình dưới dạng chuỗi thoát ANSI vào tệp tạm và mở tệp đó.

command-write-selection-file-copy = Sao chép vùng chọn vào tệp tạm và sao chép đường dẫn
    .description = Sao chép nội dung vùng chọn vào tệp tạm và sao chép đường dẫn vào bảng tạm.

command-write-selection-file-paste = Sao chép vùng chọn vào tệp tạm và dán đường dẫn
    .description = Sao chép nội dung vùng chọn vào tệp tạm và dán đường dẫn tệp đó.

command-write-selection-file-open = Sao chép vùng chọn vào tệp tạm và mở
    .description = Sao chép nội dung vùng chọn vào tệp tạm và mở tệp đó.

command-write-selection-file-copy-html = Sao chép vùng chọn dưới dạng HTML vào tệp tạm và sao chép đường dẫn
    .description = Sao chép nội dung vùng chọn dưới dạng HTML vào tệp tạm và sao chép đường dẫn vào bảng tạm.

command-write-selection-file-paste-html = Sao chép vùng chọn dưới dạng HTML vào tệp tạm và dán đường dẫn
    .description = Sao chép nội dung vùng chọn dưới dạng HTML vào tệp tạm và dán đường dẫn tệp đó.

command-write-selection-file-open-html = Sao chép vùng chọn dưới dạng HTML vào tệp tạm và mở
    .description = Sao chép nội dung vùng chọn dưới dạng HTML vào tệp tạm và mở tệp đó.

command-write-selection-file-copy-vt = Sao chép vùng chọn dưới dạng chuỗi ANSI vào tệp tạm và sao chép đường dẫn
    .description = Sao chép nội dung vùng chọn dưới dạng chuỗi thoát ANSI vào tệp tạm và sao chép đường dẫn vào bảng tạm.

command-write-selection-file-paste-vt = Sao chép vùng chọn dưới dạng chuỗi ANSI vào tệp tạm và dán đường dẫn
    .description = Sao chép nội dung vùng chọn dưới dạng chuỗi thoát ANSI vào tệp tạm và dán đường dẫn tệp đó.

command-write-selection-file-open-vt = Sao chép vùng chọn dưới dạng chuỗi ANSI vào tệp tạm và mở
    .description = Sao chép nội dung vùng chọn dưới dạng chuỗi thoát ANSI vào tệp tạm và mở tệp đó.

command-new-window = Cửa sổ mới
    .description = Mở một cửa sổ mới.

command-new-tab = Tab mới
    .description = Mở một tab mới.

command-move-tab-left = Di chuyển Tab sang trái
    .description = Di chuyển tab hiện tại sang trái.

command-move-tab-right = Di chuyển Tab sang phải
    .description = Di chuyển tab hiện tại sang phải.

command-move-tab-to-new-window = Chuyển Tab sang cửa sổ mới
    .description = Chuyển tab hiện tại sang một cửa sổ mới.

command-toggle-tab-overview = Bật/Tắt tổng quan các Tab
    .description = Bật hoặc tắt chế độ xem tổng quan các tab.

command-prompt-surface-title = Đổi tiêu đề Terminal…
    .description = Yêu cầu nhập tiêu đề mới cho terminal hiện tại.

command-prompt-tab-title = Đổi tiêu đề Tab…
    .description = Yêu cầu nhập tiêu đề mới cho tab hiện tại.

command-prompt-window-title = Đổi tiêu đề cửa sổ…

command-new-split-left = Chia sang trái
    .description = Chia màn hình terminal sang bên trái.

command-new-split-right = Chia sang phải
    .description = Chia màn hình terminal sang bên phải.

command-new-split-up = Chia lên trên
    .description = Chia màn hình terminal lên phía trên.

command-new-split-down = Chia xuống dưới
    .description = Chia màn hình terminal xuống phía dưới.

command-goto-split-previous = Chuyển đến phần chia trước
    .description = Chuyển sang phần chia màn hình trước đó (nếu có).

command-goto-split-next = Chuyển đến phần chia tiếp theo
    .description = Chuyển sang phần chia màn hình tiếp theo (nếu có).

command-goto-split-left = Chuyển đến phần chia bên trái
    .description = Chuyển sang phần chia màn hình ở bên trái (nếu có).

command-goto-split-right = Chuyển đến phần chia bên phải
    .description = Chuyển sang phần chia màn hình ở bên phải (nếu có).

command-goto-split-up = Chuyển đến phần chia phía trên
    .description = Chuyển sang phần chia màn hình phía trên (nếu có).

command-goto-split-down = Chuyển đến phần chia phía dưới
    .description = Chuyển sang phần chia màn hình phía dưới (nếu có).

command-goto-window-previous = Chuyển đến cửa sổ trước
    .description = Chuyển sang cửa sổ trước đó (nếu có).

command-goto-window-next = Chuyển đến cửa sổ tiếp theo
    .description = Chuyển sang cửa sổ tiếp theo (nếu có).

command-toggle-split-zoom = Bật/Tắt phóng to phần chia
    .description = Phóng to hoặc thu nhỏ phần chia màn hình hiện tại.

command-toggle-readonly = Bật/Tắt chế độ chỉ đọc
    .description = Bật hoặc tắt chế độ chỉ đọc cho terminal hiện tại.

command-equalize-splits = Cân bằng kích thước các phần chia
    .description = Đưa kích thước của tất cả các phần chia về bằng nhau.

command-reset-window-size = Đặt lại kích thước cửa sổ
    .description = Đặt lại kích thước cửa sổ về mặc định.

command-inspector-toggle = Bật/Tắt bộ kiểm tra
    .description = Bật hoặc tắt giao diện bộ kiểm tra.

command-show-gtk-inspector = Hiển thị bộ kiểm tra GTK Inspector
    .description = Mở bộ kiểm tra giao diện GTK Inspector.

command-show-on-screen-keyboard = Hiển thị bàn phím ảo
    .description = Hiển thị bàn phím ảo trên màn hình nếu hỗ trợ.

command-open-config-os-open = Mở tệp cấu hình bằng trình chỉnh sửa của hệ điều hành
    .description = Mở tệp cấu hình bằng trình chỉnh sửa mặc định của hệ điều hành.

command-open-config-new-window = Mở tệp cấu hình trong cửa sổ Terminal mới
    .description = Mở tệp cấu hình trong cửa sổ mới bằng $EDITOR hoặc $VISUAL.

command-reload-config = Tải lại cấu hình
    .description = Tải lại tệp cấu hình.

command-close-surface = Đóng Terminal
    .description = Đóng terminal hiện tại.

command-close-tab-this = Đóng Tab
    .description = Đóng tab hiện tại.

command-close-tab-other = Đóng các Tab khác
    .description = Đóng tất cả các tab trong cửa sổ này ngoại trừ tab hiện tại.

command-close-tab-right = Đóng các Tab bên phải
    .description = Đóng tất cả các tab ở phía bên phải tab hiện tại.

command-close-window = Đóng cửa sổ
    .description = Đóng cửa sổ hiện tại.

command-close-all-windows = Đóng tất cả cửa sổ
    .description = Đóng tất cả các cửa sổ đang mở.

command-toggle-maximize = Bật/Tắt phóng to cửa sổ
    .description = Bật hoặc tắt chế độ phóng to của cửa sổ hiện tại.

command-toggle-fullscreen = Bật/Tắt toàn màn hình
    .description = Bật hoặc tắt chế độ toàn màn hình của cửa sổ hiện tại.

command-toggle-window-decorations = Bật/Tắt trang trí cửa sổ
    .description = Ẩn hoặc hiện viền và thanh tiêu đề của cửa sổ.

command-toggle-window-float-on-top = Bật/Tắt ghim trên cùng
    .description = Bật hoặc tắt chế độ luôn hiển thị trên cùng của cửa sổ.

command-toggle-secure-input = Bật/Tắt nhập liệu an toàn
    .description = Bật hoặc tắt chế độ nhập liệu an toàn.

command-toggle-mouse-reporting = Bật/Tắt báo cáo chuột
    .description = Bật hoặc tắt việc gửi sự kiện thao tác chuột tới các ứng dụng chạy trong terminal.

command-toggle-background-opacity = Bật/Tắt độ mờ nền
    .description = Bật hoặc tắt độ mờ (độ trong suốt) của nền cửa sổ ban đầu.

command-check-for-updates = Kiểm tra bản cập nhật
    .description = Kiểm tra xem có bản cập nhật mới cho ứng dụng hay không.

command-undo = Hoàn tác
    .description = Hoàn tác hành động gần nhất.

command-redo = Làm lại
    .description = Làm lại hành động vừa hoàn tác.

command-quit = Thoát
    .description = Thoát ứng dụng.

command-text-ghost =
    .description = Mang một chút { -app-name } vào terminal của bạn.
