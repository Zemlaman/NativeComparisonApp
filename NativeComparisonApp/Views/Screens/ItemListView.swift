import SwiftUI

struct ItemListView: View {
    @EnvironmentObject private var store: ItemStore
    @State private var isPresentingAdd = false

    var body: some View {
        NavigationStack {
            Group {
                if store.items.isEmpty {
                    EmptyStateView(onAdd: { isPresentingAdd = true })
                } else {
                    List {
                        ForEach(store.items) { item in
                            NavigationLink {
                                ItemDetailView(item: item)
                            } label: {
                                ItemRowView(item: item)
                            }
                        }
                        .onDelete(perform: store.delete)
                    }
                }
            }
            .navigationTitle("Položky")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        isPresentingAdd = true
                    } label: {
                        Image(systemName: "plus")
                    }
                    .accessibilityLabel("Přidat položku")
                }
            }
            .sheet(isPresented: $isPresentingAdd) {
                AddItemView()
            }
        }
    }
}
