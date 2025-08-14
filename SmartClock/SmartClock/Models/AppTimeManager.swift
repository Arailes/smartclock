import Foundation

class AppTimeManager: ObservableObject {
    @Published var monitoredApps: [MonitoredApp] = []
    private let saveKey = "MonitoredApps"
    
    init() {
        loadApps()
    }
    
    func addApp(_ app: MonitoredApp) {
        monitoredApps.append(app)
        saveApps()
    }
    
    func updateApp(_ app: MonitoredApp) {
        if let index = monitoredApps.firstIndex(where: { $0.id == app.id }) {
            monitoredApps[index] = app
            saveApps()
        }
    }
    
    func removeApp(at indexSet: IndexSet) {
        monitoredApps.remove(atOffsets: indexSet)
        saveApps()
    }
    
    private func saveApps() {
        if let encoded = try? JSONEncoder().encode(monitoredApps) {
            UserDefaults.standard.set(encoded, forKey: saveKey)
        }
    }
    
    private func loadApps() {
        if let data = UserDefaults.standard.data(forKey: saveKey),
           let decoded = try? JSONDecoder().decode([MonitoredApp].self, from: data) {
            monitoredApps = decoded
        }
    }
    
    func checkAppUsage(_ app: MonitoredApp) -> Bool {
        guard let lastReset = app.lastResetDate else { return true }
        
        let currentTime = Date()
        let timeSinceReset = currentTime.timeIntervalSince(lastReset)
        
        if timeSinceReset >= app.blockDuration {
            var updatedApp = app
            updatedApp.currentUsageTime = 0
            updatedApp.lastResetDate = currentTime
            updateApp(updatedApp)
            return true
        }
        
        return app.currentUsageTime < app.dailyTimeLimit
    }
    
    func incrementUsageTime(for app: MonitoredApp, by seconds: TimeInterval = 60) {
        var updatedApp = app
        updatedApp.currentUsageTime += seconds
        updateApp(updatedApp)
    }
}
