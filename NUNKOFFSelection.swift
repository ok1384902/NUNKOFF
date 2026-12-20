import Foundation
import FamilyControls

final class NUNKOFFSelection {
    static let shared = NUNKOFFSelection()

    var applicationTokens = Set<ApplicationToken>()

    private init() {}
}
