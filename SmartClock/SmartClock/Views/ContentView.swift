import SwiftUI

struct ContentView: View {
    @StateObject private var appTimeManager = AppTimeManager()
    @State private var showingAddApp = false
    
    var body: some View {
        NavigationView {
            List {
                Section(header: Text("Apps Monitorados")) {
                    ForEach(appTimeManager.monitoredApps) { app in
                        AppRowView(app: app)
                            .swipeActions {
                                Button(role: .destructive) {
                                    if let index = appTimeManager.monitoredApps.firstIndex(where: { $app.id == $0.id }) {
                                        appTimeManager.removeApp(at: IndexSet(integer: index))
                                    }
                                } label: {
                                    Label("Deletar", systemImage: "trash")
                                }
                            }
                    }
                }
            }
            .navigationTitle("SmartClock")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showingAddApp = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddApp) {
                AddAppView(appTimeManager: appTimeManager)
            }
        }
    }
}
