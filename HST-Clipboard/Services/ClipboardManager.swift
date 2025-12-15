import Foundation
import UIKit

class ClipboardManager {
    static let shared = ClipboardManager()

    private let pasteboard = UIPasteboard.general
    private var lastChangeCount: Int = 0
    private var monitoringTimer: Timer?

    private init() {
        lastChangeCount = pasteboard.changeCount
    }

    // Iniciar monitoramento do clipboard
    func startMonitoring(callback: @escaping (ClipboardItem?) -> Void) {
        // Atualizar a cada 0.5 segundos quando o app está ativo
        monitoringTimer = Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { [weak self] _ in
            self?.checkForChanges(callback: callback)
        }
    }

    // Parar monitoramento
    func stopMonitoring() {
        monitoringTimer?.invalidate()
        monitoringTimer = nil
    }

    // Verificar se houve mudanças no clipboard
    private func checkForChanges(callback: (ClipboardItem?) -> Void) {
        guard pasteboard.changeCount != lastChangeCount else { return }

        lastChangeCount = pasteboard.changeCount

        if let newItem = readCurrentClipboard() {
            callback(newItem)
        }
    }

    // Ler conteúdo atual do clipboard
    func readCurrentClipboard() -> ClipboardItem? {
        // Verificar se há imagem
        if let image = pasteboard.image,
           let imageData = image.jpegData(compressionQuality: 0.8) {
            return ClipboardItem(
                type: .image,
                imageData: imageData
            )
        }

        // Verificar se há texto
        if let text = pasteboard.string, !text.isEmpty {
            return ClipboardItem(
                type: .text,
                textContent: text
            )
        }

        return nil
    }

    // Copiar item para o clipboard
    func copyToClipboard(item: ClipboardItem) {
        switch item.type {
        case .text:
            if let text = item.textContent {
                pasteboard.string = text
            }
        case .image:
            if let imageData = item.imageData,
               let image = UIImage(data: imageData) {
                pasteboard.image = image
            }
        }

        // Atualizar o contador para evitar detectar como novo item
        lastChangeCount = pasteboard.changeCount
    }

    // Limpar clipboard
    func clearClipboard() {
        pasteboard.items = []
        lastChangeCount = pasteboard.changeCount
    }

    // Verificar se o clipboard tem conteúdo
    func hasContent() -> Bool {
        return pasteboard.hasStrings || pasteboard.hasImages
    }
}
