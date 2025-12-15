#!/usr/bin/swift

import AppKit

// Script para gerar um ícone temporário usando SF Symbols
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

    // Símbolo de clipboard (branco)
    let symbolConfig = NSImage.SymbolConfiguration(pointSize: 600, weight: .medium)
    if let symbol = NSImage(systemSymbolName: "doc.on.clipboard", accessibilityDescription: nil)?.withSymbolConfiguration(symbolConfig) {
        let symbolSize = symbol.size
        let x = (size.width - symbolSize.width) / 2
        let y = (size.height - symbolSize.height) / 2

        // Desenhar com cor branca
        let rect = NSRect(x: x, y: y, width: symbolSize.width, height: symbolSize.height)
        symbol.draw(in: rect, from: .zero, operation: .sourceOver, fraction: 1.0)
    }

    image.unlockFocus()

    // Salvar como PNG
    if let tiffData = image.tiffRepresentation,
       let bitmapImage = NSBitmapImageRep(data: tiffData),
       let pngData = bitmapImage.representation(using: .png, properties: [:]) {
        let fileURL = URL(fileURLWithPath: "/Users/jeanjorgedesaintesarles/Development/projects/HST-Clipboard/AppIcon.png")
        try? pngData.write(to: fileURL)
        print("✅ Ícone criado em: \(fileURL.path)")
    }
}

createAppIcon()
