import SwiftUI

struct AddAppView: View {
    @Environment(\.presentationMode) var presentationMode
    @ObservedObject var appTimeManager: AppTimeManager
    
    @State private var appName: String = ""
    @State private var hoursLimit: Double = 2.0
    @State private var blockHours: Double = 24.0
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Informações do App")) {
                    TextField("Nome do App", text: $appName)
                }
                
                Section(header: Text("Configurações de Tempo")) {
                    VStack {
                        Text("Limite Diário: \(Int(hoursLimit)) horas")
                        Slider(value: $hoursLimit, in: 0.5...12, step: 0.5)
                    }
                    
                    VStack {
                        Text("Período de Bloqueio: \(Int(blockHours)) horas")
                        Slider(value: $blockHours, in: 1...72, step: 1)
                    }
                }
                
                Section {
                    Button("Adicionar App") {
                        addApp()
                    }
                    .disabled(appName.isEmpty)
                }
            }
            .navigationTitle("Novo App")
            .navigationBarItems(trailing: Button("Cancelar") {
                presentationMode.wrappedValue.dismiss()
            })
        }
    }
    
    private func addApp() {
        let newApp = MonitoredApp(
            name: appName,
            dailyTimeLimit: hoursLimit * 3600,
            blockDuration: blockHours * 3600
        )
        appTimeManager.addApp(newApp)
        presentationMode.wrappedValue.dismiss()
    }
}
