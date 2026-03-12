import SwiftUI

struct DropdownView: View {
    @ObservedObject var settings: SettingsStore
    @ObservedObject var model: LifeCalendarModel
    
    var body: some View {
        VStack(spacing: 8) {
            // Header - clickable title opens settings
            SettingsLink {
                Text("MEMENTO MORI")
                    .font(.system(size: 18, weight: .thin, design: .serif))
                    .tracking(2.5)
                    .foregroundColor(Color.appFilledDot(isDarkMode: settings.isDarkMode))
            }
            .buttonStyle(PlainButtonStyle())
            .padding(.top, 12)
            
            // Grid
            CalendarGridView(settings: settings, model: model)
                .padding(.horizontal, 12)
                .padding(.bottom, 12)
        }
        .fixedSize(horizontal: true, vertical: false)
        .background(Color.appBackground(isDarkMode: settings.isDarkMode))
        .onAppear {
            model.recalculate(birthday: settings.birthday, expectedLifespan: settings.expectedLifespan)
        }
    }
}
