
import Foundation
import DeviceActivity
import ManagedSettings

final class NUNKOFFMonitor: DeviceActivityMonitor {

    private let store = ManagedSettingsStore()

    override func intervalDidStart(
        for activity: DeviceActivityName
    ) {
        super.intervalDidStart(for: activity)

        // Apply restrictions when the session begins.
        store.shield.applications = NUNKOFFSelection.shared
    }

    override func intervalDidEnd(
        for activity: DeviceActivityName
    ) {
        super.intervalDidEnd(for: activity)

        // Remove restrictions when the session ends.
        store.shield.applications = nil
    }
}
