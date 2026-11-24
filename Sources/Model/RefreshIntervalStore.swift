import Foundation

/// 用户可选刷新间隔；Claude 请求仍由独立的五分钟限速机制保护。
@MainActor
final class RefreshIntervalStore: ObservableObject {
    static let shared = RefreshIntervalStore()

    private static let key = "MacIsland.refreshInterval"
    static let allowed: [Int] = [10, 300, 900, 1800] // 增加 10 秒档位，保留原有选项。

    @Published var seconds: Int {
        didSet { UserDefaults.standard.set(seconds, forKey: Self.key) }
    }

    private init() {
        self.seconds = Pref.int(key: Self.key, default: 300, allowed: Self.allowed)
    }
}
