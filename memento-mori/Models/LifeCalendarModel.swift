import Foundation
import Combine

struct LifeWeek: Identifiable, Hashable {
    let id: Int
    let isLived: Bool
}

class LifeCalendarModel: ObservableObject {
    @Published var expectedLifespanYears: Int = 70
    @Published var totalWeeks: Int = 0
    @Published var weeksLived: Int = 0
    @Published var lifeProgress: Double = 0.0
    
    @Published var lifeWeeks: [LifeWeek] = []
    
    let weeksInYear = 52
    
    init() { }
    
    func recalculate(birthday: Date, expectedLifespan: Int) {
        self.expectedLifespanYears = expectedLifespan
        self.totalWeeks = expectedLifespan * weeksInYear
        
        let now = Date()
        let calendar = Calendar.current
        
        // Use .day to get total days between dates, then convert to weeks
        let components = calendar.dateComponents([.day], from: birthday, to: now)
        let totalDays = components.day ?? 0
        let lived = totalDays / 7
        
        self.weeksLived = max(0, min(lived, totalWeeks))
        
        if totalWeeks > 0 {
            self.lifeProgress = Double(weeksLived) / Double(totalWeeks)
        } else {
            self.lifeProgress = 0.0
        }
        
        self.lifeWeeks = (0..<totalWeeks).map { index in
            LifeWeek(id: index, isLived: index < self.weeksLived)
        }
    }
}
