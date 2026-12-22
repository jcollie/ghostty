import SwiftUI

struct SecureInputOverlay: View {
    // Animations
    @State private var gradientAngle: Angle = .degrees(0)
    @State private var gradientOpacity: CGFloat = 0.5

    // Popover explainer text
    @State private var isPopover = false

    var body: some View {
        VStack {
            HStack {
                Spacer()

                Image(systemName: "lock.shield.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 25, height: 25)
                    .foregroundColor(.primary)
                    .padding(5)
                    .background(
                        Rectangle()
                            .fill(.background)
                            .overlay(
                                Rectangle()
                                    .fill(
                                        AngularGradient(
                                            gradient: Gradient(
                                                colors: [.cyan, .blue, .yellow, .blue, .cyan]
                                            ),
                                            center: .center,
                                            angle: gradientAngle
                                        )
                                    )
                                    .blur(radius: 4, opaque: true)
                                    .mask(
                                        RadialGradient(
                                            colors: [.clear, .black],
                                            center: .center,
                                            startRadius: 0,
                                            endRadius: 25
                                        )
                                    )
                                    .opacity(gradientOpacity)
                             )
                    )
                    .mask(RoundedRectangle(cornerRadius: 12))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.gray, lineWidth: 1)
                    )
                    .onTapGesture {
                        isPopover = true
                    }
                    .backport.pointerStyle(.link)
                    .popover(isPresented: $isPopover, arrowEdge: .bottom) {
                        // The message is Markdown: it names a menu item as code.
                        Text(Self.markdown(Ghostty.i18n("macos-secure-input")))
                        .padding(.all)
                    }
                    .padding(.top, 10)
                    .padding(.trailing, 10)
            }

            Spacer()
        }
        .onAppear {
            withAnimation(Animation.linear(duration: 2).repeatForever(autoreverses: false)) {
                gradientAngle = .degrees(360)
            }

            withAnimation(Animation.linear(duration: 2).repeatForever(autoreverses: true)) {
                gradientOpacity = 1
            }
        }
    }

    /// `text` rendered as inline Markdown, keeping its line breaks as a
    /// `Text` literal would.
    private static func markdown(_ text: String) -> AttributedString {
        (try? AttributedString(
            markdown: text,
            options: .init(interpretedSyntax: .inlineOnlyPreservingWhitespace)
        )) ?? AttributedString(text)
    }
}
