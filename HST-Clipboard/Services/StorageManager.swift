import Foundation

class StorageManager {
    static let shared = StorageManager()

    private let maxStorageSize: Int = 50 * 1024 * 1024 // 50 MB
    private let fileName = "clipboard_history.json"

    private var fileURL: URL {
        let documentsDirectory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        return documentsDirectory.appendingPathComponent(fileName)
    }

    private init() {}

    // Salvar histórico
    func saveHistory(_ items: [ClipboardItem]) throws {
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        let data = try encoder.encode(items)

        // Verificar tamanho antes de salvar
        if data.count > maxStorageSize {
            throw StorageError.exceededMaxSize
        }

        try data.write(to: fileURL)
    }

    // Carregar histórico
    func loadHistory() -> [ClipboardItem] {
        guard FileManager.default.fileExists(atPath: fileURL.path) else {
            return []
        }

        do {
            let data = try Data(contentsOf: fileURL)
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .iso8601
            let items = try decoder.decode([ClipboardItem].self, from: data)
            return items
        } catch {
            print("Erro ao carregar histórico: \(error)")
            return []
        }
    }

    // Limpar histórico
    func clearHistory() throws {
        if FileManager.default.fileExists(atPath: fileURL.path) {
            try FileManager.default.removeItem(at: fileURL)
        }
    }

    // Obter tamanho atual do arquivo
    func getCurrentStorageSize() -> Int {
        guard FileManager.default.fileExists(atPath: fileURL.path) else {
            return 0
        }

        do {
            let attributes = try FileManager.default.attributesOfItem(atPath: fileURL.path)
            return attributes[.size] as? Int ?? 0
        } catch {
            return 0
        }
    }

    // Verificar se há espaço disponível
    func hasAvailableSpace(for newItemSize: Int) -> Bool {
        let currentSize = getCurrentStorageSize()
        return (currentSize + newItemSize) <= maxStorageSize
    }

    // Formatar tamanho em MB
    func formatStorageSize(_ bytes: Int) -> String {
        let mb = Double(bytes) / (1024.0 * 1024.0)
        return String(format: "%.2f MB", mb)
    }
}

enum StorageError: Error {
    case exceededMaxSize

    var description: String {
        switch self {
        case .exceededMaxSize:
            return "O tamanho do histórico excedeu o limite de 50 MB"
        }
    }
}
