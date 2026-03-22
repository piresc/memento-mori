import SwiftUI

struct CalendarGridView: View {
    @ObservedObject private var settings: SettingsStore
    @ObservedObject private var model: LifeCalendarModel

    private let dotSize: CGFloat = 3
    private let spacing: CGFloat = 2
    private let columnCount = 52

    init(settings: SettingsStore, model: LifeCalendarModel) {
        self.settings = settings
        self.model = model
    }

    var body: some View {
        let totalWeeks = model.lifeWeeks.count
        let rowCount = totalWeeks > 0 ? (totalWeeks + columnCount - 1) / columnCount : 0
        let width = CGFloat(columnCount) * (dotSize + spacing) - spacing
        let height = CGFloat(rowCount) * (dotSize + spacing) - spacing

        Canvas { context, _ in
            let filledColor = Color.appFilledDot(isDarkMode: settings.isDarkMode)
            let outlineColor = Color.appEmptyDotOutline(isDarkMode: settings.isDarkMode)
            let weeksLived = model.weeksLived

            for index in 0..<totalWeeks {
                let col = index % columnCount
                let row = index / columnCount
                let x = CGFloat(col) * (dotSize + spacing)
                let y = CGFloat(row) * (dotSize + spacing)
                let rect = CGRect(x: x, y: y, width: dotSize, height: dotSize)
                let circle = Path(ellipseIn: rect)

                if index < weeksLived {
                    context.fill(circle, with: .color(filledColor))
                } else {
                    context.stroke(circle, with: .color(outlineColor), lineWidth: 0.5)
                }
            }
        }
        .frame(width: width, height: max(0, height))
        .drawingGroup()
    }
}
