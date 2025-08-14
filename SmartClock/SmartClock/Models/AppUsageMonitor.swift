import Foundation
import UIKit

class AppUsageMonitor {
    static let shared = AppUsageMonitor()
    private var timer: Timer?
    private var appTimeManager: AppTimeManager?
    
    private init() {}
    
    func startMonitoring(with manager: AppTimeManager) {
        self.appTimeManager = manager
        
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(appDidEnterBackground),
            name: UIApplication.didEnterBackgroundNotification,
            object: nil
        )
        
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(appWillEnterForeground),
            name: UIApplication.willEnterForegroundNotification,
            object: nil
        )
        
        startUsageTimer()
    }
    
    private func startUsageTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 60, repeats: true) { [weak self] _ in
            self?.updateCurrentAppUsage()
        }
    }
    
    @objc private func appDidEnterBackground() {
        timer?.invalidate()
    }
    
    @objc private func appWillEnterForeground() {
        startUsageTimer()
    }
    
    private func updateCurrentAppUsage() {
        guard let currentApp = getCurrentApp(),
              let app = appTimeManager?.monitoredApps.first(where: { $0.name == currentApp }) else {
            return
        }
        
        if appTimeManager?.checkAppUsage(app) == true {
            appTimeManager?.incrementUsageTime(for: app)
        } else {
            showBlockAlert(for: app)
        }
    }
    
    private func getCurrentApp() -> String? {
        // Em um ambiente real, aqui seria implementada a integração
        // com as APIs do iOS para obter o app atual
        return nil
    }
    
    private func showBlockAlert(for app: MonitoredApp) {
        let content = UNMutableNotificationContent()
        content.title = "Tempo Esgotado"
        content.body = "Você atingiu seu limite diário para \(app.name)"
        content.sound = .default
        
        let request = UNNotificationRequest(
            identifier: UUID().uuidString,
            content: content,
            trigger: nil
        )
        
        UNUserNotificationCenter.current().add(request)
    }
}
