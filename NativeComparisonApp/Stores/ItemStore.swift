import Foundation
import Combine
import SwiftUI

@MainActor
final class ItemStore: ObservableObject {
    @Published private(set) var items: [Item] = []

    func add(title: String, detail: String) {
        let trimmedTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedDetail = detail.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !trimmedTitle.isEmpty else { return }

        let newItem = Item(title: trimmedTitle, detail: trimmedDetail, createdAt: Date())
        items.insert(newItem, at: 0)
    }

    func delete(at offsets: IndexSet) {
        items.remove(atOffsets: offsets)
    }

    func delete(item: Item) {
        items.removeAll { $0.id == item.id }
    }
}



