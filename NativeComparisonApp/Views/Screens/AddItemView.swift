import SwiftUI

struct AddItemView: View {
    @EnvironmentObject private var store: ItemStore
    @Environment(\.dismiss) private var dismiss

    @State private var title = ""
    @State private var detail = ""

    private var canSave: Bool {
        !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Název") {
                    TextField("Např. Úkol", text: $title)
                        .textInputAutocapitalization(.sentences)
                }

                Section("Popis") {
                    TextField("Krátký popis", text: $detail, axis: .vertical)
                        .lineLimit(3...6)
                }
            }
            .navigationTitle("Nová položka")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Zrušit") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Uložit") {
                        store.add(title: title, detail: detail)
                        dismiss()
                    }
                    .disabled(!canSave)
                }
            }
        }
    }
}
