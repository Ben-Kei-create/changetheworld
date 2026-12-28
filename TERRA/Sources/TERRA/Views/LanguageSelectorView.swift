import SwiftUI

struct LanguageSelectorView: View {
    @ObservedObject private var loc = LocalizationManager.shared

    var body: some View {
        HStack(spacing: 4) {
            ForEach(AppLanguage.allCases, id: \.self) { lang in
                Button(action: { select(lang) }) {
                    Text(lang.label)
                        .font(.system(size: 12, weight: loc.language == lang ? .semibold : .regular))
                        .foregroundColor(loc.language == lang
                            ? Color.white.opacity(0.95)
                            : Color.white.opacity(0.55))
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(
                            RoundedRectangle(cornerRadius: 4)
                                .fill(loc.language == lang
                                    ? Color.white.opacity(0.16)
                                    : Color.clear)
                        )
                }
                .buttonStyle(TerraPressStyle())

                if lang != AppLanguage.allCases.last {
                    Text("·")
                        .font(.system(size: 10))
                        .foregroundColor(Color.white.opacity(0.35))
                }
            }
        }
        .accessibilityElement(children: .contain)
        .accessibilityLabel(loc.t("language.label"))
    }

    private func select(_ lang: AppLanguage) {
        guard lang != loc.language else { return }
        GameFeel.tap()
        loc.language = lang
    }
}
