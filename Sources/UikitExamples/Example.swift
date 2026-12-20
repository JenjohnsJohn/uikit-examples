public struct Counter {
    public private(set) var value = 0
    public init() {}
    public mutating func increment() { value = min(9,value + 1) }
}
#if os(iOS)
import UIKit
@MainActor public final class CounterController: UIViewController {
    private var counter = Counter()
    public override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        let button = UIButton(type:.system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Count: 0", for:.normal)
        button.addTarget(self,action:#selector(tap(_:)),for:.touchUpInside)
        view.addSubview(button)
        NSLayoutConstraint.activate([
            button.centerXAnchor.constraint(equalTo:view.centerXAnchor),
            button.centerYAnchor.constraint(equalTo:view.centerYAnchor),
            button.heightAnchor.constraint(greaterThanOrEqualToConstant:44)
        ])
    }
    @objc private func tap(_ sender: UIButton) {
        counter.increment()
        sender.setTitle("Count: \(counter.value)",for:.normal)
        sender.isEnabled = counter.value < 9
    }
}
#endif
