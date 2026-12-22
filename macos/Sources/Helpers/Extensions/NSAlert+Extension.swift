import AppKit

extension NSAlert {
    static func reviewWindowsAlert(
        messageText: String,
        informativeText: String = Ghostty.i18n("macos-review-windows-dialog.body"),
        terminateNowButtonTitle: String = Ghostty.i18n("macos-review-windows-dialog.terminate")
    ) -> NSAlert {
        let alert = NSAlert()
        alert.messageText = messageText
        alert.informativeText = informativeText
        alert.addButton(withTitle: Ghostty.i18n("macos-review-windows-dialog.review"))
        alert.addButton(withTitle: terminateNowButtonTitle)
        alert.addButton(withTitle: Ghostty.i18n("macos-review-windows-dialog.cancel"))
        alert.alertStyle = .warning

        return alert
    }
}
