import SwiftUI

struct HistoryView: View {
    @State private var entries: [GratitudeEntry] = []
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(hex: "121214").ignoresSafeArea()
                
                if entries.isEmpty {
                    emptyState
                } else {
                    entriesList
                }
            }
            .navigationTitle("History")
            .onAppear { loadEntries() }
        }
    }
    
    private var emptyState: some View {
        VStack(spacing: 16) {
            Image(systemName: "tray")
                .font(.system(size: 50))
                .foregroundColor(.gray)
            
            Text("No entries yet")
                .font(.headline)
                .foregroundColor(.white)
            
            Text("Start recording what you're grateful for!")
                .font(.subheadline)
                .foregroundColor(.gray)
        }
    }
    
    private var entriesList: some View {
        ScrollView {
            VStack(spacing: 12) {
                // Stats
                HStack(spacing: 12) {
                    StatCard(title: "Total", value: "\(entries.count)", icon: "star.fill", color: Color(hex: "FBBF24"))
                    StatCard(title: "Streak", value: "\(streak)", icon: "flame.fill", color: .orange)
                    StatCard(title: "This Week", value: "\(thisWeek)", icon: "calendar", color: Color(hex: "2DD4BF"))
                }
                .padding(.horizontal, 4)
                
                ForEach(entries) { entry in
                    EntryRow(entry: entry)
                }
            }
            .padding(20)
        }
    }
    
    private var streak: Int {
        // Calculate streak
        0
    }
    
    private var thisWeek: Int {
        let calendar = Calendar.current
        let weekAgo = calendar.date(byAdding: .day, value: -7, to: Date())!
        return entries.filter { $0.date > weekAgo }.count
    }
    
    private func loadEntries() {
        entries = StorageService.shared.getAll().reversed()
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 6) {
            Image(systemName: icon).foregroundColor(color)
            Text(value).font(.title3).fontWeight(.bold).foregroundColor(.white)
            Text(title).font(.caption).foregroundColor(.gray)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
        .background(Color(hex: "1A1D26"))
        .cornerRadius(12)
    }
}

struct EntryRow: View {
    let entry: GratitudeEntry
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(formattedDate)
                .font(.caption)
                .foregroundColor(Color(hex: "FBBF24"))
            
            if !entry.item1.isEmpty {
                Text("• \(entry.item1)").foregroundColor(.white).font(.subheadline)
            }
            if !entry.item2.isEmpty {
                Text("• \(entry.item2)").foregroundColor(.white).font(.subheadline)
            }
            if !entry.item3.isEmpty {
                Text("• \(entry.item3)").foregroundColor(.white).font(.subheadline)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(Color(hex: "1A1D26"))
        .cornerRadius(12)
    }
    
    private var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: entry.date)
    }
}

#Preview { HistoryView() }
