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
    private var statusItem: NSStatusItem?
    private var popover: NSPopover?

    fileprivate var settings = SettingsStore()
    private var model = LifeCalendarModel()

    private var cancellables = Set<AnyCancellable>()

    func applicationDidFinishLaunching(_ notification: Notification) {
        model.recalculate(birthday: settings.birthday, expectedLifespan: settings.expectedLifespan)

        let dropdownView = DropdownView(settings: settings, model: model)
        let newPopover = NSPopover()
        newPopover.contentSize = NSSize(width: 320, height: 400)
        newPopover.behavior = .applicationDefined
        newPopover.contentViewController = NSHostingController(rootView: dropdownView)
        popover = newPopover

        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)

        if let button = statusItem?.button {
            button.action = #selector(togglePopover(_:))
            button.target = self
            updateStatusBarButton()
        }

        settings.objectWillChange
            .debounce(for: .milliseconds(100), scheduler: DispatchQueue.main)
            .sink { [weak self] _ in
                self?.settingsChanged()
            }
            .store(in: &cancellables)
    }

    private func settingsChanged() {
        model.recalculate(birthday: settings.birthday, expectedLifespan: settings.expectedLifespan)
        updateStatusBarButton()
    }

    private func updateStatusBarButton() {
        guard let button = statusItem?.button else { return }

        let width = CGFloat(settings.progressBarWidth)
        let height: CGFloat = 18
        let barHeight: CGFloat = 4
        let barY = (height - barHeight) / 2
        let radius = barHeight / 2
        let progress = CGFloat(model.lifeProgress)

        let image = NSImage(size: NSSize(width: width, height: height), flipped: false) { _ in
            let bgPath = NSBezierPath(
                roundedRect: NSRect(x: 0, y: barY, width: width, height: barHeight),
                xRadius: radius, yRadius: radius
            )
            NSColor.gray.withAlphaComponent(0.3).setFill()
            bgPath.fill()

            if progress > 0 {
                let fillWidth = width * progress
                let fillPath = NSBezierPath(
                    roundedRect: NSRect(x: 0, y: barY, width: fillWidth, height: barHeight),
                    xRadius: radius, yRadius: radius
                )
                NSColor.labelColor.setFill()
                fillPath.fill()
            }
            return true
        }

        image.isTemplate = true
        button.image = image
    }

    @objc private func togglePopover(_ sender: AnyObject?) {
        guard let button = statusItem?.button,
              let popover else { return }

        if popover.isShown {
            popover.performClose(sender)
        } else {
            // Recalculate from system date — early-returns if week hasn't changed
            model.recalculate(birthday: settings.birthday, expectedLifespan: settings.expectedLifespan)
            updateStatusBarButton()

            popover.show(relativeTo: button.bounds, of: button, preferredEdge: .minY)
            if let popoverWindow = popover.contentViewController?.view.window {
                popoverWindow.level = .statusBar
                popoverWindow.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]
            }
        }
    }
}
