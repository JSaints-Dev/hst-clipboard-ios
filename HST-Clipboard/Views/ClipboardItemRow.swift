import SwiftUI

struct ClipboardItemRow: View {
    let item: ClipboardItem
    let onCopy: () -> Void
    let onDelete: () -> Void

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            // Thumbnail ou ícone
            if item.type == .image, let thumbnail = item.thumbnail {
                Image(uiImage: thumbnail)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 60, height: 60)
                    .cornerRadius(8)
                    .clipped()
            } else {
                Image(systemName: "doc.text")
                    .font(.system(size: 30))
                    .foregroundColor(.blue)
                    .frame(width: 60, height: 60)
                    .background(Color.blue.opacity(0.1))
                    .cornerRadius(8)
            }

            // Conteúdo
            VStack(alignment: .leading, spacing: 4) {
                Text(item.previewText)
                    .font(.body)
                    .lineLimit(2)
                    .foregroundColor(.primary)

                Text(item.formattedDate)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()
        }
        .padding(.vertical, 8)
        .contentShape(Rectangle())
        .onTapGesture {
            onCopy()
        }
        .swipeActions(edge: .trailing, allowsFullSwipe: true) {
            Button(role: .destructive) {
                onDelete()
            } label: {
                Label("Deletar", systemImage: "trash")
            }
        }
        .contextMenu {
            Button {
                onCopy()
            } label: {
                Label("Copiar", systemImage: "doc.on.doc")
            }

            Button(role: .destructive) {
                onDelete()
            } label: {
                Label("Deletar", systemImage: "trash")
            }
        }
    }
}
