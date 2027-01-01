# Jazz Roots for iPhone

A small native app around the same player the website uses. It needs Xcode 26 or later and runs on iOS 17 or later. There is no third-party code.

The project points at `index.html`, the two `samples-*.js` files and `fonts/` in the folder above. Change them there and both versions change. Keep the `ios` folder inside the repository or the project won't find them.

| File | What it does |
|---|---|
| `JazzRoots/JazzRootsApp.swift` | Starts the app |
| `JazzRoots/PlayerView.swift` | Shows the player. Handles the silent switch, calls, headphones, screen sleep and links |
| `JazzRoots/BundledFiles.swift` | Hands the player its files from inside the app |
| `JazzRootsUITests` | Plays and stops the band, and takes App Store screenshots |

## Run it
1. Open `JazzRoots.xcodeproj`.
2. Select the JazzRoots project, then the JazzRoots target, then Signing & Capabilities. Choose your team.
3. Pick your iPhone or a simulator at the top and press Run.

## Check on a real iPhone
- [ ] Sound plays with the silent switch on
- [ ] Sound is steady at 240 BPM for a few minutes
- [ ] Unplugging headphones stops the band
- [ ] A phone call stops the band, and Play works afterwards
- [ ] The screen stays on while playing and sleeps normally when stopped
- [ ] Works in airplane mode
- [ ] Settings are still there after closing and reopening

See [APPSTORE.md](APPSTORE.md) for the store listing.
