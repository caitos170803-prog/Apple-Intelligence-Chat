//
//  SettingsView.swift
//  Apple Intelligence Chat
//

import SwiftUI

/// Settings that do not contain secrets are stored in UserDefaults.
enum AppSettings {
    @AppStorage("temperature") static var temperature: Double = 0.7
    @AppStorage("systemInstructions") static var systemInstructions: String = "You are a helpful assistant."
}

/// Settings for the OpenAI cloud connection and response behavior.
struct SettingsView: View {
    @Environment(\.dismiss) private var dismiss

    @AppStorage("temperature") private var temperature = AppSettings.temperature
    @AppStorage("systemInstructions") private var systemInstructions = AppSettings.systemInstructions
    @State private var apiKey = ""
    @State private var saveMessage: String?

    var body: some View {
        NavigationStack {
            Form {
                Section("OpenAI Cloud") {
                    SecureField("API key (sk-...)", text: $apiKey)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()

                    HStack {
                        Button("Save key") { saveKey() }
                            .disabled(apiKey.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                        Spacer()
                        Button("Delete key", role: .destructive) {
                            OpenAIKeychain.delete()
                            apiKey = ""
                            saveMessage = "Clave eliminada del dispositivo."
                        }
                    }

                    if let saveMessage {
                        Text(saveMessage)
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }

                    Text("La clave se guarda en el Llavero de este iPhone. El uso de la API se factura aparte de ChatGPT y Codex.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)

                    Link("Crear o administrar clave de API", destination: URL(string: "https://platform.openai.com/api-keys")!)
                }

                Section("Generation") {
                    VStack(alignment: .leading) {
                        Text("Temperature: \(temperature, specifier: "%.2f")")
                        Slider(value: $temperature, in: 0.0...2.0, step: 0.1)
                    }
                    .padding(.vertical, 4)
                }

                Section("System Instructions") {
                    TextEditor(text: $systemInstructions)
                        .frame(minHeight: 100)
                        .font(.body)
                }
            }
            .navigationTitle("Settings")
#if os(iOS)
            .navigationBarTitleDisplayMode(.inline)
#endif
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
            .onAppear { apiKey = OpenAIKeychain.load() ?? "" }
        }
    }

    private func saveKey() {
        let trimmedKey = apiKey.trimmingCharacters(in: .whitespacesAndNewlines)
        guard OpenAIKeychain.save(trimmedKey) else {
            saveMessage = "No se pudo guardar la clave en el Llavero."
            return
        }
        apiKey = trimmedKey
        saveMessage = "Clave guardada en este iPhone."
    }
}

