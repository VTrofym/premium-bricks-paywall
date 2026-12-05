# Premium Bricks Paywall

A single SwiftUI paywall screen for a monthly LEGO crate subscription, built from the Figma mockup. Purchases are simulated with a stub service, so every state can be reached in a normal build.

## Requirements

- Xcode 26 or later
- iOS 16.0 or later (iPhone, portrait)
- No third-party dependencies

Open `PremiumBricks.xcodeproj`, pick any iPhone simulator and run. The paywall is the first and only screen.

## Architecture

MVVM with a protocol-based service.

```
PremiumBricks/
├── App/                      entry point, shows the paywall right away
├── DomainLogic/Purchases/    Plan, PurchaseError, PurchaseService, MockPurchaseService
├── Modules/Paywall/          PaywallView, PaywallViewModel, PaywallAdvantage
│   └── Views/                header, summary, plan option, purchase block, footer
└── UI/                       button styles and small shared helpers
```

- **PaywallViewModel** (`ObservableObject`) owns the selected plan and a single `state` enum: `idle`, `purchasing`, `restoring`, `succeeded`, `failed`. Everything the screen shows (CTA title, spinner, disabled controls, alerts) is derived from these two values, so the screen can't end up in a half-updated state.
- **PurchaseService** is a protocol injected through the view model's `init`. The app uses `MockPurchaseService`; tests use their own stub. Swapping in StoreKit 2 would only mean a new type that conforms to the same protocol.
- **Typed throws** (`throws(PurchaseError)`) keep the error cases explicit, so the view model handles exactly `purchaseFailed` and `nothingToRestore`.
- **`ObservableObject` instead of `@Observable`**, because `@Observable` needs iOS 17 and the minimum here is iOS 16.
- The mock is an `actor` because it keeps mutable state (purchase counter, active subscription) and is called from async code.

Swift 6 language mode with strict concurrency, no warnings. SwiftLint config is included (`.swiftlint.yml`); the project has zero violations.

## States and how to reach them

The mock service waits 1.5 seconds per request and follows simple rules, all reset on app relaunch:

- odd purchase attempts (1st, 3rd, ...) succeed, even ones (2nd, 4th, ...) fail;
- restore succeeds only after a successful purchase in the current session.

| State | How to see it |
|---|---|
| Loading | Tap the CTA or Restore Purchases: a spinner replaces the label for 1.5 s |
| Disabled | While loading, the whole screen ignores taps (plans, CTA, links, close) |
| Success | First purchase after launch: "You're all set". Restore after a purchase: "Purchases restored" |
| Error | Second purchase: "Purchase failed" with Retry and Cancel. Restore right after launch: "Nothing to restore" |

The CTA reads "Start Free Trial" for Monthly (7-day trial) and "Continue" for Yearly.

## Tests

Swift Testing, in `PremiumBricksTests`: CTA title per plan, successful purchase, failed purchase, restore with nothing to restore. The test target runs on iOS 17.0, because Xcode's testing frameworks require iOS 17; the app itself stays on iOS 16.0.

## What was clear and what I assumed

The layout and the flow were clear. A few things were ambiguous, so I made these assumptions:

- **"Save 30%".** $129.99 per year against $14.99 × 12 is actually about 28%. I kept the mockup's text, since marketing copy like this usually comes from the product team.
- **Prices as strings.** `displayPrice` is a ready-made string, the same way StoreKit's `Product.displayPrice` arrives already localized.
- **Close button.** The task asks for one screen, so there is nothing to dismiss to. The close button shows a "Paywall closed" alert as a stub. In a real app the paywall would be presented modally and this would call `dismiss()`.
- **Terms and Privacy.** Terms of Use opens Apple's standard EULA. Privacy Policy opens a placeholder URL, since there is no real policy page.
- **Header on other screen sizes.** The mockup is 390 pt wide. The header image scales with the screen width, and on devices with the Dynamic Island it moves down just enough to keep the top of the artwork clear of the island. On taller screens the extra height is split evenly between the gap above the title and the gap below the advantages list.
- **Typography.** I used system text styles (`.headline`, `.subheadline`, and so on) so Dynamic Type works, with the content in a `ScrollView` for large sizes. System line heights are 1 to 2 pt shorter than the mockup's fixed ones, which I accepted.
- **Light mode only**, since the mockup has no dark variant.
- **English only.** All user-facing strings go through `LocalizedStringKey`, so adding a String Catalog later needs no code changes.

## How I used AI

I worked with Claude Code as a pair programmer.

**Delegated:** drafting each step's code (models, view model, views, tests), reading exact numbers from the Figma file, and running the app on several simulator sizes to compare screenshots with the mockup pixel by pixel.

**Checked myself:** every diff before each commit, the layout on different iPhones against Figma, naming and code style, and that each step matched the task requirements. I also tested all the states by hand on the simulator.

**Where AI got it wrong:**
- The first header implementation didn't match Figma: the image group in the mockup is scaled, and the raw layer numbers were misleading. We measured the rendered mockup instead.
- It suggested adding a second launch screen to make the close button work, which breaks the "one screen" requirement. I rejected it and we used an alert stub instead.
- After tapping Retry the spinner didn't show, because closing the alert reset the state that Retry had just set. I found it while testing on the simulator, and the fix is a guard in `dismissResult()`.
