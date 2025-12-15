import Foundation
import Combine
import SwiftUI

class ClipboardHistoryViewModel: ObservableObject {
    @Published var items: [ClipboardItem] = []
    @Published var storageSize: String = "0 MB"
    @Published var showAlert: Bool = false
    @Published var alertMessage: String = ""

    private let clipboardManager = ClipboardManager.shared
    private let storageManager = StorageManager.shared
    private var cancellables = Set<AnyCancellable>()

    init() {
        loadHistory()
        updateStorageSize()
    }

    // Carregar histórico salvo
    func loadHistory() {
        items = storageManager.loadHistory()
        sortItemsByLastUsed()
    }

    // Iniciar monitoramento do clipboard
    func startMonitoring() {
        clipboardManager.startMonitoring { [weak self] newItem in
            guard let self = self, let item = newItem else { return }

            DispatchQueue.main.async {
                self.addItem(item)
            }
        }
    }

    // Parar monitoramento
    func stopMonitoring() {
        clipboardManager.stopMonitoring()
    }

    // Adicionar novo item ao histórico
    private func addItem(_ newItem: ClipboardItem) {
        // Verificar se já existe item idêntico
        if let existingIndex = items.firstIndex(where: { item in
            if item.type == .text && newItem.type == .text {
                return item.textContent == newItem.textContent
            } else if item.type == .image && newItem.type == .image {
                return item.imageData == newItem.imageData
            }
            return false
        }) {
            // Atualizar data do item existente
            var updatedItem = items[existingIndex]
            updatedItem.lastUsedDate = Date()
            items[existingIndex] = updatedItem
        } else {
            // Verificar se há espaço disponível
            if !storageManager.hasAvailableSpace(for: newItem.sizeInBytes) {
                // Remover itens mais antigos até ter espaço
                removeOldestItemsToMakeSpace(for: newItem.sizeInBytes)
            }

            // Adicionar novo item
            items.insert(newItem, at: 0)
        }

        sortItemsByLastUsed()
        saveHistory()
        updateStorageSize()
    }

    // Remover itens mais antigos para liberar espaço
    private func removeOldestItemsToMakeSpace(for newItemSize: Int) {
        while !storageManager.hasAvailableSpace(for: newItemSize) && !items.isEmpty {
            items.removeLast()
        }
    }

    // Copiar item para clipboard
    func copyItem(_ item: ClipboardItem) {
        clipboardManager.copyToClipboard(item: item)

        // Atualizar data de último uso
        if let index = items.firstIndex(where: { $0.id == item.id }) {
            var updatedItem = items[index]
            updatedItem.lastUsedDate = Date()
            items[index] = updatedItem

            sortItemsByLastUsed()
            saveHistory()
        }

        showTemporaryAlert(message: "Copiado para área de transferência!")
    }

    // Deletar item
    func deleteItem(_ item: ClipboardItem) {
        items.removeAll { $0.id == item.id }
        saveHistory()
        updateStorageSize()
    }

    // Limpar todo o histórico
    func clearHistory() {
        items.removeAll()
        do {
            try storageManager.clearHistory()
            updateStorageSize()
            showTemporaryAlert(message: "Histórico limpo com sucesso!")
        } catch {
            showTemporaryAlert(message: "Erro ao limpar histórico: \(error.localizedDescription)")
        }
    }

    // Salvar histórico
    private func saveHistory() {
        do {
            try storageManager.saveHistory(items)
        } catch let error as StorageError {
            showTemporaryAlert(message: error.description)
        } catch {
            showTemporaryAlert(message: "Erro ao salvar histórico: \(error.localizedDescription)")
        }
    }

    // Ordenar por último uso
    private func sortItemsByLastUsed() {
        items.sort { $0.lastUsedDate > $1.lastUsedDate }
    }

    // Atualizar tamanho do armazenamento
    private func updateStorageSize() {
        let size = storageManager.getCurrentStorageSize()
        storageSize = storageManager.formatStorageSize(size)
    }

    // Mostrar alerta temporário
    private func showTemporaryAlert(message: String) {
        alertMessage = message
        showAlert = true

        DispatchQueue.main.asyncAfter(deadline: .now() + 2) { [weak self] in
            self?.showAlert = false
        }
    }

    // Verificar clipboard ao abrir o app
    func checkClipboardOnLaunch() {
        if let currentItem = clipboardManager.readCurrentClipboard() {
            addItem(currentItem)
        }
    }
}
