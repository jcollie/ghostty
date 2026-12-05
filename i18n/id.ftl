### Indonesian translations for com.mitchellh.ghostty package.
### Copyright (C) 2025 Mitchell Hashimoto, Ghostty contributors
### This file is distributed under the same license as the com.mitchellh.ghostty package.
### Satrio Bayu Aji <halosatrio@gmail.com>, 2026.
### Mikail Muzakki <mikailmmuzakki@gmail.com>, 2026.
### Jun <jun@clavinjune.dev>, 2026.

# The product name, so that a language which declines or transliterates it
# can do so once, here, rather than in every message that uses it.
-app-name = Ghostty

about-dialog =
    .developer-name = Pengembang { -app-name }

global-keybind-unavailable = Pemetaan tombol global tidak tersedia
    .revoked = Pemetaan tombol dicabut oleh sistem.
    .denied = Pemetaan tombol ditolak oleh sistem.

export-io-events-dialog = Ekspor Peristiwa IO Terminal
    .accept = Ekspor
    .cancel = Batal

config-editor-window-title = Mengubah berkas konfigurasi { $path }

clipboard-confirm-dialog = Izinkan Akses Papan Klip
    .deny = Tolak
    .allow = Izinkan
    .write-body = Aplikasi sedang mencoba menulis ke papan klip. Isi papan klip saat ini ditampilkan di bawah ini.
    .read-body = Aplikasi sedang mencoba membaca dari papan klip. Isi papan klip saat ini ditampilkan di bawah ini.
    .unsafe-paste-heading = Peringatan: Tempelan Berpotensi Tidak Aman
    .unsafe-paste-body = Menempelkan teks ini ke terminal mungkin berbahaya karena sepertinya beberapa perintah mungkin dijalankan.
    .remember = Ingat pilihan untuk bagian ini
    .remember-hint = Muat ulang konfigurasi untuk menampilkan pesan ini lagi

close-confirm-dialog =
    { $target ->
        [app] Keluar dari { -app-name }?
        [tab] Tutup Tab?
        [window] Tutup Jendela?
       *[surface] Tutup Bagian?
    }
    .body =
        { $target ->
            [app] Semua sesi terminal akan diakhiri.
            [tab] Semua sesi terminal di tab ini akan diakhiri.
            [window] Semua sesi terminal di jendela ini akan diakhiri.
           *[surface] Proses yang sedang berjalan dalam bagian ini akan diakhiri.
        }
    .cancel = Batal
    .close = Tutup

command-palette =
    .placeholder = Eksekusi perintah…
    .focus = Fokus: { $title }
    .untitled = Tanpa Judul

command-finished-notification =
    .finished = Perintah Selesai
    .succeeded = Perintah Berhasil
    .failed = Perintah Gagal

child-exited-banner =
    .succeeded = Perintah Berhasil
    .failed = Perintah Gagal
    .close = Tutup

config-errors-dialog = Kesalahan Konfigurasi
    .body = Ditemukan satu atau lebih kesalahan konfigurasi. Silakan tinjau kesalahan di bawah ini, dan muat ulang konfigurasi Anda atau abaikan kesalahan ini.
    .ignore = Abaikan
    .reload = Muat Ulang Konfigurasi

debug-warning = ⚠️ Anda sedang menjalankan versi debug dari { -app-name }! Performa akan menurun.

inspector-window = { -app-name }: Inspektur Terminal

search-overlay =
    .placeholder = Cari…
    .previous = Hasil Sebelumnya
    .next = Hasil Berikutnya
    .close = Tutup

surface-error-page = Oh, tidak.
    .description = Tidak dapat memperoleh konteks OpenGL untuk penampilan grafis.

surface-read-only = Baca-saja
    .tooltip = Terminal ini sedang dalam mode baca-saja. Anda hanya bisa melihat, memilih, dan menggulir konten, tetapi peristiwa input tidak akan dikirim ke aplikasi berjalan.

surface-context-menu =
    .copy = Salin
    .paste = Tempel
    .notify-on-next-command-finish = Beri Tahu saat Perintah Berikutnya Selesai
    .clear = Bersihkan
    .reset = Atur ulang
    .split = Bagi
    .change-title = Ubah Judul…
    .split-up = Bagi ke Atas
    .split-down = Bagi ke Bawah
    .split-left = Bagi ke Kiri
    .split-right = Bagi ke Kanan
    .close-split = Tutup Bagian
    .tab = Tab
    .change-tab-title = Ubah Judul Tab…
    .new-tab = Tab Baru
    .close-tab = Tutup Tab
    .window = Jendela
    .change-window-title = Ubah Judul Jendela…
    .new-window = Jendela Baru
    .close-window = Tutup Jendela
    .config = Konfigurasi
    .open-config = Buka Konfigurasi dalam Editor Sistem Operasi
    .open-config-new-window = Buka Konfigurasi dalam Jendela Baru
    .reload-config = Muat Ulang Konfigurasi

tab-color-dialog = Warna Tab
    .cancel = Batal
    .none = Tidak Ada
    .blue = Biru
    .teal = Hijau Kebiruan
    .green = Hijau
    .yellow = Kuning
    .orange = Oranye
    .red = Merah
    .pink = Merah Muda
    .purple = Ungu
    .slate = Abu-abu Kebiruan

title-dialog =
    { $target ->
        [tab] Ubah Judul Tab
        [window] Ubah Judul Jendela
       *[surface] Ubah Judul Terminal
    }
    .body = Biarkan kosong untuk mengembalikan judul bawaan.
    .cancel = Batal
    .ok = OK

window-header =
    .new-tab = Tab Baru
    .new-split = Bagian Baru
    .view-open-tabs = Lihat Tab Terbuka
    .main-menu = Menu Utama

window-toast =
    .config-reloaded = Konfigurasi telah dimuat ulang
    .copied = Disalin ke papan klip
    .cleared = Papan klip dibersihkan

window-split-menu =
    .split-up = Bagi ke Atas
    .split-down = Bagi ke Bawah
    .split-left = Bagi ke Kiri
    .split-right = Bagi ke Kanan

window-main-menu =
    .copy = Salin
    .paste = Tempel
    .change-window-title = Ubah Judul Jendela…
    .new-window = Jendela Baru
    .close-window = Tutup Jendela
    .change-tab-title = Ubah Judul Tab…
    .new-tab = Tab Baru
    .close-tab = Tutup Tab
    .split = Bagi
    .change-title = Ubah Judul…
    .split-up = Bagi ke Atas
    .split-down = Bagi ke Bawah
    .split-left = Bagi ke Kiri
    .split-right = Bagi ke Kanan
    .clear = Bersihkan
    .reset = Atur ulang
    .command-palette = Palet Perintah
    .terminal-inspector = Inspektur Terminal
    .config = Konfigurasi
    .open-config = Buka Konfigurasi dalam Editor Sistem Operasi
    .open-config-new-window = Buka Konfigurasi dalam Jendela Baru
    .reload-config = Muat Ulang Konfigurasi
    .about = Tentang { -app-name }
    .quit = Keluar

window-tab-menu =
    .change-tab-title = Ubah Judul Tab…
    .change-tab-color = Ubah Warna Tab…

command-reset = Atur Ulang Terminal
    .description = Atur ulang terminal ke kondisi bersih.

command-copy-to-clipboard-mixed = Salin ke Papan Klip
    .description = Salin teks yang dipilih ke papan klip dalam format teks biasa dan bergaya.

command-copy-to-clipboard-plain = Salin Pilihan sebagai Teks Biasa ke Papan Klip
    .description = Salin teks yang dipilih sebagai teks biasa ke papan klip.

command-copy-to-clipboard-vt = Salin Pilihan sebagai Urutan ANSI ke Papan Klip
    .description = Salin teks yang dipilih sebagai urutan escape ANSI ke papan klip.

command-copy-to-clipboard-html = Salin Pilihan sebagai HTML ke Papan Klip
    .description = Salin teks yang dipilih sebagai HTML ke papan klip.

command-copy-url-to-clipboard = Salin URL ke Papan Klip
    .description = Salin URL di bawah kursor ke papan klip.

command-copy-title-to-clipboard = Salin Judul Terminal ke Papan Klip
    .description = Salin judul terminal ke papan klip. Jika judul terminal belum diatur tindakan ini tidak berdampak apa pun.

command-paste-from-clipboard = Tempel dari Papan Klip
    .description = Tempel isi dari papan klip utama.

command-paste-from-selection = Tempel dari Pilihan
    .description = Tempel isi dari papan klip pilihan.

command-start-search = Mulai Pencarian
    .description = Mulai pencarian jika belum ada pencarian aktif.

command-search-selection = Cari Pilihan
    .description = Mulai pencarian untuk pilihan teks saat ini.

command-end-search = Akhiri Pencarian
    .description = Akhiri pencarian saat ini jika ada dan sembunyikan elemen GUI apa pun.

command-navigate-search-next = Hasil Pencarian Berikutnya
    .description = Menuju ke hasil pencarian berikutnya, jika ada.

command-navigate-search-previous = Hasil Pencarian Sebelumnya
    .description = Menuju ke hasil pencarian sebelumnya, jika ada.

command-increase-font-size = Perbesar Ukuran Font
    .description = Perbesar ukuran font sebesar 1 poin.

command-decrease-font-size = Perkecil Ukuran Font
    .description = Perkecil ukuran font sebesar 1 poin.

command-reset-font-size = Atur Ulang Ukuran Font
    .description = Atur ulang ukuran font ke ukuran bawaan.

command-clear-screen = Bersihkan Layar
    .description = Bersihkan layar dan riwayat keluaran.

command-select-all = Pilih Semua
    .description = Pilih semua teks di layar.

command-scroll-to-top = Gulir ke Puncak
    .description = Gulir ke puncak layar.

command-scroll-to-bottom = Gulir ke Dasar
    .description = Gulir ke dasar layar.

command-scroll-to-selection = Gulir ke Pilihan
    .description = Gulir ke teks yang dipilih.

command-scroll-page-up = Gulir Halaman ke Atas
    .description = Gulir layar ke atas sejauh satu halaman.

command-scroll-page-down = Gulir Halaman ke Bawah
    .description = Gulir layar ke bawah sejauh satu halaman.

command-write-screen-file-copy = Salin Layar ke Berkas Sementara dan Salin Jalur
    .description = Salin isi layar ke berkas sementara dan salin jalurnya ke papan klip.

command-write-screen-file-paste = Salin Layar ke Berkas Sementara dan Tempel Jalur
    .description = Salin isi layar ke berkas sementara dan tempel jalur ke berkas tersebut.

command-write-screen-file-open = Salin Layar ke Berkas Sementara dan Buka
    .description = Salin isi layar ke berkas sementara dan buka berkasnya.

command-write-screen-file-copy-html = Salin Layar sebagai HTML ke Berkas Sementara dan Salin Jalur
    .description = Salin isi layar sebagai HTML ke berkas sementara dan salin jalurnya ke papan klip.

command-write-screen-file-paste-html = Salin Layar sebagai HTML ke Berkas Sementara dan Tempel Jalur
    .description = Salin isi layar sebagai HTML ke berkas sementara dan tempel jalur ke berkas tersebut.

command-write-screen-file-open-html = Salin Layar sebagai HTML ke Berkas Sementara dan Buka
    .description = Salin isi layar sebagai HTML ke berkas sementara dan buka berkasnya.

command-write-screen-file-copy-vt = Salin Layar sebagai Urutan ANSI ke Berkas Sementara dan Salin Jalur
    .description = Salin isi layar sebagai urutan escape ANSI ke berkas sementara dan salin jalurnya ke papan klip.

command-write-screen-file-paste-vt = Salin Layar sebagai Urutan ANSI ke Berkas Sementara dan Tempel Jalur
    .description = Salin isi layar sebagai urutan escape ANSI ke berkas sementara dan tempel jalur ke berkas tersebut.

command-write-screen-file-open-vt = Salin Layar sebagai Urutan ANSI ke Berkas Sementara dan Buka
    .description = Salin isi layar sebagai urutan escape ANSI ke berkas sementara dan buka berkasnya.

command-write-selection-file-copy = Salin Pilihan ke Berkas Sementara dan Salin Jalur
    .description = Salin isi pilihan ke berkas sementara dan salin jalurnya ke papan klip.

command-write-selection-file-paste = Salin Pilihan ke Berkas Sementara dan Tempel Jalur
    .description = Salin isi pilihan ke berkas sementara dan tempel jalur ke berkas tersebut.

command-write-selection-file-open = Salin Pilihan ke Berkas Sementara dan Buka
    .description = Salin isi pilihan ke berkas sementara dan buka berkasnya.

command-write-selection-file-copy-html = Salin Pilihan sebagai HTML ke Berkas Sementara dan Salin Jalur
    .description = Salin isi pilihan sebagai HTML ke berkas sementara dan salin jalurnya ke papan klip.

command-write-selection-file-paste-html = Salin Pilihan sebagai HTML ke Berkas Sementara dan Tempel Jalur
    .description = Salin isi pilihan sebagai HTML ke berkas sementara dan tempel jalur ke berkas tersebut.

command-write-selection-file-open-html = Salin Pilihan sebagai HTML ke Berkas Sementara dan Buka
    .description = Salin isi pilihan sebagai HTML ke berkas sementara dan buka berkasnya.

command-write-selection-file-copy-vt = Salin Pilihan sebagai Urutan ANSI ke Berkas Sementara dan Salin Jalur
    .description = Salin isi pilihan sebagai urutan escape ANSI ke berkas sementara dan salin jalurnya ke papan klip.

command-write-selection-file-paste-vt = Salin Pilihan sebagai Urutan ANSI ke Berkas Sementara dan Tempel Jalur
    .description = Salin isi pilihan sebagai urutan escape ANSI ke berkas sementara dan tempel jalur ke berkas tersebut.

command-write-selection-file-open-vt = Salin Pilihan sebagai Urutan ANSI ke Berkas Sementara dan Buka
    .description = Salin isi pilihan sebagai urutan escape ANSI ke berkas sementara dan buka berkasnya.

command-new-window = Jendela Baru
    .description = Buka jendela baru.

command-new-tab = Tab Baru
    .description = Buka tab baru.

command-move-tab-left = Pindahkan Tab ke Kiri
    .description = Pindahkan tab saat ini ke kiri.

command-move-tab-right = Pindahkan Tab ke Kanan
    .description = Pindahkan tab saat ini ke kanan.

command-move-tab-to-new-window = Pindahkan Tab ke Jendela Baru
    .description = Pindahkan tab saat ini ke jendela baru.

command-toggle-tab-overview = Alihkan Rangkuman Tab
    .description = Alihkan rangkuman tab.

command-prompt-surface-title = Ubah Judul Terminal…
    .description = Minta judul baru untuk terminal saat ini.

command-prompt-tab-title = Ubah Judul Tab…
    .description = Minta judul baru untuk tab saat ini.

command-prompt-window-title = Ubah Judul Jendela…

command-new-split-left = Bagi ke Kiri
    .description = Bagi terminal ke kiri.

command-new-split-right = Bagi ke Kanan
    .description = Bagi terminal ke kanan.

command-new-split-up = Bagi ke Atas
    .description = Bagi terminal ke atas.

command-new-split-down = Bagi ke Bawah
    .description = Bagi terminal ke bawah.

command-goto-split-previous = Fokus ke Bagian: Sebelumnya
    .description = Fokuskan ke bagian sebelumnya, jika ada.

command-goto-split-next = Fokus ke Bagian: Berikutnya
    .description = Fokuskan ke bagian berikutnya, jika ada.

command-goto-split-left = Fokus ke Bagian: Kiri
    .description = Fokuskan ke bagian kiri, jika ada.

command-goto-split-right = Fokus ke Bagian: Kanan
    .description = Fokuskan ke bagian kanan, jika ada.

command-goto-split-up = Fokus ke Bagian: Atas
    .description = Fokuskan ke bagian atas, jika ada.

command-goto-split-down = Fokus ke Bagian: Bawah
    .description = Fokuskan ke bagian bawah, jika ada.

command-goto-window-previous = Fokus Jendela: Sebelumnya
    .description = Fokuskan ke jendela sebelumnya, jika ada.

command-goto-window-next = Fokus Jendela: Berikutnya
    .description = Fokuskan ke jendela berikutnya, jika ada.

command-toggle-split-zoom = Alihkan Pembesaran Bagian
    .description = Alihkan kondisi pembesaran bagian saat ini.

command-toggle-readonly = Alihkan Mode Baca-Saja
    .description = Alihkan mode baca-saja untuk permukaan saat ini.

command-equalize-splits = Samakan Ukuran Bagian
    .description = Samakan ukuran semua bagian.

command-reset-window-size = Atur Ulang Ukuran Jendela
    .description = Atur ulang ukuran jendela ke ukuran bawaan.

command-inspector-toggle = Alihkan Tampilan Inspektur
    .description = Alihkan tampilan inspektur.

command-show-gtk-inspector = Tampilkan Inspektur GTK
    .description = Tampilkan inspektur GTK.

command-show-on-screen-keyboard = Tampilkan Keyboard Layar
    .description = Tampilkan keyboard layar jika tersedia.

command-open-config-os-open = Buka Konfigurasi menggunakan Editor Sistem Operasi
    .description = Buka berkas konfigurasi dengan editor bawaan Sistem Operasi.

command-open-config-new-window = Buka Konfigurasi dalam Jendela Terminal Baru
    .description = Buka berkas konfigurasi dalam jendela baru menggunakan $EDITOR atau $VISUAL.

command-reload-config = Muat Ulang Konfigurasi
    .description = Muat ulang berkas konfigurasi.

command-set-window-theme-config = Beralih ke tampilan yang dikonfigurasi
    .description = Gunakan tampilan aplikasi dari konfigurasi.

command-set-window-theme-system = Beralih ke tampilan sistem
    .description = Gunakan tampilan aplikasi sistem untuk sesi ini.

command-set-window-theme-light = Beralih ke tampilan terang
    .description = Gunakan tampilan aplikasi terang untuk sesi ini.

command-set-window-theme-dark = Beralih ke tampilan gelap
    .description = Gunakan tampilan aplikasi gelap untuk sesi ini.

command-close-surface = Tutup Terminal
    .description = Tutup terminal saat ini.

command-close-tab-this = Tutup Tab
    .description = Tutup tab saat ini.

command-close-tab-other = Tutup Tab Lainnya
    .description = Tutup semua tab pada jendela ini kecuali tab saat ini.

command-close-tab-right = Tutup Semua Tab di Sebelah Kanan
    .description = Tutup semua tab di sebelah kanan dari tab saat ini.

command-close-window = Tutup Jendela
    .description = Tutup jendela saat ini.

command-close-all-windows = Tutup Semua Jendela
    .description = Tutup semua jendela.

command-toggle-maximize = Alihkan Mode Maksimal
    .description = Alihkan kondisi maksimal jendela saat ini.

command-toggle-fullscreen = Alihkan Mode Layar Penuh
    .description = Alihkan kondisi layar penuh jendela saat ini.

command-toggle-window-decorations = Alihkan Dekorasi Jendela
    .description = Alihkan dekorasi jendela.

command-toggle-window-float-on-top = Alihkan Mode Mengambang di Atas
    .description = Alihkan kondisi mengambang di atas jendela saat ini.

command-toggle-secure-input = Alihkan Input Aman
    .description = Alihkan mode input aman.

command-toggle-mouse-reporting = Alihkan Pelaporan Mouse
    .description = Alihkan apakah peristiwa mouse dilaporkan ke aplikasi terminal.

command-toggle-background-opacity = Alihkan Opasitas Latar Belakang
    .description = Alihkan opasitas latar belakang jendela yang awalnya transparan.

command-check-for-updates = Periksa Pembaruan
    .description = Periksa pembaruan aplikasi.

command-undo = Urungkan
    .description = Urungkan tindakan terakhir.

command-redo = Ulangi
    .description = Ulangi tindakan yang terakhir diurungkan.

command-quit = Keluar
    .description = Keluar dari aplikasi.

command-text-ghost =
    .description = Taruh { -app-name } kecil di terminal Anda.
