import SwiftUI
import ServiceManagement
import os.log

private let logger = Logger(subsystem: Bundle.main.bundleIdentifier ?? "memento-mori", category: "Settings")

struct SettingsView: View {
    @ObservedObject var settings: SettingsStore
    
    private var maxBirthday: Date {
        Calendar.current.date(byAdding: .day, value: -1, to: Date()) ?? Date()
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Personal Information")
                .font(.headline)
            
            DatePicker(
                "Birthday",
                selection: $settings.birthday,
                in: ...maxBirthday,
                displayedComponents: .date
            )
            
            Divider()
            
            Text("Appearance & Behavior")
                .font(.headline)
            
            Toggle("Dark Mode", isOn: $settings.isDarkMode)
            
            Toggle("Start at Login", isOn: $settings.startAtLogin)
                .onChange(of: settings.startAtLogin) { _, newValue in
                    updateLoginItem(enabled: newValue)
                }
        }
        .padding(24)
        .frame(width: 380, height: 220)
    }
    
    private func updateLoginItem(enabled: Bool) {
        do {
            if enabled {
                try SMAppService.mainApp.register()
            } else {
                try SMAppService.mainApp.unregister()
            }
        } catch {
            logger.error("Failed to toggle login item: \(error.localizedDescription)")
        }
    }
}
