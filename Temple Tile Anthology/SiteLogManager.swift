import Foundation

// ======================================================
// MARK: - 1️⃣ Material Catalog Manager
// ======================================================
class MaterialManager: ObservableObject {
    @Published var entries: [MaterialEntry] = [] {
        didSet { saveData() }
    }
    
    private let storageKey = "MaterialEntries"
    
    init() {
        loadData()
        if entries.isEmpty {
            entries = [
                MaterialEntry(
                    materialName: "Ox Bone",
                    originCountry: "China",
                    compositionType: "Bone",
                    densityLevel: "Heavy",
                    textureDescription: "Smooth, slightly porous under magnification",
                    colorTone: "Cream White",
                    sustainabilityRating: "Low",
                    agingBehavior: "Turns yellow over time",
                    soundWhenTapped: "Sharp click",
                    productionEra: "1920s",
                    collectorNotes: "Classic pre-war tile material with fine engraving response.",
                    storageAdvice: "Avoid sunlight and extreme humidity.",
                    sampleImage: nil,
                    lastUpdated: Date()
                ),
                MaterialEntry(
                    materialName: "Modern Resin",
                    originCountry: "Japan",
                    compositionType: "Resin",
                    densityLevel: "Medium",
                    textureDescription: "Uniform surface, slightly glossy",
                    colorTone: "Pale Ivory",
                    sustainabilityRating: "High",
                    agingBehavior: "Stable color, minimal yellowing",
                    soundWhenTapped: "Muted and soft",
                    productionEra: "2000s",
                    collectorNotes: "Common in modern sets, highly durable substitute.",
                    storageAdvice: "Keep away from direct heat.",
                    sampleImage: nil,
                    lastUpdated: Date()
                )
            ]
        }
    }
    
    func addItem(_ item: MaterialEntry) { entries.append(item) }
    func updateItem(_ item: MaterialEntry) {
        if let index = entries.firstIndex(where: { $0.id == item.id }) { entries[index] = item }
    }
    func deleteItem(at offsets: IndexSet) { entries.remove(atOffsets: offsets) }
    
    private func saveData() {
        if let encoded = try? JSONEncoder().encode(entries) {
            UserDefaults.standard.set(encoded, forKey: storageKey)
        }
    }
    private func loadData() {
        if let saved = UserDefaults.standard.data(forKey: storageKey),
           let decoded = try? JSONDecoder().decode([MaterialEntry].self, from: saved) {
            entries = decoded
        }
    }
}

// ======================================================
// MARK: - 2️⃣ Artisan Profiles Manager
// ======================================================
class ArtisanManager: ObservableObject {
    @Published var entries: [ArtisanEntry] = [] {
        didSet { saveData() }
    }
    
    private let storageKey = "ArtisanEntries"
    
    init() {
        loadData()
        if entries.isEmpty {
            entries = [
                ArtisanEntry(
                    artisanName: "Li Hua",
                    workshopName: "Dragon Tile Studio",
                    region: "Guangdong",
                    yearsOfExperience: "32 years",
                    tileSpecialty: "Bone & Bamboo hybrid sets",
                    toolsUsed: "Hand saw, carving needle, polish stone",
                    notableWorks: "1935 Imperial Mahjong Set restoration",
                    familyTradition: "Fourth-generation craftsman",
                    preservationEfforts: "Uses recycled ivory substitutes",
                    collaborations: "Partnered with Guangzhou Museum of Craft",
                    awards: "National Artisan Award 2018",
                    contactInfo: "lihua@dragonstudio.cn",
                    portraitImage: nil,
                    lastUpdated: Date()
                ),
                ArtisanEntry(
                    artisanName: "Tanaka Ichiro",
                    workshopName: "Kyoto Mahjong Works",
                    region: "Kyoto, Japan",
                    yearsOfExperience: "20 years",
                    tileSpecialty: "Resin carving and finishing",
                    toolsUsed: "Precision engraver, pigment brushes",
                    notableWorks: "Tokyo 2010 Anniversary Set",
                    familyTradition: "Second-generation artisan",
                    preservationEfforts: "Documenting resin engraving techniques",
                    collaborations: "Local craft cooperatives",
                    awards: "Japan Handicraft Award 2020",
                    contactInfo: "tanaka@kyotomjw.jp",
                    portraitImage: nil,
                    lastUpdated: Date()
                )
            ]
        }
    }
    
    func addItem(_ item: ArtisanEntry) { entries.append(item) }
    func updateItem(_ item: ArtisanEntry) {
        if let index = entries.firstIndex(where: { $0.id == item.id }) { entries[index] = item }
    }
    func deleteItem(at offsets: IndexSet) { entries.remove(atOffsets: offsets) }
    
    private func saveData() {
        if let encoded = try? JSONEncoder().encode(entries) {
            UserDefaults.standard.set(encoded, forKey: storageKey)
        }
    }
    private func loadData() {
        if let saved = UserDefaults.standard.data(forKey: storageKey),
           let decoded = try? JSONDecoder().decode([ArtisanEntry].self, from: saved) {
            entries = decoded
        }
    }
}

// ======================================================
// MARK: - 3️⃣ Restoration Log Manager
// ======================================================
class RestorationManager: ObservableObject {
    @Published var entries: [RestorationEntry] = [] {
        didSet { saveData() }
    }
    
    private let storageKey = "RestorationEntries"
    
    init() {
        loadData()
        if entries.isEmpty {
            entries = [
                RestorationEntry(
                    restorationTitle: "Bone Tile Edge Repair",
                    setOrigin: "Shanghai 1930s",
                    restorationDate: "2025-09-10",
                    artisanResponsible: "Chen Ming",
                    techniquesUsed: "Micro sanding, resin sealant",
                    materialsReplaced: "2 bone tiles replaced with ivory substitute",
                    conditionBefore: "Cracks and discoloration",
                    conditionAfter: "Restored shine, uniform tone",
                    timeSpent: "6 days",
                    notes: "Preserved original engravings carefully.",
                    photoBefore: nil,
                    photoAfter: nil,
                    lastUpdated: Date()
                ),
                RestorationEntry(
                    restorationTitle: "Vintage Bamboo Set Polish",
                    setOrigin: "Japan 1950s",
                    restorationDate: "2025-08-20",
                    artisanResponsible: "Tanaka Ichiro",
                    techniquesUsed: "Manual buffing, lacquer finish",
                    materialsReplaced: "None",
                    conditionBefore: "Dull tone, uneven grain",
                    conditionAfter: "Polished smooth and sealed",
                    timeSpent: "3 days",
                    notes: "Restoration completed for private collector.",
                    photoBefore: nil,
                    photoAfter: nil,
                    lastUpdated: Date()
                )
            ]
        }
    }
    
    func addItem(_ item: RestorationEntry) { entries.append(item) }
    func updateItem(_ item: RestorationEntry) {
        if let index = entries.firstIndex(where: { $0.id == item.id }) { entries[index] = item }
    }
    func deleteItem(at offsets: IndexSet) { entries.remove(atOffsets: offsets) }
    
    private func saveData() {
        if let encoded = try? JSONEncoder().encode(entries) {
            UserDefaults.standard.set(encoded, forKey: storageKey)
        }
    }
    private func loadData() {
        if let saved = UserDefaults.standard.data(forKey: storageKey),
           let decoded = try? JSONDecoder().decode([RestorationEntry].self, from: saved) {
            entries = decoded
        }
    }
}

// ======================================================
// MARK: - 4️⃣ Cultural Ledger Manager
// ======================================================
class CulturalManager: ObservableObject {
    @Published var entries: [CulturalEntry] = [] {
        didSet { saveData() }
    }
    
    private let storageKey = "CulturalEntries"
    
    init() {
        loadData()
        if entries.isEmpty {
            entries = [
                CulturalEntry(
                    entryTitle: "Family Mahjong Heirloom",
                    ownerName: "Liang Family",
                    region: "Hong Kong",
                    generationCount: "4th generation",
                    setType: "Bone and Bamboo hybrid set",
                    storyBackground: "Passed down since 1945 after World War II as a symbol of resilience.",
                    symbolicMeaning: "Luck and family unity",
                    culturalContext: "Played every Lunar New Year",
                    inheritedYear: "1945",
                    preservationStatus: "Displayed in glass case",
                    relatedDocuments: "Old photos, handwritten score records",
                    heritageValue: "High sentimental and cultural worth",
                    ledgerImage: nil,
                    lastUpdated: Date()
                ),
                CulturalEntry(
                    entryTitle: "Community Club Mahjong Set",
                    ownerName: "Kowloon Heritage Club",
                    region: "Kowloon, Hong Kong",
                    generationCount: "2nd generation",
                    setType: "Resin engraved tiles",
                    storyBackground: "Used for decades in community gatherings promoting tradition.",
                    symbolicMeaning: "Togetherness and learning",
                    culturalContext: "Monthly club matches since 1978",
                    inheritedYear: "1978",
                    preservationStatus: "Still in use",
                    relatedDocuments: "Event flyers, club journals",
                    heritageValue: "Moderate cultural and social worth",
                    ledgerImage: nil,
                    lastUpdated: Date()
                )
            ]
        }
    }
    
    func addItem(_ item: CulturalEntry) { entries.append(item) }
    func updateItem(_ item: CulturalEntry) {
        if let index = entries.firstIndex(where: { $0.id == item.id }) { entries[index] = item }
    }
    func deleteItem(at offsets: IndexSet) { entries.remove(atOffsets: offsets) }
    
    private func saveData() {
        if let encoded = try? JSONEncoder().encode(entries) {
            UserDefaults.standard.set(encoded, forKey: storageKey)
        }
    }
    private func loadData() {
        if let saved = UserDefaults.standard.data(forKey: storageKey),
           let decoded = try? JSONDecoder().decode([CulturalEntry].self, from: saved) {
            entries = decoded
        }
    }
}
