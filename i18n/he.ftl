### Hebrew translations for com.mitchellh.ghostty.
### Copyright (C) 2026 "Mitchell Hashimoto, Ghostty contributors"
### This file is distributed under the same license as the com.mitchellh.ghostty package.
### Sl (Shahaf Levi), Sl's Repository Ltd <ghostty@slsrepo.com>, 2026.
### CraziestOwl <craziestowl@proton.me>, 2025.

# The product name, so that a language which declines or transliterates it
# can do so once, here, rather than in every message that uses it.
-app-name = Ghostty

about-dialog =
    .developer-name = המפתחים של { -app-name }

global-keybind-unavailable = קיצור המקשים הגלובלי אינו זמין
    .revoked = קיצור המקשים נשלל על ידי המערכת.
    .denied = קיצור המקשים נדחה על ידי המערכת.

export-io-events-dialog = ייצוא אירועי קלט/פלט של המסוף
    .accept = ייצוא
    .cancel = ביטול

config-editor-window-title = עריכת קובץ הגדרות { $path }

clipboard-confirm-dialog = אשר/י גישה ללוח ההעתקה
    .deny = דחייה
    .allow = אישור
    .write-body = יש אפליקציה שמנסה לכתוב לתוך לוח ההעתקה. התוכן הנוכחי של הלוח מופיע למטה.
    .read-body = יש אפליקציה שמנסה לקרוא מלוח ההעתקה. התוכן הנוכחי של הלוח מופיע למטה.
    .unsafe-paste-heading = אזהרה: ההדבקה עלולה להיות מסוכנת
    .unsafe-paste-body = הדבקת טקסט זה במסוף עלולה להיות מסוכנת, מכיוון שככל הנראה היא תוביל להרצה של פקודות מסוימות.
    .remember = זכור/י את הבחירה עבור פיצול זה
    .remember-hint = טען/י את ההגדרות מחדש כדי להציג את הבקשה הזו שוב

close-confirm-dialog =
    { $target ->
        [app] לצאת מ{ -app-name }?
        [tab] לסגור את הכרטיסייה?
        [window] לסגור את החלון?
       *[surface] לסגור את הפיצול?
    }
    .body =
        { $target ->
            [app] כל הפעלות המסוף יסתיימו.
            [tab] כל הפעלות המסוף בכרטיסייה זו יסתיימו.
            [window] כל הפעלות המסוף בחלון זה יסתיימו.
           *[surface] התהליך שרץ כרגע בפיצול זה יסתיים.
        }
    .cancel = ביטול
    .close = סגירה

command-palette =
    .placeholder = הרץ/י פקודה…

command-finished-notification =
    .finished = הפקודה הסתיימה
    .succeeded = הפקודה הצליחה
    .failed = הפקודה נכשלה

child-exited-banner =
    .succeeded = הפקודה הצליחה
    .failed = הפקודה נכשלה
    .close = סגירה

config-errors-dialog = שגיאות בהגדרות
    .body = נמצאו אחת או יותר שגיאות בהגדרות. אנא בדוק/י את השגיאות המופיעות מטה ולאחר מכן טען/י את ההגדרות מחדש או התעלם/י מהשגיאות.
    .ignore = התעלמות
    .reload = טעינה מחדש של ההגדרות

debug-warning = ⚠️ את/ה מריץ/ה גרסת ניפוי שגיאות של { -app-name }! הביצועים יהיו ירודים.

inspector-window = { -app-name }: בודק המסוף

search-overlay =
    .placeholder = חפש/י…
    .previous = ההתאמה הקודמת
    .next = ההתאמה הבאה
    .close = סגירה

surface-error-page = אוי, לא
    .description = לא ניתן לקבל הקשר OpenGL לצורך רינדור.

surface-read-only = לקריאה בלבד
    .tooltip = מסוף זה נמצא במצב קריאה בלבד. עדיין תוכל/י לצפות, לבחור ולגלול בתוכן, אך לא יישלחו אירועי קלט לאפליקציה הפעילה.

surface-context-menu =
    .copy = העתקה
    .paste = הדבקה
    .notify-on-next-command-finish = תזכורת בסיום הפקודה הבאה
    .clear = ניקוי
    .reset = איפוס
    .split = פיצול
    .change-title = שינוי כותרת…
    .split-up = פיצול למעלה
    .split-down = פיצול למטה
    .split-left = פיצול שמאלה
    .split-right = פיצול ימינה
    .close-split = סגירת הפיצול
    .tab = כרטיסייה
    .change-tab-title = שינוי כותרת הכרטיסייה…
    .new-tab = כרטיסייה חדשה
    .close-tab = סגירת כרטיסייה
    .window = חלון
    .change-window-title = שינוי כותרת החלון…
    .new-window = חלון חדש
    .close-window = סגירת החלון
    .config = הגדרות
    .open-config = פתיחת ההגדרות בעורך של מערכת ההפעלה
    .open-config-new-window = פתיחת ההגדרות בחלון חדש
    .reload-config = טעינה מחדש של ההגדרות

tab-color-dialog =
    .cancel = ביטול

title-dialog =
    { $target ->
        [tab] שינוי כותרת הכרטיסייה
        [window] שינוי כותרת החלון
       *[surface] שינוי כותרת המסוף
    }
    .body = השאר/י ריק כדי לשחזר את כותרת ברירת המחדל.
    .cancel = ביטול
    .ok = אישור

window-header =
    .new-tab = כרטיסייה חדשה
    .new-split = פיצול חדש
    .view-open-tabs = הצג/י כרטיסיות פתוחות
    .main-menu = תפריט ראשי

window-toast =
    .config-reloaded = ההגדרות נטענו מחדש
    .copied = הועתק ללוח ההעתקה
    .cleared = לוח ההעתקה רוקן

window-split-menu =
    .split-up = פיצול למעלה
    .split-down = פיצול למטה
    .split-left = פיצול שמאלה
    .split-right = פיצול ימינה

window-main-menu =
    .copy = העתקה
    .paste = הדבקה
    .change-window-title = שינוי כותרת החלון…
    .new-window = חלון חדש
    .close-window = סגירת החלון
    .change-tab-title = שינוי כותרת הכרטיסייה…
    .new-tab = כרטיסייה חדשה
    .close-tab = סגירת כרטיסייה
    .split = פיצול
    .change-title = שינוי כותרת…
    .split-up = פיצול למעלה
    .split-down = פיצול למטה
    .split-left = פיצול שמאלה
    .split-right = פיצול ימינה
    .clear = ניקוי
    .reset = איפוס
    .command-palette = לוח פקודות
    .terminal-inspector = בודק המסוף
    .config = הגדרות
    .open-config = פתיחת ההגדרות בעורך של מערכת ההפעלה
    .open-config-new-window = פתיחת ההגדרות בחלון חדש
    .reload-config = טעינה מחדש של ההגדרות
    .about = אודות { -app-name }
    .quit = יציאה

window-tab-menu =
    .change-tab-title = שינוי כותרת הכרטיסייה…

command-reset = איפוס המסוף
    .description = אפס/י את המסוף למצב נקי.

command-copy-to-clipboard-mixed = העתקה ללוח ההעתקה
    .description = העתק/י את הטקסט הנבחר ללוח ההעתקה בפורמטים של טקסט פשוט או מעוצב.

command-copy-to-clipboard-plain = העתקת הבחירה כטקסט פשוט ללוח ההעתקה
    .description = העתק/י את הטקסט הנבחר כטקסט פשוט ללוח ההעתקה.

command-copy-to-clipboard-vt = העתקת הבחירה כרצפי ANSI ללוח ההעתקה
    .description = העתק/י את הטקסט הנבחר כרצפי בריחה של ANSI ללוח ההעתקה.

command-copy-to-clipboard-html = העתקת הבחירה כHTML ללוח ההעתקה
    .description = העתק/י את הטקסט הנבחר כHTML ללוח ההעתקה.

command-copy-url-to-clipboard = העתקת כתובת אתר ללוח ההעתקה
    .description = העתק/י את כתובת האתר שתחת הסמן ללוח ההעתקה.

command-copy-title-to-clipboard = העתקת כותרת המסוף ללוח ההעתקה
    .description = העתק/י את כותרת המסוף ללוח ההעתקה. אם כותרת המסוף לא הוגדרה, לא תהיה לכך השפעה.

command-paste-from-clipboard = הדבקה מלוח ההעתקה
    .description = הדבק/י את התוכן של לוח ההעתקה הראשי.

command-paste-from-selection = הדבקה מהבחירה
    .description = הדבק/י את התוכן של לוח ההעתקה של הבחירה.

command-start-search = התחלת חיפוש
    .description = התחל/י חיפוש אם אינו פעיל כבר.

command-search-selection = חיפוש בטקסט הנבחר
    .description = התחל/י חיפוש עבור הטקסט הנבחר הנוכחי.

command-end-search = סיום חיפוש
    .description = סיים/י את החיפוש הנוכחי אם קיים והסתר/י את רכיבי ממשק המשתמש.

command-navigate-search-next = תוצאת החיפוש הבאה
    .description = נווט/י לתוצאת החיפוש הבאה, אם ישנה.

command-navigate-search-previous = תוצאת החיפוש הקודמת
    .description = נווט/י לתוצאת החיפוש הקודמת, אם ישנה.

command-increase-font-size = הגדלת גודל הגופן
    .description = הגדל/י את גודל הגופן בנקודה אחת.

command-decrease-font-size = הקטנת גודל הגופן
    .description = הקטן/י את גודל הגופן בנקודה אחת.

command-reset-font-size = איפוס גודל הגופן
    .description = אפס/י את גודל הגופן לברירת המחדל.

command-clear-screen = ניקוי מסך
    .description = נקה/י את המסך ואת היסטוריית הגלילה.

command-select-all = בחר/י הכל
    .description = בחר/י את כל הטקסט במסך.

command-scroll-to-top = גלילה למעלה
    .description = גלול/י לראש המסך.

command-scroll-to-bottom = גלילה למטה
    .description = גלול/י לתחתית המסך.

command-scroll-to-selection = גלילה עד לבחירה
    .description = גלול/י לטקסט הנבחר.

command-scroll-page-up = גלילה של דף אחד למעלה
    .description = גלול/י את המסך דף אחד למעלה.

command-scroll-page-down = גלילה של דף אחד למטה
    .description = גלול/י את המסך דף אחד למטה.

command-write-screen-file-copy = העתקת המסך לקובץ זמני והעתקת הנתיב לקובץ
    .description = העתק/י את תוכן המסך לקובץ זמני ולאחר מכן העתק/י את הנתיב לקובץ הזמני אל לוח ההעתקה.

command-write-screen-file-paste = העתקת המסך לקובץ זמני והדבקת הנתיב לקובץ
    .description = העתק/י את תוכן המסך לקובץ זמני ולאחר מכן הדבק/י את הנתיב לקובץ אל המסוף.

command-write-screen-file-open = העתקת המסך לקובץ זמני ופתיחתו
    .description = העתק/י את תוכן המסך לקובץ זמני ולאחר מכן פתח/י את הקובץ.

command-write-screen-file-copy-html = העתקת המסך כHTML לקובץ זמני והעתקת הנתיב לקובץ
    .description = העתק/י את תוכן המסך כHTML ולאחר מכן העתק/י את הנתיב לקובץ הזמני אל לוח ההעתקה.

command-write-screen-file-paste-html = העתקת המסך כHTML לקובץ זמני והדבקת הנתיב לקובץ
    .description = העתק/י את תוכן המסך כHTML לקובץ זמני ולאחר מכן הדבק/י את הנתיב לקובץ אל המסוף.

command-write-screen-file-open-html = העתקת המסך כHTML לקובץ זמני ופתיחתו
    .description = העתק/י את תוכן המסך כHTML לקובץ זמני ולאחר מכן פתח/י את הקובץ.

command-write-screen-file-copy-vt = העתקת תוכן המסך כרצפי ANSI לקובץ זמני והעתקת הנתיב לקובץ
    .description = העתק/י את תוכן המסך כרצפי בריחה של ANSI ולאחר מכן העתק/י את הנתיב לקובץ הזמני אל לוח ההעתקה.

command-write-screen-file-paste-vt = העתקת תוכן המסך כרצפי ANSI לקובץ זמני והדבקת הנתיב לקובץ
    .description = העתק/י את תוכן המסך כרצפי בריחה של ANSI לקובץ זמני ולאחר מכן הדבק/י את הנתיב לקובץ אל המסוף.

command-write-screen-file-open-vt = העתקת תוכן המסך כרצפי ANSI לקובץ זמני ופתיחתו
    .description = העתק/י את תוכן המסך כרצפי בריחה של ANSI לקובץ זמני ולאחר מכן פתח/י את הקובץ.

command-write-selection-file-copy = העתק/י את הבחירה לקובץ זמני והעתקת הנתיב לקובץ
    .description = העתק/י את תוכן הבחירה ולאחר מכן העתק/י את הנתיב לקובץ הזמני אל לוח ההעתקה.

command-write-selection-file-paste = העתקת הבחירה לקובץ זמני והדבקת הנתיב לקובץ
    .description = העתק/י את תוכן הבחירה לקובץ זמני ולאחר מכן הדבק/י את הנתיב לקובץ אל המסוף.

command-write-selection-file-open = העתקת הבחירה לקובץ זמני ופתיחתו
    .description = העתק/י את תוכן הבחירה לקובץ זמני ולאחר מכן פתח/י את הקובץ.

command-write-selection-file-copy-html = העתקת הבחירה כHTML לקובץ זמני והעתקת הנתיב לקובץ
    .description = העתק/י את תוכן הבחירה כHTML ולאחר מכן העתק/י את הנתיב לקובץ הזמני אל לוח ההעתקה.

command-write-selection-file-paste-html = העתקת הבחירה כHTML לקובץ זמני והדבקת הנתיב לקובץ
    .description = העתקת תוכן הבחירה כHTML לקובץ זמני ולאחר מכן הדבק/י את הנתיב לקובץ אל המסוף.

command-write-selection-file-open-html = העתקת הבחירה כHTML לקובץ זמני ופתיחתו
    .description = העתקת תוכן הבחירה כHTML לקובץ זמני ולאחר מכן פתח/י את הקובץ.

command-write-selection-file-copy-vt = העתקת הבחירה כרצפי ANSI לקובץ זמני והעתקת הנתיב לקובץ
    .description = העתק/י את תוכן הבחירה כרצפי בריחה של ANSI ולאחר מכן העתק/י את הנתיב לקובץ הזמני אל לוח ההעתקה.

command-write-selection-file-paste-vt = העתקת הבחירה כרצפי ANSI לקובץ זמני והדבקת הנתיב לקובץ
    .description = העתק/י את תוכן הבחירה כרצפי בריחה של ANSI לקובץ זמני ולאחר מכן הדבק/י את הנתיב לקובץ אל המסוף.

command-write-selection-file-open-vt = העתקת הבחירה כרצפי ANSI לקובץ זמני ופתיחתו
    .description = העתק/י את תוכן הבחירה כרצפי בריחה של ANSI לקובץ זמני ולאחר מכן פתח/י את הקובץ.

command-new-window = חלון חדש
    .description = פתח/י חלון חדש.

command-new-tab = כרטיסייה חדשה
    .description = פתח/י כרטיסייה חדשה.

command-move-tab-left = הזזת הכרטיסייה שמאלה
    .description = הזז/י את הכרטיסייה הנוכחית שמאלה.

command-move-tab-right = הזזת הכרטיסייה ימינה
    .description = הזז/י את הכרטיסייה הנוכחית ימינה.

command-move-tab-to-new-window = העברת הכרטיסייה לחלון חדש
    .description = העבר/י את הכרטיסייה הנוכחית לחלון חדש.

command-toggle-tab-overview = הצגה/הסתרה של סקירת כרטיסיות
    .description = הצג/י או הסתר/י את סקירת הכרטיסיות.

command-prompt-surface-title = שנה/י את כותרת המסוף…
    .description = הצג/י בקשה לכותרת חדשה עבור המסוף הנוכחי.

command-prompt-tab-title = שינוי כותרת הכרטיסייה…
    .description = הצג/י בקשה לכותרת חדשה עבור הכרטיסייה הנוכחית.

command-prompt-window-title = שינוי כותרת החלון…

command-new-split-left = פיצול שמאלה
    .description = פצל/י את המסוף שמאלה.

command-new-split-right = פיצול ימינה
    .description = פצל/י את המסוף ימינה.

command-new-split-up = פיצול למעלה
    .description = פצל/י את המסוף למעלה.

command-new-split-down = פיצול למטה
    .description = פצל/י את המסוף למטה.

command-goto-split-previous = התמקדות בפיצול: הקודם
    .description = התמקד/י בפיצול הקודם, אם הוא קיים.

command-goto-split-next = התמקדות בפיצול: הבא
    .description = התמקד/י בפיצול הבא, אם הוא קיים.

command-goto-split-left = התמקדות בפיצול: שמאלה
    .description = התמקד/י בפיצול שמאלה, אם הוא קיים.

command-goto-split-right = התמקדות בפיצול: ימינה
    .description = התמקד/י בפיצול ימינה, אם הוא קיים.

command-goto-split-up = התמקדות בפיצול: למעלה
    .description = התמקד/י בפיצול שלמעלה, אם הוא קיים.

command-goto-split-down = התמקדות בפיצול: למטה
    .description = התמקד/י בפיצול שלמטה, אם הוא קיים.

command-goto-window-previous = התמקדות בחלון: הקודם
    .description = התמקד/י בחלון הקודם, אם הוא קיים.

command-goto-window-next = התמקדות בחלון: הבא
    .description = התמקד/י בחלון הבא, אם הוא קיים.

command-toggle-split-zoom = שינוי מצב הזום של הפיצול
    .description = שנה/י את מצב הזום של הפיצול הנוכחי.

command-toggle-readonly = שינוי המצב לקריאה בלבד
    .description = שנה/י את מצב הקריאה בלבד של המשטח הנוכחי.

command-equalize-splits = השוואת גודל פיצולים
    .description = השווה/י את המימדים של כל הפיצולים.

command-reset-window-size = איפוס גודל החלון
    .description = אפס/י את גודל החלון לברירת המחדל.

command-inspector-toggle = הצגה/הסתרה של בודק המסוף
    .description = הצג/י או הסתר/י את בודק המסוף.

command-show-gtk-inspector = הצגה/הסתרה של בודק הGTK
    .description = הצג/י או הסתר/י את בודק הGTK.

command-show-on-screen-keyboard = הצגת מקלדת על המסך
    .description = הצג/י את המקלדת שעל המסך אם היא קיימת.

command-open-config-os-open = פתיחת ההגדרות באמצעות עורך הטקסט של המערכת
    .description = פתח/י את קובץ ההגדרות בעורך הטקסט שמוגדר כברירת המחדל של מערכת ההפעלה.

command-open-config-new-window = פתיחת ההגדרות בחלון מסוף חדש
    .description = פתח/י את קובץ ההגדרות בחלון חדש באמצעות $EDITOR או $VISUAL.

command-reload-config = טעינת ההגדרות מחדש
    .description = טען/י מחדש את קובץ ההגדרות.

command-close-surface = סגירת המסוף
    .description = סגור/י את המסוף הנוכחי.

command-close-tab-this = סגירת כרטיסייה
    .description = סגור/י את הכרטיסייה הנוכחית.

command-close-tab-other = סגור/י כרטיסיות אחרות
    .description = סגור/י את כל הכרטיסיות בחלון זה למעט הנוכחית.

command-close-tab-right = סגירת כרטיסיות מימין
    .description = סגור/י את כל הכרטיסיות שנמצאות מימין לכרטיסייה הנוכחית.

command-close-window = סגירת החלון
    .description = סגור/י את החלון הנוכחי.

command-close-all-windows = סגירת כל החלונות
    .description = סגור/י את כל החלונות.

command-toggle-maximize = שינוי הגדלה למקסימום
    .description = שנה/י את מצב ההגדלה למקסימום של החלון הנוכחי.

command-toggle-fullscreen = הפעלה/ביטול של מסך מלא
    .description = שנה/י את מצב המסך המלא של החלון הנוכחי.

command-toggle-window-decorations = הצגה/הסתרה של עיטורי חלון
    .description = הצג/י או הסתר/י את עיטורי החלון.

command-toggle-window-float-on-top = שינוי של מצב ציפה מעל
    .description = הפעל/י או בטל/י את מצב הציפה מעל של החלון הנוכחי.

command-toggle-secure-input = שינוי של מצב קלט מאובטח
    .description = הפעל/י או בטל/י את מצב הקלט המאובטח.

command-toggle-mouse-reporting = שינוי של דיווחי העכבר
    .description = הפעל/י או בטל/י את הדיווח של אירועי עכבר לאפליקציות מסוף.

command-toggle-background-opacity = שינוי של אטימות הרקע
    .description = שנה/י את אטימות הרקע של חלון שהתחיל כשקוף.

command-check-for-updates = בדיקת עדכונים
    .description = בדוק/י אם קיימים עדכונים לאפליקציה.

command-undo = ביטול פעולה
    .description = בטל/י את הפעולה האחרונה.

command-redo = ביצוע פעולה שוב
    .description = בצע/י שוב את הפעולה האחרונה שבוטלה.

command-quit = יציאה
    .description = צא/י מהאפליקציה.

command-text-ghost =
    .description = הכנס/י קצת { -app-name } למסוף שלך.
