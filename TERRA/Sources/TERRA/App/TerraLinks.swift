import Foundation
#if os(macOS)
import AppKit
#elseif os(iOS)
import UIKit
#endif

enum TerraLinks {
    static let product = URL(string: "https://www.givetex.org/apps/terra/")!
    static let support = URL(string: "https://www.givetex.org/apps/terra/support/")!
    static let privacy = URL(string: "https://www.givetex.org/apps/terra/privacy/")!

    static let solarSister = URL(string: "https://solarsister.org")!
    static let oceanConservancy = URL(string: "https://oceanconservancy.org")!
    static let amazonWatch = URL(string: "https://amazonwatch.org")!

    @MainActor
    static func open(_ url: URL) {
        GameFeel.tap()
        #if os(macOS)
        NSWorkspace.shared.open(url)
        #elseif os(iOS)
        UIApplication.shared.open(url)
        #endif
    }
}
