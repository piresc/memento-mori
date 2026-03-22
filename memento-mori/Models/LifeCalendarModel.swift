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
        let newTotal = expectedLifespan * weeksInYear
        
        let now = Date()
        let calendar = Calendar.current
        let components = calendar.dateComponents([.day], from: birthday, to: now)
        let totalDays = components.day ?? 0
        let newLived = max(0, min(totalDays / 7, newTotal))
        
        // Skip rebuild if nothing actually changed
        if newTotal == self.totalWeeks && newLived == self.weeksLived {
            return
        }
        
        self.expectedLifespanYears = expectedLifespan
        self.totalWeeks = newTotal
        self.weeksLived = newLived
        
        if newTotal > 0 {
            self.lifeProgress = Double(newLived) / Double(newTotal)
        } else {
            self.lifeProgress = 0.0
        }
        
        self.lifeWeeks = (0..<newTotal).map { index in
            LifeWeek(id: index, isLived: index < newLived)
        }
    }
}
