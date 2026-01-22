import SwiftUI

struct ContentView: View {

    @StateObject private var siteLogManager = SiteLogManager()
    @StateObject private var ceremonialManager = CeremonialNoteManager()
    @StateObject private var tileBlessingManager = TileBlessingManager()
    @StateObject private var soundManager = SoundArchiveManager()

    var body: some View {
        TabView {

            // 1️⃣ Site Log
            SiteLogListView(manager: siteLogManager)
                .tabItem {
                    Image(systemName: "building.columns.fill")
                    Text("Site Log")
                }

            // 2️⃣ Ceremonial Notes
            CeremonialNotesListView(manager: ceremonialManager)
                .tabItem {
                    Image(systemName: "sparkles")
                    Text("Ceremonies")
                }

            // 3️⃣ Tile Blessings
            TileBlessingListView(manager: tileBlessingManager)
                .tabItem {
                    Image(systemName: "square.grid.3x3.fill")
                    Text("Blessings")
                }

            // 4️⃣ Sound Archive
            SoundArchiveListView(manager: soundManager)
                .tabItem {
                    Image(systemName: "waveform")
                    Text("Sounds")
                }
        }
        .accentColor(Color(hex: "#C08552"))  // warm ritual-themed tone
    }
}

// MARK: - HEX Color Helper
extension Color {
    init(hex: String) {
        let scanner = Scanner(string: hex)
        _ = scanner.scanString("#")

        var rgb: UInt64 = 0
        scanner.scanHexInt64(&rgb)

        let r = Double((rgb >> 16) & 0xFF) / 255
        let g = Double((rgb >> 8) & 0xFF) / 255
        let b = Double(rgb & 0xFF) / 255

        self.init(red: r, green: g, blue: b)
    }
}
