# আল-কুরআন, iPhone and iPad app

This is the full Xcode project. It was prepared on Linux, so it has not been compiled or run yet.

You need a Mac with a current Xcode. To put it on TestFlight or the App Store you also need an Apple Developer account (paid, yearly).

1. Open `ios/App/App.xcodeproj` in Xcode.
2. Select the **App** target, open **Signing & Capabilities**, and choose your Team. If Xcode says the bundle ID is taken, change `com.quran.bangla` to your own.
3. Connect an iPhone and press **Run** to test.
4. To publish: **Product > Archive**, then **Distribute App**.

No Mac? Put this folder in a GitHub repository. The included workflow checks on a GitHub Mac that the project compiles.

To update the Quran page, replace `ios/App/App/public/index.html`.

## Before publishing in a store
- Ask an alim to review the pronunciation and the Bangla audio.
- Get permission for the audio recordings. The Internet Archive sets state no licence.
