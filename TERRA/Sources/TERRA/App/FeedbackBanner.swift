import SwiftUI

struct FeedbackBanner: View {
    let text: String
    var tone: Tone = .info

    enum Tone {
        case info, success, warning
    }

    var body: some View {
        Text(text)
            .font(TerraFont.ui(13, weight: .medium))
            .foregroundColor(.white)
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .background(background)
            .overlay(
                RoundedRectangle(cornerRadius: TerraRadius.md)
                    .stroke(Color.white.opacity(0.18), lineWidth: 1)
            )
            .cornerRadius(TerraRadius.md)
            .shadow(color: .black.opacity(0.35), radius: 12, y: 4)
    }

    private var background: Color {
        switch tone {
        case .info:    return TerraColor.spaceLight.opacity(0.95)
        case .success: return TerraColor.earthGreen.opacity(0.92)
        case .warning: return TerraColor.dawnOrange.opacity(0.92)
        }
    }
}

struct TerraPressStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.97 : 1.0)
            .opacity(configuration.isPressed ? 0.88 : 1.0)
            .animation(TerraAnimation.fast, value: configuration.isPressed)
    }
}
