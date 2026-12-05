### Turkish translations for com.mitchellh.ghostty package.
### Copyright (C) 2025 Mitchell Hashimoto, Ghostty contributors
### This file is distributed under the same license as the com.mitchellh.ghostty package.
### Emir SARI <emir_sari@icloud.com>, 2025.

# The product name, so that a language which declines or transliterates it
# can do so once, here, rather than in every message that uses it.
-app-name = Ghostty

about-dialog =
    .developer-name = { -app-name } Geliştiricileri

global-keybind-unavailable = Global tuş atama kullanılamıyor
    .revoked = Tuş atama, sistem tarafından yürürlükten kaldırıldı.
    .denied = Tuş atama, sistem tarafından reddedildi.

export-io-events-dialog = Uçbirim G–Ç Olaylarını Dışa Aktar
    .accept = Dışa Aktar
    .cancel = İptal

config-editor-window-title = Yapılandırma dosyası düzenleniyor { $path }

clipboard-confirm-dialog = Pano Erişimine İzin Ver
    .deny = Reddet
    .allow = İzin Ver
    .write-body = Bir uygulama panoya yazmaya çalışıyor. Geçerli pano içeriği aşağıda gösterilmektedir.
    .read-body = Bir uygulama panodan okumaya çalışıyor. Geçerli pano içeriği aşağıda gösterilmektedir.
    .unsafe-paste-heading = Uyarı: Tehlikeli Olabilecek Yapıştırma
    .unsafe-paste-body = Bu metni uçbirime yapıştırmak tehlikeli olabilir; çünkü bir komut yürütülebilecekmiş gibi duruyor.
    .remember = Bu bölme için tercihi anımsa
    .remember-hint = Bu istemi tekrar göstermek için yapılandırmayı yeniden yükle

close-confirm-dialog =
    { $target ->
        [app] { -app-name }’den Çık?
        [tab] Sekmeyi Kapat?
        [window] Pencereyi Kapat?
       *[surface] Bölmeyi Kapat?
    }
    .body =
        { $target ->
            [app] Tüm uçbirim oturumları sonlandırılacaktır.
            [tab] Bu sekmedeki tüm uçbirim oturumları sonlandırılacaktır.
            [window] Bu penceredeki tüm uçbirim oturumları sonlandırılacaktır.
           *[surface] Bu bölmedeki şu anda çalışan süreç sonlandırılacaktır.
        }
    .cancel = İptal
    .close = Kapat

command-palette =
    .placeholder = Bir komut çalıştır…

command-finished-notification =
    .finished = Komut Bitti
    .succeeded = Komut Başarılı
    .failed = Komut Başarısız

child-exited-banner =
    .succeeded = Komut Başarılı
    .failed = Komut Başarısız
    .close = Kapat

config-errors-dialog = Yapılandırma Hataları
    .body = Bir veya daha fazla yapılandırma hatası bulundu. Lütfen aşağıdaki hataları gözden geçirin ve ardından ya yapılandırmanızı yeniden yükleyin ya da bu hataları yok sayın.
    .ignore = Yok Say
    .reload = Yapılandırmayı Yeniden Yükle

debug-warning = ⚠️ { -app-name }’nin hata ayıklama amaçlı yapılmış bir sürümünü kullanıyorsunuz! Başarım normale göre daha düşük olacaktır.

inspector-window = { -app-name }: Uçbirim Denetçisi

search-overlay =
    .placeholder = Bul…
    .previous = Önceki Eşleşme
    .next = Sonraki Eşleşme
    .close = Kapat

surface-error-page = Hayır, olamaz.
    .description = Görüntü oluşturma işlemi için OpenGL bağlamı elde edilemiyor.

surface-read-only = Salt Okunur
    .tooltip = Bu uçbirim salt okunur kipte. İçeriği görüntüleyebilir, seçebilir ve kaydırabilirsiniz; ancak çalışan uygulamaya hiçbir giriş olayı gönderilmeyecektir.

surface-context-menu =
    .copy = Kopyala
    .paste = Yapıştır
    .notify-on-next-command-finish = Sonraki Komut Bittiğinde Bildir
    .clear = Temizle
    .reset = Sıfırla
    .split = Böl
    .change-title = Başlığı Değiştir…
    .split-up = Yukarı Doğru Böl
    .split-down = Aşağı Doğru Böl
    .split-left = Sola Doğru Böl
    .split-right = Sağa Doğru Böl
    .close-split = Bölmeyi Kapat
    .tab = Sekme
    .change-tab-title = Sekme Başlığını Değiştir…
    .new-tab = Yeni Sekme
    .close-tab = Sekmeyi Kapat
    .window = Pencere
    .change-window-title = Pencere Başlığını Değiştir…
    .new-window = Yeni Pencere
    .close-window = Pencereyi Kapat
    .config = Yapılandırma
    .open-config = Yapılandırmayı İşletim Sistemi Düzenleyicisinde Aç
    .open-config-new-window = Yapılandırmayı Yeni Pencerede Aç
    .reload-config = Yapılandırmayı Yeniden Yükle

tab-color-dialog =
    .cancel = İptal

title-dialog =
    { $target ->
        [tab] Sekme Başlığını Değiştir
        [window] Pencere Başlığını Değiştir
       *[surface] Uçbirim Başlığını Değiştir
    }
    .body = Öntanımlı başlığı geri yüklemek için boş bırakın.
    .cancel = İptal
    .ok = Tamam

window-header =
    .new-tab = Yeni Sekme
    .new-split = Yeni Bölme
    .view-open-tabs = Açık Sekmeleri Görüntüle
    .main-menu = Ana Menü

window-toast =
    .config-reloaded = Yapılandırma yeniden yüklendi
    .copied = Panoya kopyalandı
    .cleared = Pano temizlendi

window-split-menu =
    .split-up = Yukarı Doğru Böl
    .split-down = Aşağı Doğru Böl
    .split-left = Sola Doğru Böl
    .split-right = Sağa Doğru Böl

window-main-menu =
    .copy = Kopyala
    .paste = Yapıştır
    .change-window-title = Pencere Başlığını Değiştir…
    .new-window = Yeni Pencere
    .close-window = Pencereyi Kapat
    .change-tab-title = Sekme Başlığını Değiştir…
    .new-tab = Yeni Sekme
    .close-tab = Sekmeyi Kapat
    .split = Böl
    .change-title = Başlığı Değiştir…
    .split-up = Yukarı Doğru Böl
    .split-down = Aşağı Doğru Böl
    .split-left = Sola Doğru Böl
    .split-right = Sağa Doğru Böl
    .clear = Temizle
    .reset = Sıfırla
    .command-palette = Komut Paleti
    .terminal-inspector = Uçbirim Denetçisi
    .config = Yapılandırma
    .open-config = Yapılandırmayı İşletim Sistemi Düzenleyicisinde Aç
    .open-config-new-window = Yapılandırmayı Yeni Pencerede Aç
    .reload-config = Yapılandırmayı Yeniden Yükle
    .about = { -app-name } Hakkında
    .quit = Çık

window-tab-menu =
    .change-tab-title = Sekme Başlığını Değiştir…

command-reset = Uçbirimi Sıfırla
    .description = Uçbirimi, temiz bir duruma sıfırlayın.

command-copy-to-clipboard-mixed = Panoya Kopyala
    .description = Seçili metni panoya hem düz hem de biçimlendirilmiş metin olarak kopyalayın.

command-copy-to-clipboard-plain = Seçimi Panoya Düz Metin Olarak Kopyala
    .description = Seçili metni panoya düz metin olarak kopyalayın.

command-copy-to-clipboard-vt = Seçimi Panoya ANSI Dizisi Olarak Kopyala
    .description = Seçili metni panoya ANSI kaçış dizileri olarak kopyalayın.

command-copy-to-clipboard-html = Seçimi Panoya HTML Olarak Kopyala
    .description = Seçili metni panoya HTML olarak kopyalayın.

command-copy-url-to-clipboard = URL’yi Panoya Kopyala
    .description = İmleç altındaki URL’yi panoya kopyalayın.

command-copy-title-to-clipboard = Uçbirim Başlığını Panoya Kopyala
    .description = Uçbirim başlığını panoya kopyalayın. Uçbirimde başlık yoksa bunun bir etkisi olmaz.

command-paste-from-clipboard = Panodan Yapıştır
    .description = Ana panonun içeriğini yapıştırın.

command-paste-from-selection = Seçimden Yapıştır
    .description = Seçim panosunun içeriğini yapıştırın.

command-start-search = Aramayı Başlat
    .description = Hâlihazırda etkin bir tane yoksa bir arama başlatın.

command-search-selection = Seçimde Ara
    .description = Geçerli metin seçiminde bir arama başlatın.

command-end-search = Aramayı Sonlandır
    .description = Varsa aramayı sonlandırın ve açık grafik arayüz ögelerini gizleyin.

command-navigate-search-next = Sonraki Arama Sonucu
    .description = Varsa sonraki arama sonucuna gidin.

command-navigate-search-previous = Önceki Arama Sonucu
    .description = Varsa önceki arama sonucuna gidin.

command-increase-font-size = Yazı Tipi Puntosunu Artır
    .description = Yazı tipi puntosunu 1 artırın.

command-decrease-font-size = Yazı Tipi Puntosunu Azalt
    .description = Yazı tipi puntosunu 1 azaltın.

command-reset-font-size = Yazı Tipi Puntosunu Sıfırla
    .description = Yazı tipi puntosunu öntanımlı değere sıfırlayın.

command-clear-screen = Ekranı Temizle
    .description = Ekranı ve geçmişi temizleyin.

command-select-all = Tümünü Seç
    .description = Ekrandaki tüm metni seçin.

command-scroll-to-top = En Üste Kaydır
    .description = Ekranın en başına kaydırın.

command-scroll-to-bottom = En Alta Kaydır
    .description = Ekranın en sonuna kaydırın.

command-scroll-to-selection = Seçime Kaydır
    .description = Seçili metne kaydırın.

command-scroll-page-up = Bir Sayfa Yukarı Kaydır
    .description = Ekranı bir sayfa yukarı kaydırın.

command-scroll-page-down = Bir Sayfa Aşağı Kaydır
    .description = Ekranı bir sayfa aşağı kaydırın.

command-write-screen-file-copy = Ekranı Geçici Dosyaya Yerleştir ve Yolu Kopyala
    .description = Ekran içeriğini bir geçici dosyaya koyar ve dosyanın yolunu panoya kopyalar.

command-write-screen-file-paste = Ekranı Geçici Dosyaya Yerleştir ve Yolu Yapıştır
    .description = Ekran içeriğini bir geçici dosyaya koyar ve dosyaya olan yolu yapıştırır.

command-write-screen-file-open = Ekranı Geçici Dosyaya Yerleştir ve Dosyayı Aç
    .description = Ekran içeriğini bir geçici dosyaya koyar ve dosyayı açar.

command-write-screen-file-copy-html = Ekranı HTML Olarak Geçici Dosyaya Yerleştir ve Yolu Kopyala
    .description = Ekran içeriğini HTML olarak bir geçici dosyaya koyar ve dosyanın yolunu panoya kopyalar.

command-write-screen-file-paste-html = Ekranı HTML Olarak Geçici Dosyaya Yerleştir ve Yolu Yapıştır
    .description = Ekran içeriğini HTML olarak bir geçici dosyaya koyar ve dosyaya olan yolu yapıştırır.

command-write-screen-file-open-html = Ekranı HTML Olarak Geçici Dosyaya Yerleştir ve Dosyayı Aç
    .description = Ekran içeriğini HTML olarak bir geçici dosyaya koyar ve dosyayı açar.

command-write-screen-file-copy-vt = Ekranı ANSI Dizisi Olarak Geçici Dosyaya Yerleştir ve Yolu Kopyala
    .description = Ekran içeriğini ANSI kaçış dizileri olarak bir geçici dosyaya koyar ve dosyanın yolunu panoya kopyalar.

command-write-screen-file-paste-vt = Ekranı ANSI Dizisi Olarak Geçici Dosyaya Yerleştir ve Yolu Yapıştır
    .description = Ekran içeriğini ANSI kaçış dizileri olarak bir geçici dosyaya koyar ve dosyaya olan yolu yapıştırır.

command-write-screen-file-open-vt = Ekranı ANSI Dizisi Olarak Geçici Dosyaya Yerleştir ve Dosyayı Aç
    .description = Ekran içeriğini ANSI kaçış dizileri olarak bir geçici dosyaya koyar ve dosyayı açar.

command-write-selection-file-copy = Seçimi Geçici Dosyaya Yerleştir ve Yolu Kopyala
    .description = Seçim içeriğini bir geçici dosyaya koyar ve dosyanın yolunu panoya kopyalar.

command-write-selection-file-paste = Seçimi Geçici Dosyaya Yerleştir ve Yolu Yapıştır
    .description = Seçim içeriğini bir geçici dosyaya koyar ve dosyaya olan yolu yapıştırır.

command-write-selection-file-open = Seçimi Geçici Dosyaya Yerleştir ve Dosyayı Aç
    .description = Seçim içeriğini bir geçici dosyaya koyar ve dosyayı açar.

command-write-selection-file-copy-html = Seçimi HTML Olarak Geçici Dosyaya Yerleştir ve Yolu Kopyala
    .description = Seçim içeriğini HTML olarak bir geçici dosyaya koyar ve dosyanın yolunu panoya kopyalar.

command-write-selection-file-paste-html = Seçimi HTML Olarak Geçici Dosyaya Yerleştir ve Yolu Yapıştır
    .description = Seçim içeriğini HTML olarak bir geçici dosyaya koyar ve dosyaya olan yolu yapıştırır.

command-write-selection-file-open-html = Ekranı HTML Olarak Geçici Dosyaya Yerleştir ve Dosyayı Aç
    .description = Seçim içeriğini HTML olarak bir geçici dosyaya koyar ve dosyayı açar.

command-write-selection-file-copy-vt = Seçimi ANSI Dizisi Olarak Geçici Dosyaya Yerleştir ve Yolu Kopyala
    .description = Seçim içeriğini ANSI kaçış dizileri olarak bir geçici dosyaya koyar ve dosyanın yolunu panoya kopyalar.

command-write-selection-file-paste-vt = Seçimi ANSI Dizisi Olarak Geçici Dosyaya Yerleştir ve Yolu Yapıştır
    .description = Seçim içeriğini ANSI kaçış dizileri olarak bir geçici dosyaya koyar ve dosyaya olan yolu yapıştırır.

command-write-selection-file-open-vt = Seçimi ANSI Dizisi Olarak Geçici Dosyaya Yerleştir ve Dosyayı Aç
    .description = Seçim içeriğini ANSI kaçış dizileri olarak bir geçici dosyaya koyar ve dosyayı açar.

command-new-window = Yeni Pencere
    .description = Yeni bir pencere açın.

command-new-tab = Yeni Sekme
    .description = Yeni bir sekme açın.

command-move-tab-left = Sekmeyi Sola Taşı
    .description = Geçerli sekmeyi sola doğru taşıyın.

command-move-tab-right = Sekmeyi Sağa Taşı
    .description = Geçerli sekmeyi sağa doğru taşıyın.

command-move-tab-to-new-window = Sekmeyi Yeni Pencereye Taşı
    .description = Geçerli sekmeyi yeni bir pencereye taşıyın.

command-toggle-tab-overview = Sekme Genel Görünümünü Aç/Kapat
    .description = Sekme genel görünümünü açın/kapatın.

command-prompt-surface-title = Uçbirim Başlığını Değiştir…
    .description = Geçerli uçbirim için yeni bir başlık koyun.

command-prompt-tab-title = Sekme Başlığını Değiştir…
    .description = Geçerli sekme içir yeni bir başlık koyun.

command-prompt-window-title = Pencere Başlığını Değiştir…

command-new-split-left = Sola Doğru Böl
    .description = Uçbirimi sola doğru bölün.

command-new-split-right = Sağa Doğru Böl
    .description = Uçbirimi sağa doğru bölün.

command-new-split-up = Yukarı Doğru Böl
    .description = Uçbirimi yukarı doğru bölün.

command-new-split-down = Aşağı Doğru Böl
    .description = Uçbirimi aşağı doğru bölün.

command-goto-split-previous = Bölmeye Odaklan: Önceki
    .description = Varsa önceki bölmeye odaklanın.

command-goto-split-next = Bölmeye Odaklan: Sonraki
    .description = Varsa sonraki bölmeye odaklanın.

command-goto-split-left = Bölmeye Odaklan: Sol
    .description = Varsa soldaki bölmeye odaklanın.

command-goto-split-right = Bölmeye Odaklan: Sağ
    .description = Varsa sağdaki bölmeye odaklanın.

command-goto-split-up = Bölmeye Odaklan: Yukarı
    .description = Varsa yukarıdaki bölmeye odaklanın.

command-goto-split-down = Bölmeye Odaklan: Aşağı
    .description = Varsa aşağıdaki bölmeye odaklanın.

command-goto-window-previous = Pencereye Odaklan: Önceki
    .description = Varsa önceki pencereye odaklanın.

command-goto-window-next = Pencereye Odaklan: Sonraki
    .description = Varsa sonraki pencereye odaklanın.

command-toggle-split-zoom = Bölme Yakınlaştırmasını Aç/Kapat
    .description = Geçerli bölmenin yakınlaştırma durumunu açın/kapatın.

command-toggle-readonly = Salt Okunur Kipi Aç/Kapat
    .description = Geçerli yüzey için salt okunur kipi açın/kapatın.

command-equalize-splits = Bölmeleri Eşitle
    .description = Tüm bölmelerin boyutlarını eşitleyin.

command-reset-window-size = Pencere Boyutunu Sıfırla
    .description = Pencere boyutunu öntanımlı değere sıfırlayın.

command-inspector-toggle = Denetçiyi Aç/Kapat
    .description = Denetçiyi açın/kapatın.

command-show-gtk-inspector = GTK Denetçisini Göster
    .description = GTK denetçisini gösterin.

command-show-on-screen-keyboard = Ekran Üzeri Klavyeyi Göster
    .description = Varsa ekran üzeri klavyeyi gösterin.

command-open-config-os-open = Yapılandırmayı İşletim Sistemi Düzenleyicisini Kullanarak Aç
    .description = Yapılandırma dosyasını işletim sisteminin öntanımlı düzenleyicisini kullanarak açın.

command-open-config-new-window = Yapılandırmayı Yeni Uçbirim Penceresinde Aç
    .description = Yapılandırmayı yeni bir pencerede $EDITOR veya $VISUAL kullanarak açın.

command-reload-config = Yapılandırmayı Yeniden Yükle
    .description = Yapılandırma dosyasını yeniden yükleyin.

command-close-surface = Uçbirimi Kapat
    .description = Geçerli uçbirimi kapatın.

command-close-tab-this = Sekmeyi Kapat
    .description = Geçerli sekmeyi kapatın.

command-close-tab-other = Diğer Sekmeleri Kapat
    .description = Geçerli sekme dışında, bu penceredeki tüm sekmeleri kapatın.

command-close-tab-right = Sağdaki Sekmeleri Kapat
    .description = Geçerli sekmenin sağındaki tüm sekmeleri kapatın.

command-close-window = Pencereyi Kapat
    .description = Geçerli pencereyi kapatın.

command-close-all-windows = Tüm Pencereleri Kapat
    .description = Tüm pencereleri kapatın.

command-toggle-maximize = Ekranı Kapla/Küçült
    .description = Geçerli pencereyi ekranı kaplayacak şekilde büyütün veya eski hâline geri alın.

command-toggle-fullscreen = Tam Ekranı Aç/Kapat
    .description = Geçerli pencereyi tam ekran yapın veya eski hâline geri alın.

command-toggle-window-decorations = Pencere Dekorasyonlarını Aç/Kapat
    .description = Pencere dekorasyonlarını açın/kapatın.

command-toggle-window-float-on-top = Pencereyi Yüzer Yap
    .description = Geçerli pencerenin en üstte kalma durumunu açın/kapatın.

command-toggle-secure-input = Güvenli Girişi Aç/Kapat
    .description = Güvenli giriş kipini açın/kapatın.

command-toggle-mouse-reporting = Fare Bildirmeyi Aç/Kapat
    .description = Fare olaylarını uçbirim uygulamalarına bildirmeyi açın/kapatın.

command-toggle-background-opacity = Arka Plan Matlığını Aç/Kapat
    .description = Saydam olarak açılmış bir pencerenin arka plan matlığını açın/kapatın.

command-check-for-updates = Güncellemeleri Denetle
    .description = Uygulamaya olan güncellemeleri denetleyin.

command-undo = Geri Al
    .description = Son eylemi geri alın.

command-redo = Yinele
    .description = Son geri alınmış eylemi yineleyin.

command-quit = Çık
    .description = Uygulamadan çıkın.

command-text-ghost =
    .description = Uçbiriminize minik bir { -app-name } koyun.
