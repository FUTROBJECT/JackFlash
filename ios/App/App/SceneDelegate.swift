import UIKit
import Capacitor

// UIScene life cycle. An app built with the iOS 27 SDK that has no scene delegate is
// stopped by UIKit at launch on iOS 27 (the 1.2 (10) App Review rejection, 2026-11-29).
// This mirrors the SceneDelegate in Capacitor's 8.6 iOS template. Capacitor 8.4.2 has no
// SceneDelegateProxy, so URL opens are passed to ApplicationDelegateProxy instead.
class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = scene as? UIWindowScene else { return }

        window = UIWindow(windowScene: windowScene)
        window?.rootViewController = CAPBridgeViewController()
        window?.makeKeyAndVisible()
    }

    func scene(_ scene: UIScene, openURLContexts URLContexts: Set<UIOpenURLContext>) {
        for context in URLContexts {
            _ = ApplicationDelegateProxy.shared.application(UIApplication.shared, open: context.url, options: [:])
        }
    }

    func scene(_ scene: UIScene, continue userActivity: NSUserActivity) {
        _ = ApplicationDelegateProxy.shared.application(UIApplication.shared, continue: userActivity, restorationHandler: { _ in })
    }
}
