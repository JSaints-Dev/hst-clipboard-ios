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

## Como Abrir o Projeto no Xcode

Como este projeto foi criado sem o arquivo `.xcodeproj` completo, você precisará criar um novo projeto Xcode e importar os arquivos:

### Passo 1: Criar Novo Projeto no Xcode

1. Abra o Xcode
2. Selecione **File > New > Project**
3. Escolha **iOS > App**
4. Configure o projeto:
   - **Product Name**: HST-Clipboard
   - **Team**: Selecione seu time de desenvolvimento
   - **Organization Identifier**: com.seudominio (use seu próprio)
   - **Interface**: SwiftUI
   - **Language**: Swift
   - **Storage**: None
5. Salve o projeto em uma pasta temporária

### Passo 2: Substituir os Arquivos

1. Delete todos os arquivos Swift que o Xcode criou (exceto o arquivo do app principal)
2. Copie todos os arquivos da pasta `HST-Clipboard/` deste repositório para o projeto Xcode
3. No Xcode, clique com botão direito na pasta do projeto > **Add Files to "HST-Clipboard"**
4. Selecione todos os arquivos Swift e adicione ao projeto
5. Substitua o `Info.plist` pelo fornecido neste repositório

### Passo 3: Configurar o Projeto

1. Selecione o projeto no navegador (ícone azul no topo)
2. Na aba **Signing & Capabilities**:
   - Selecione seu **Team**
   - O Xcode criará automaticamente o **Bundle Identifier**
3. Em **Deployment Info**:
   - **Deployment Target**: iOS 15.0
   - **Supported Destinations**: iPhone, iPad

### Passo 4: Executar no Simulador ou Dispositivo

1. Selecione um simulador iOS ou seu dispositivo físico
2. Pressione **Cmd + R** ou clique no botão Play
3. O app será compilado e executado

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

## Publicar na App Store

### Preparação

1. Configure um **App Icon** nas Assets
2. Configure **Screenshots** do app funcionando
3. Crie uma conta no **Apple Developer Program** (99 USD/ano)
4. Configure **App Store Connect**

### Steps para Publicação

1. No Xcode, selecione **Product > Archive**
2. Após o archive, clique em **Distribute App**
3. Selecione **App Store Connect**
4. Siga o assistente de upload
5. No App Store Connect, preencha todas as informações necessárias
6. Submeta para revisão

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
