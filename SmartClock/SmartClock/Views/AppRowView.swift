import SwiftUI

struct AppRowView: View {
    let app: MonitoredApp
    
    var body: some View {
        VStack(alignment: .leading) {
            Text(app.name)
                .font(.headline)
            
            HStack {
                Text("Limite diário: \(formatTime(app.dailyTimeLimit))")
                Spacer()
                Text("Usado: \(formatTime(app.currentUsageTime))")
            }
            .font(.subheadline)
            .foregroundColor(.secondary)
            
            ProgressView(value: app.currentUsageTime, total: app.dailyTimeLimit)
        }
        .padding(.vertical, 4)
    }
    
    private func formatTime(_ seconds: TimeInterval) -> String {
        let hours = Int(seconds) / 3600
        let minutes = Int(seconds) / 60 % 60
        return String(format: "%02d:%02d", hours, minutes)
    }
}
