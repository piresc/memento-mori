# Memento Mori

> Remember you must die

A minimalist macOS menu bar app that visualizes your life in weeks, inspired by the Stoic practice of mortality contemplation.

<p align="center">
  <img src="docs/icon.svg" alt="Memento Mori Icon" width="200"/>
</p>

![App Detail View](docs/detail.png)

## About

Memento Mori displays a life calendar in your menu bar, where each dot represents one week of your life. Filled dots show weeks lived, empty dots show weeks remaining. It's a gentle reminder to make each week count.

## Features

- **Menu Bar Progress**: Visual progress bar showing life completion at a glance
- **Life Calendar Grid**: Your entire life visualized as weeks (52 weeks × expected lifespan)
- **Minimal Interface**: Clean, distraction-free design that respects the gravity of its purpose
- **Dark Mode Support**: Adapts to your preferred appearance
- **Privacy First**: All data stored locally, no network requests, no tracking

## Installation

### Requirements

- macOS 12.0 (Monterey) or later
- Apple Silicon or Intel Mac

### Download

1. Download the latest release from [Releases](../../releases)
2. Open the DMG file
3. Drag Memento Mori to your Applications folder
4. Launch from Applications

## Usage

1. Click the menu bar icon to view your life calendar
2. Click "MEMENTO MORI" title to open Settings
3. Set your birthday and expected lifespan
4. Optional: Enable "Start at Login" to launch automatically

## Troubleshooting

### "Apple could not verify memento-mori is free of malware"

If you see this warning when opening the app, it's because the app isn't notarized by Apple (requires a paid developer account). The app is open source and safe to use. To bypass this warning:

**Method 1: Right-click to open**
1. Right-click (or Control-click) the app in Applications
2. Select "Open" from the menu
3. Click "Open" in the dialog that appears
4. The app will now open and remember this choice

**Method 2: System Settings**
1. Try to open the app normally (you'll see the warning)
2. Go to System Settings → Privacy & Security
3. Scroll down to the Security section
4. Click "Open Anyway" next to the memento-mori message
5. Confirm by clicking "Open"

**Method 3: Remove quarantine attribute (Terminal)**
```bash
xattr -d com.apple.quarantine /Applications/memento-mori.app
```

After using any of these methods once, macOS will remember your choice and open the app normally in the future.

## Screenshots

![Full Desktop View](docs/full-desktop.png)

![Settings Panel](docs/setting.png)


## Building from Source

```bash
# Clone the repository
git clone https://github.com/yourusername/memento-mori.git
cd memento-mori

# Open in Xcode
open memento-mori.xcodeproj

# Build and run (⌘R)
```

## Philosophy

Memento Mori is based on the ancient Stoic practice of contemplating mortality. The goal isn't to induce anxiety, but to inspire meaningful reflection and intentional living. By visualizing life in weeks, we gain perspective on what truly matters.

## Technical Details

- Built with Swift and SwiftUI
- Uses AppKit for menu bar integration
- Data persisted with UserDefaults
- No external dependencies
- Universal binary (Apple Silicon + Intel)

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

MIT License - see [LICENSE](LICENSE) for details

## Acknowledgments

- Inspired by the Stoic philosophy of memento mori
- Life calendar concept popularized by Tim Urban's "Your Life in Weeks"
- Built for the macOS community

## Support

If you find this app helpful, consider:
- ⭐ Starring the repository
- 🐛 Reporting bugs via [Issues](../../issues)
- 💡 Suggesting features
- 📢 Sharing with others who might benefit

---

*"You could leave life right now. Let that determine what you do and say and think." — Marcus Aurelius*
