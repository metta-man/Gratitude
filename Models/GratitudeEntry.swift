import Foundation

struct GratitudeEntry: Identifiable, Codable {
    let id: UUID
    let date: Date
    let item1: String
    let item2: String
    let item3: String
    
    init(id: UUID = UUID(), date: Date = Date(), item1: String, item2: String, item3: String) {
        self.id = id
        self.date = date
        self.item1 = item1
        self.item2 = item2
        self.item3 = item3
    }
}
