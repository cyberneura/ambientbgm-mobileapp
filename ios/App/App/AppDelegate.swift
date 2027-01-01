import AVFAudio
import UIKit
import Capacitor

@UIApplicationMain
class AppDelegate: UIResponder, UIApplicationDelegate {

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        // Allow WebView audio to continue when the device locks or the app backgrounds.
        // WebKit activates the session when playback starts, avoiding interruptions at launch.
        do {
            try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
        } catch {
            NSLog("Failed to configure playback audio session: %@", String(describing: error))
        }
        return true
    }

}

/// Apps built with the iOS 27 SDK or later must adopt the UIScene lifecycle; iOS 27 and later terminate them at launch otherwise.
/// UIKit creates the window from UISceneStoryboardFile (Main) in Info.plist.
/// The app registers no URL scheme or associated domain. If one is added, forward the scene's URL callbacks
/// to Capacitor's SceneDelegateProxy (Capacitor 8.5+), because AppDelegate no longer receives them.
class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?

}
