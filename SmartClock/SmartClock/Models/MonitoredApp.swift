import Foundation

struct MonitoredApp: Identifiable, Codable {
    let id: UUID
    let name: String
    var dailyTimeLimit: TimeInterval  // em segundos
    var blockDuration: TimeInterval   // duração do bloqueio em segundos (padrão 24h)
    var currentUsageTime: TimeInterval
    var lastResetDate: Date?
    
    init(name: String, dailyTimeLimit: TimeInterval, blockDuration: TimeInterval = 86400) {
        self.id = UUID()
        self.name = name
        self.dailyTimeLimit = dailyTimeLimit
        self.blockDuration = blockDuration
        self.currentUsageTime = 0
        self.lastResetDate = Date()
    }
}
