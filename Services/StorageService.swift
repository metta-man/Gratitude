import Foundation

final class StorageService {
    static let shared = StorageService()
    private let key = "gratitude_entries"
    
    private init() {}
    
    func save(_ entry: GratitudeEntry) {
        var entries = getAll()
        entries.append(entry)
        if let data = try? JSONEncoder().encode(entries) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
    
    func getAll() -> [GratitudeEntry] {
        guard let data = UserDefaults.standard.data(forKey: key),
              let entries = try? JSONDecoder().decode([GratitudeEntry].self, from: data) else {
            return []
        }
        return entries.sorted { $0.date > $1.date }
    }
}
