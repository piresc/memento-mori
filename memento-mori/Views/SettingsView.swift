import SwiftUI
import ServiceManagement

struct SettingsView: View {
    @ObservedObject var settings: SettingsStore
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Personal Information")
                .font(.headline)
            
            DatePicker(
                "Birthday",
                selection: $settings.birthday,
                in: ...Calendar.current.date(byAdding: .day, value: -1, to: Date())!,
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
    
    func updateLoginItem(enabled: Bool) {
        do {
            if enabled {
                try SMAppService.mainApp.register()
            } else {
                try SMAppService.mainApp.unregister()
            }
        } catch {
            print("Failed to toggle login item: \(error)")
        }
    }
}
