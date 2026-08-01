# Repository Guidelines

## Project Structure & Module Organization
- `TOS Helper/` holds the SwiftUI app source.
- `TOS Helper/App/` contains the app entry point and root views (`TOS_HelperApp.swift`, `ContentView.swift`).
- `TOS Helper/Models/` is domain logic (core data, stamina logic, notifications, external app handling).
- `TOS Helper/Views/`, `TOS Helper/Tabs/`, and `TOS Helper/Sheets/` are UI components by feature or screen.
- `TOS Helper/Resources/` contains assets and localization (`*.lproj/Localizable.strings`).
- `TOS Helper.xcodeproj/` stores Xcode project configuration.

## Build, Test, and Development Commands
- Open `TOS Helper.xcodeproj` in Xcode 16 and run the `TOS Helper` scheme for local development.
- CLI build (Debug): `xcodebuild -project "TOS Helper.xcodeproj" -scheme "TOS Helper" -configuration Debug build`.
- No scripted test command is configured yet; use Xcode Test when a test target exists.

## Coding Style & Naming Conventions
- Swift 5.10, SwiftUI, Combine; follow standard Swift formatting (4-space indentation, trailing commas where appropriate).
- Types and files use PascalCase (e.g., `StaminaManager.swift`, `TimerTabView.swift`).
- Keep user-facing strings in `Localizable.strings` and use keys consistently across locales.

## Testing Guidelines
- There are currently no automated tests in the repository.
- If adding tests, prefer XCTest and name files `*Tests.swift` with clear feature coverage (e.g., `StaminaManagerTests.swift`).

## Commit & Pull Request Guidelines
- Commit history shows concise, imperative messages; optional conventional prefixes appear (`feat`, `refactor`).
- Examples: `feat(edit-tab-view): add cancel confirmation only when data changed`, `refactor extract toolbar menu...`.
- PRs should include: a short summary, the user-facing impact, and screenshots for UI changes.

## Configuration Notes
- Target platform: iOS 26+.
- Localization is present (ja, en, zh-Hant); update all locales when adding strings.
