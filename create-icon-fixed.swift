#!/usr/bin/swift

import AppKit

// Script para gerar ícone no tamanho correto: 1024x1024
func createAppIcon() {
    let size = NSSize(width: 1024, height: 1024)
    let image = NSImage(size: size)

    image.lockFocus()

    // Fundo gradiente azul
    let gradient = NSGradient(colors: [
        NSColor(red: 0.0, green: 0.48, blue: 1.0, alpha: 1.0),  // Azul claro
        NSColor(red: 0.0, green: 0.35, blue: 0.85, alpha: 1.0)  // Azul escuro
    ])
    gradient?.draw(in: NSRect(origin: .zero, size: size), angle: 135)

    // Símbolo de clipboard (preto)
    let symbolConfig = NSImage.SymbolConfiguration(pointSize: 512, weight: .medium)
    if let symbol = NSImage(systemSymbolName: "doc.on.clipboard", accessibilityDescription: nil)?.withSymbolConfiguration(symbolConfig) {
        let symbolSize = CGSize(width: 512, height: 512)
        let x = (size.width - symbolSize.width) / 2
        let y = (size.height - symbolSize.height) / 2

        let rect = NSRect(x: x, y: y, width: symbolSize.width, height: symbolSize.height)
        symbol.draw(in: rect)
    }

    image.unlockFocus()

    // Salvar como PNG 1024x1024
    if let tiffData = image.tiffRepresentation,
       let bitmapImage = NSBitmapImageRep(data: tiffData),
       let resizedImage = bitmapImage.resizing(to: NSSize(width: 1024, height: 1024)),
       let pngData = resizedImage.representation(using: .png, properties: [:]) {

        let baseDir = "/Users/jeanjorgedesaintesarles/Development/projects/HST-Clipboard/HST-Clipboard/Assets.xcassets/AppIcon.appiconset"

        // Salvar 3 versões (normal, dark, tinted)
        let files = [
            "\(baseDir)/AppIcon-1024.png",
            "\(baseDir)/AppIcon-1024 1.png",
            "\(baseDir)/AppIcon-1024 2.png"
        ]

        for file in files {
            let fileURL = URL(fileURLWithPath: file)
            try? pngData.write(to: fileURL)
            print("✅ Criado: \(file)")
        }
    }
}

extension NSBitmapImageRep {
    func resizing(to size: NSSize) -> NSBitmapImageRep? {
        guard let bitmapData = tiffRepresentation,
              let image = NSImage(data: bitmapData) else { return nil }

        let newImage = NSImage(size: size)
        newImage.lockFocus()
        image.draw(in: NSRect(origin: .zero, size: size))
        newImage.unlockFocus()

        guard let tiffData = newImage.tiffRepresentation,
              let bitmap = NSBitmapImageRep(data: tiffData) else { return nil }

        return bitmap
    }
}

createAppIcon()
