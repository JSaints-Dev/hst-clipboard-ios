import Foundation
import UIKit

enum ClipboardItemType: Codable {
    case text
    case image
}

struct ClipboardItem: Identifiable, Codable {
    let id: UUID
    let type: ClipboardItemType
    let textContent: String?
    let imageData: Data?
    var lastUsedDate: Date
    let createdDate: Date

    init(id: UUID = UUID(), type: ClipboardItemType, textContent: String? = nil, imageData: Data? = nil, lastUsedDate: Date = Date(), createdDate: Date = Date()) {
        self.id = id
        self.type = type
        self.textContent = textContent
        self.imageData = imageData
        self.lastUsedDate = lastUsedDate
        self.createdDate = createdDate
    }

    // Preview text para exibição na lista
    var previewText: String {
        switch type {
        case .text:
            guard let text = textContent else { return "" }
            let preview = text.replacingOccurrences(of: "\n", with: " ")
            return preview.count > 100 ? String(preview.prefix(100)) + "..." : preview
        case .image:
            return "Imagem"
        }
    }

    // Thumbnail da imagem
    var thumbnail: UIImage? {
        guard type == .image, let data = imageData else { return nil }
        return UIImage(data: data)
    }

    // Tamanho em bytes
    var sizeInBytes: Int {
        var size = 0
        if let textData = textContent?.data(using: .utf8) {
            size += textData.count
        }
        if let imgData = imageData {
            size += imgData.count
        }
        return size
    }

    // Formatar data para exibição
    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        formatter.timeStyle = .short
        formatter.locale = Locale(identifier: "pt_BR")
        return formatter.string(from: lastUsedDate)
    }
}
