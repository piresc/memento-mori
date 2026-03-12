import Foundation
import Combine
import SwiftUI

class SettingsStore: ObservableObject {
    @AppStorage("birthday") var birthday: Date = Date()
    @AppStorage("isDarkMode") var isDarkMode: Bool = false
    @AppStorage("startAtLogin") var startAtLogin: Bool = false
    @AppStorage("progressBarWidth") var progressBarWidth: Double = 40
    
    let expectedLifespan: Int = 71
}
