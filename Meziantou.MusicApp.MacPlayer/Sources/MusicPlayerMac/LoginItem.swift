import Foundation
import ServiceManagement

/// Opens the app when the user logs in. macOS owns this state (the user can also change it in System Settings),
/// so it is always read from the system instead of being stored with the app settings.
@MainActor
enum LoginItem {
    /// Only an application bundle can be a login item, not the bare executable started by `swift run`.
    static var isSupported: Bool {
        Bundle.main.bundleURL.pathExtension == "app"
    }

    static var status: SMAppService.Status {
        SMAppService.mainApp.status
    }

    static func setEnabled(_ enabled: Bool) throws {
        if enabled {
            try SMAppService.mainApp.register()
        } else {
            try SMAppService.mainApp.unregister()
        }
    }

    static func openSystemSettings() {
        SMAppService.openSystemSettingsLoginItems()
    }
}
