import SwiftUI
import FoundationModels
import Foundation
#if os(iOS)
import UIKit
import Speech
import AVFoundation

struct DeviceDiagnosticsView: View {
    @State private var report = ""
    @State private var speaker = AVSpeechSynthesizer()
    var body: some View {
        Form {
            Section("Compatibilidad") {
                Button("Ejecutar diagnóstico") {
                    let recognizer = SFSpeechRecognizer(locale: Locale(identifier: "es-MX"))
                    report = [
                        "iOS: " + UIDevice.current.systemVersion,
                        "RAM física (MiB): " + String(ProcessInfo.processInfo.physicalMemory / 1048576),
                        "Modelo Apple disponible: " + String(SystemLanguageModel.default.isAvailable),
                        "Estado Apple: " + String(describing: SystemLanguageModel.default.availability),
                        "Reconocimiento es-MX disponible: " + String(recognizer?.isAvailable ?? false),
                        "Reconocimiento local es-MX: " + String(recognizer?.supportsOnDeviceRecognition ?? false),
                        "Voz es-MX: " + String(AVSpeechSynthesisVoice(language: "es-MX") != nil),
                        "Modelo alternativo: todavía no instalado"
                    ].joined(separator: "\n")
                }
                Button("Probar voz en español") {
                    speaker.stopSpeaking(at: .immediate)
                    let utterance = AVSpeechUtterance(string: "Hola. Esta es una prueba de voz del asistente.")
                    utterance.voice = AVSpeechSynthesisVoice(language: "es-MX")
                    speaker.speak(utterance)
                }
            }
            if !report.isEmpty {
                Section("Resultados") {
                    Text(report).textSelection(.enabled)
                    ShareLink(item: report)
                }
            }
        }
        .navigationTitle("Diagnóstico")
        .onDisappear { speaker.stopSpeaking(at: .immediate) }
    }
}
#endif
