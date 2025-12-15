# HST Clipboard - Gerenciador de Histórico de Área de Transferência para iOS

App nativo para iOS que armazena o histórico da área de transferência (clipboard), permitindo acessar textos e imagens copiados anteriormente.

## Funcionalidades

- Armazena histórico de textos e imagens copiados
- Limite de armazenamento de 50 MB
- Exibe lista ordenada por último uso
- Visualização de preview de textos e miniaturas de imagens
- Data e hora de última utilização
- Copiar qualquer item do histórico de volta para o clipboard
- Deletar itens individuais
- Limpar todo o histórico
- Monitoramento em tempo real do clipboard (quando app está ativo)

## Requisitos

- iOS 15.0 ou superior
- Xcode 14.0 ou superior
- Swift 5.7 ou superior

## Como Usar o App

### Primeira Execução

1. Ao abrir o app pela primeira vez, ele verificará se há algo no clipboard
2. Se houver, será adicionado ao histórico automaticamente

### Adicionar Itens ao Histórico

1. Mantenha o app aberto em primeiro plano
2. Copie textos ou imagens de outros apps
3. O app detectará automaticamente e adicionará ao histórico

**Importante**: Devido às restrições de privacidade do iOS, o app só monitora o clipboard quando está ativo/aberto.

### Copiar Item do Histórico

- Toque em qualquer item da lista para copiá-lo para o clipboard
- Ou pressione e segure para ver opções no menu de contexto
- Deslize para a esquerda para deletar

### Limpar Histórico

1. Toque no ícone de menu (três pontos) no canto superior direito
2. Selecione "Limpar Histórico"
3. Confirme a ação

### Encerrar o App

1. Toque no ícone de menu (três pontos)
2. Selecione "Encerrar App"

## Estrutura do Projeto

```
HST-Clipboard/
├── Models/
│   └── ClipboardItem.swift          # Modelo de dados do item
├── Services/
│   ├── ClipboardManager.swift       # Gerencia clipboard do iOS
│   └── StorageManager.swift         # Gerencia persistência
├── ViewModels/
│   └── ClipboardHistoryViewModel.swift  # Lógica de negócio
├── Views/
│   ├── ContentView.swift            # View principal
│   └── ClipboardItemRow.swift       # Componente de linha
├── HST_ClipboardApp.swift           # Entry point do app
└── Info.plist                       # Configurações do app
```

## Limitações Conhecidas

### Monitoramento em Background

O iOS não permite que apps monitorem o clipboard em background por questões de privacidade. Isso significa:

- O app só detecta novos itens quando está **ativo/aberto**
- Se você copiar algo com o app fechado, só será adicionado ao histórico quando você abrir o app novamente

### Possíveis Soluções Futuras

1. **Extensões de Teclado**: Criar um teclado customizado que tenha acesso ao histórico
2. **Widget**: Criar um widget que mostre itens recentes
3. **App Clips**: Pequenos clipes do app que podem ser acessados rapidamente

## Contribuindo

Este é um projeto pessoal, mas sugestões são bem-vindas! Abra uma issue ou pull request.

## Licença

Projeto pessoal para uso próprio. Você pode usar, modificar e distribuir conforme necessário.

## Contato

Para dúvidas ou sugestões sobre o projeto, abra uma issue no repositório.

## Changelog

### v1.0.0 - Versão Inicial

- Histórico de textos e imagens
- Limite de 50 MB
- Ordenação por último uso
- Preview de conteúdo
- Funcionalidades de copiar e deletar
