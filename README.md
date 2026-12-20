# uikit-examples

UIKit counter control with bounded state and accessible updates.

**Developer preview · MIT**

Open Package.swift in Xcode and import `UikitExamples` in the host app. Present CounterController() and tap until the button disables. The visible title tracks each accepted tap.

The Swift package exposes reusable components. The simulator build checks iOS compilation. XCTest runs on macOS and covers shared logic.

## Check locally

```sh
swift test
xcodebuild -scheme UikitExamples -destination "generic/platform=iOS Simulator" build CODE_SIGNING_ALLOWED=NO
```

See [next steps](ROADMAP.md) and [contribution guidance](CONTRIBUTING.md).
