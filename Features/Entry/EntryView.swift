import SwiftUI

struct EntryView: View {
    @State private var gratitude1 = ""
    @State private var gratitude2 = ""
    @State private var gratitude3 = ""
    @State private var saved = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(hex: "121214").ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        headerSection
                        
                        if saved {
                            savedCard
                        } else {
                            entryForm
                        }
                    }
                    .padding(20)
                }
            }
            .navigationTitle("Gratitude")
        }
    }
    
    private var headerSection: some View {
        VStack(spacing: 8) {
            Image(systemName: "sun.max.fill")
                .font(.system(size: 40))
                .foregroundColor(Color(hex: "FBBF24"))
            
            Text("What are you grateful for today?")
                .font(.headline)
                .foregroundColor(.white)
        }
    }
    
    private var entryForm: some View {
        VStack(spacing: 16) {
            GratitudeTextField(placeholder: "1. I am grateful for...", text: $gratitude1)
            GratitudeTextField(placeholder: "2. I am grateful for...", text: $gratitude2)
            GratitudeTextField(placeholder: "3. I am grateful for...", text: $gratitude3)
            
            Button(action: saveEntry) {
                Text("Save")
                    .font(.headline)
                    .foregroundColor(Color(hex: "121214"))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(Color(hex: "FBBF24"))
                    .cornerRadius(12)
            }
            .disabled(gratitude1.isEmpty && gratitude2.isEmpty && gratitude3.isEmpty)
        }
    }
    
    private var savedCard: some View {
        VStack(spacing: 16) {
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 50))
                .foregroundColor(.green)
            
            Text("Saved!")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(.white)
            
            Text("Your gratitude has been recorded.")
                .font(.subheadline)
                .foregroundColor(.gray)
            
            Button(action: { saved = false }) {
                Text("Add More")
                    .font(.headline)
                    .foregroundColor(Color(hex: "FBBF24"))
            }
        }
        .padding(40)
        .background(Color(hex: "1A1D26"))
        .cornerRadius(16)
    }
    
    private func saveEntry() {
        guard !gratitude1.isEmpty || !gratitude2.isEmpty || !gratitude3.isEmpty else { return }
        let entry = GratitudeEntry(
            date: Date(),
            item1: gratitude1,
            item2: gratitude2,
            item3: gratitude3
        )
        StorageService.shared.save(entry)
        saved = true
        gratitude1 = ""
        gratitude2 = ""
        gratitude3 = ""
    }
}

struct GratitudeTextField: View {
    let placeholder: String
    @Binding var text: String
    
    var body: some View {
        ZStack(alignment: .topLeading) {
            if text.isEmpty {
                Text(placeholder)
                    .foregroundColor(.gray)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 16)
            }
            
            TextEditor(text: $text)
                .scrollContentBackground(.hidden)
                .foregroundColor(.white)
                .padding(12)
        }
        .frame(height: 80)
        .background(Color(hex: "1A1D26"))
        .cornerRadius(12)
    }
}

#Preview { EntryView() }
