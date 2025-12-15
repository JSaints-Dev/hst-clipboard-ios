import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = ClipboardHistoryViewModel()
    @State private var showingClearAlert = false
    @Environment(\.scenePhase) var scenePhase

    var body: some View {
        NavigationView {
            ZStack {
                if viewModel.items.isEmpty {
                    emptyStateView
                } else {
                    listView
                }

                if viewModel.showAlert {
                    alertBanner
                }
            }
            .navigationTitle("Histórico")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItemGroup(placement: .navigationBarTrailing) {
                    Menu {
                        Button(role: .destructive) {
                            showingClearAlert = true
                        } label: {
                            Label("Limpar Histórico", systemImage: "trash")
                        }

                        Button(role: .destructive) {
                            exit(0)
                        } label: {
                            Label("Encerrar App", systemImage: "xmark.circle")
                        }
                    } label: {
                        Image(systemName: "ellipsis.circle")
                    }
                }
            }
            .alert("Limpar Histórico", isPresented: $showingClearAlert) {
                Button("Cancelar", role: .cancel) {}
                Button("Limpar", role: .destructive) {
                    viewModel.clearHistory()
                }
            } message: {
                Text("Tem certeza que deseja limpar todo o histórico? Esta ação não pode ser desfeita.")
            }
        }
        .onAppear {
            viewModel.checkClipboardOnLaunch()
            viewModel.startMonitoring()
        }
        .onChange(of: scenePhase) { newPhase in
            switch newPhase {
            case .active:
                viewModel.startMonitoring()
            case .inactive, .background:
                viewModel.stopMonitoring()
            @unknown default:
                break
            }
        }
    }

    // Lista de itens
    private var listView: some View {
        VStack(spacing: 0) {
            // Informação de armazenamento
            HStack {
                Image(systemName: "externaldrive")
                    .foregroundColor(.secondary)
                Text("Armazenamento: \(viewModel.storageSize) / 50.00 MB")
                    .font(.caption)
                    .foregroundColor(.secondary)
                Spacer()
            }
            .padding(.horizontal)
            .padding(.vertical, 8)
            .background(Color(.systemGroupedBackground))

            // Lista
            List {
                ForEach(viewModel.items) { item in
                    ClipboardItemRow(
                        item: item,
                        onCopy: {
                            viewModel.copyItem(item)
                        },
                        onDelete: {
                            viewModel.deleteItem(item)
                        }
                    )
                }
            }
            .listStyle(.plain)
        }
    }

    // Estado vazio
    private var emptyStateView: some View {
        VStack(spacing: 20) {
            Image(systemName: "doc.on.clipboard")
                .font(.system(size: 70))
                .foregroundColor(.gray)

            Text("Nenhum item no histórico")
                .font(.title2)
                .fontWeight(.semibold)

            Text("Copie textos ou imagens para começar")
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding()
    }

    // Banner de alerta
    private var alertBanner: some View {
        VStack {
            Spacer()

            HStack {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundColor(.white)
                Text(viewModel.alertMessage)
                    .foregroundColor(.white)
                    .font(.subheadline)
            }
            .padding()
            .background(Color.green)
            .cornerRadius(10)
            .shadow(radius: 10)
            .padding(.horizontal)
            .padding(.bottom, 20)
        }
        .transition(.move(edge: .bottom))
        .animation(.easeInOut, value: viewModel.showAlert)
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
