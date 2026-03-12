import SwiftUI
import AppKit
import Combine

@main
struct memento_moriApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate

    var body: some Scene {
        Settings {
            SettingsView(settings: appDelegate.settings)
                .onAppear {
                    // Bring settings window to front when opened
                    NSApp.activate(ignoringOtherApps: true)
                    if let window = NSApp.windows.first(where: { $0.title.contains("Settings") }) {
                        window.level = .floating
                        window.makeKeyAndOrderFront(nil)
                    }
                }
        }
    }
}

class AppDelegate: NSObject, NSApplicationDelegate {
    var statusItem: NSStatusItem?
    var popover: NSPopover!
    
    var settings = SettingsStore()
    var model = LifeCalendarModel()
    
    private var cancellables = Set<AnyCancellable>()
    
    func applicationDidFinishLaunching(_ notification: Notification) {
        model.recalculate(birthday: settings.birthday, expectedLifespan: settings.expectedLifespan)
        
        // Setup popover once at launch
        let dropdownView = DropdownView(settings: settings, model: model)
        popover = NSPopover()
        popover.contentSize = NSSize(width: 320, height: 400)
        popover.behavior = .applicationDefined
        popover.contentViewController = NSHostingController(rootView: dropdownView)
        
        // Setup status item
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        
        if let button = statusItem?.button {
            button.action = #selector(togglePopover(_:))
            button.target = self
            updateStatusBarButton()
        }
        
        // Observe settings changes via Combine instead of NotificationCenter
        settings.objectWillChange
            .debounce(for: .milliseconds(100), scheduler: DispatchQueue.main)
            .sink { [weak self] _ in
                self?.settingsChanged()
            }
            .store(in: &cancellables)
    }
    
    func settingsChanged() {
        model.recalculate(birthday: settings.birthday, expectedLifespan: settings.expectedLifespan)
        updateStatusBarButton()
    }
    
    func updateStatusBarButton() {
        guard let button = statusItem?.button else { return }
        
        let width: CGFloat = CGFloat(settings.progressBarWidth)
        let height: CGFloat = 18
        let barHeight: CGFloat = 4
        let barY: CGFloat = (height - barHeight) / 2
        let radius: CGFloat = barHeight / 2
        
        let image = NSImage(size: NSSize(width: width, height: height), flipped: false) { rect in
            // Background
            let bgPath = NSBezierPath(roundedRect: NSRect(x: 0, y: barY, width: width, height: barHeight), xRadius: radius, yRadius: radius)
            NSColor.gray.withAlphaComponent(0.3).setFill()
            bgPath.fill()
            
            // Fill
            let progress = CGFloat(self.model.lifeProgress)
            if progress > 0 {
                let fillWidth = width * progress
                let fillPath = NSBezierPath(roundedRect: NSRect(x: 0, y: barY, width: fillWidth, height: barHeight), xRadius: radius, yRadius: radius)
                NSColor.labelColor.setFill()
                fillPath.fill()
            }
            return true
        }
        
        image.isTemplate = true
        button.image = image
    }
    
    @objc func togglePopover(_ sender: AnyObject?) {
        guard let button = statusItem?.button else { return }
        if popover.isShown {
            popover.performClose(sender)
        } else {
            popover.show(relativeTo: button.bounds, of: button, preferredEdge: .minY)
            // Ensure popover window appears above fullscreen windows
            if let popoverWindow = popover.contentViewController?.view.window {
                popoverWindow.level = .statusBar
                popoverWindow.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]
            }
        }
    }
}

