import Foundation

/// 用户可选的 `UsageStore` 轮询频率，包含需要更频繁更新时使用的 30 秒档位。
@MainActor
final class RefreshIntervalStore: ObservableObject {
    static let shared = RefreshIntervalStore()

    private static let key = "MacIsland.refreshInterval"
    static let allowed: [Int] = [30, 300, 900, 1800]

    @Published var seconds: Int {
        didSet { UserDefaults.standard.set(seconds, forKey: Self.key) }
    }

    private init() {
        self.seconds = Pref.int(key: Self.key, default: 300, allowed: Self.allowed)
    }
}
