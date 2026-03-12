import SwiftUI

struct CalendarGridView: View {
    @ObservedObject var settings: SettingsStore
    @ObservedObject var model: LifeCalendarModel
    
    // Constant column count for weeks in a year
    let columns = Array(repeating: GridItem(.fixed(3), spacing: 2), count: 52)
    
    var body: some View {
        LazyVGrid(columns: columns, spacing: 2) {
            ForEach(model.lifeWeeks) { week in
                Circle()
                    .fill(week.isLived ? Color.appFilledDot(isDarkMode: settings.isDarkMode) : Color.clear)
                    .overlay(
                        Circle()
                            .stroke(
                                week.isLived ? Color.clear : Color.appEmptyDotOutline(isDarkMode: settings.isDarkMode),
                                lineWidth: 0.5
                            )
                    )
                    .frame(width: 3, height: 3)
            }
        }
    }
}
