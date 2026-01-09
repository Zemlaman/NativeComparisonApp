import SwiftUI

struct ItemDetailView: View {
    @EnvironmentObject private var store: ItemStore
    let item: Item

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(item.title)
                .font(.title2)
                .bold()

            if !item.detail.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                Text(item.detail)
                    .font(.body)
            } else {
                Text("Bez popisu")
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Button(role: .destructive) {
                store.delete(item: item)
            } label: {
                Text("Smazat položku")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
        .navigationTitle("Detail")
        .navigationBarTitleDisplayMode(.inline)
    }
}

