import Foundation

// ======================================================
// MARK: - 1️⃣ Material Catalog
// ======================================================
struct MaterialEntry: Identifiable, Codable, Equatable {
    var id = UUID()
    var materialName: String              // “Ox Bone”, “Resin”, “Bamboo”
    var originCountry: String             // “China”, “Japan”
    var compositionType: String           // Bone, Resin, Bamboo, Ivory substitute
    var densityLevel: String              // “Light”, “Medium”, “Heavy”
    var textureDescription: String        // “Smooth polished”, “Matte grainy”
    var colorTone: String                 // “Cream White”, “Amber”, “Ivory”
    var sustainabilityRating: String      // “High”, “Moderate”, “Low”
    var agingBehavior: String             // “Turns yellow with age”, “Remains stable”
    var soundWhenTapped: String           // “Sharp”, “Dull”, “Hollow”
    var productionEra: String             // “1920s”, “Modern”
    var collectorNotes: String            // Personal notes or origin hints
    var storageAdvice: String             // Humidity, temperature notes
    var sampleImage: Data?                // Optional photo of material
    var lastUpdated: Date
}

// ======================================================
// MARK: - 2️⃣ Artisan Profiles
// ======================================================
struct ArtisanEntry: Identifiable, Codable, Equatable {
    var id = UUID()
    var artisanName: String               // “Li Hua”, “Tanaka Ichiro”
    var workshopName: String              // “Dragon Tile Studio”
    var region: String                    // “Guangdong”, “Kyoto”
    var yearsOfExperience: String         // “25 years”
    var tileSpecialty: String             // “Bone tiles”, “Hand-carved bamboo sets”
    var toolsUsed: String                 // “Carving knife, polishing stone”
    var notableWorks: String              // “Emperor’s 1938 Mahjong Set”
    var familyTradition: String           // “Third-generation craftsman”
    var preservationEfforts: String       // “Uses eco substitutes”, “Archives patterns”
    var collaborations: String            // “Worked with heritage museums”
    var awards: String                    // “National Craft Award 2015”
    var contactInfo: String               // Email or workshop link
    var portraitImage: Data?              // Optional artisan photo
    var lastUpdated: Date
}

// ======================================================
// MARK: - 3️⃣ Restoration Log
// ======================================================
struct RestorationEntry: Identifiable, Codable, Equatable {
    var id = UUID()
    var restorationTitle: String          // “1940 Bone Tile Repair”
    var setOrigin: String                 // “Shanghai export set”
    var restorationDate: String           // “2025-10-07”
    var artisanResponsible: String        // “Chen Ming”
    var techniquesUsed: String            // “Micro-polish, adhesive resin”
    var materialsReplaced: String         // “2 tiles replaced with resin replicas”
    var conditionBefore: String           // “Cracked, discolored edges”
    var conditionAfter: String            // “Restored finish, sound improved”
    var timeSpent: String                 // “5 days”
    var notes: String                     // Special considerations
    var photoBefore: Data?                // Image before restoration
    var photoAfter: Data?                 // Image after restoration
    var lastUpdated: Date
}

// ======================================================
// MARK: - 4️⃣ Cultural Ledger
// ======================================================
struct CulturalEntry: Identifiable, Codable, Equatable {
    var id = UUID()
    var entryTitle: String                // “Family Mahjong Set Story”
    var ownerName: String                 // “Liang Family”
    var region: String                    // “Hong Kong”
    var generationCount: String           // “4th generation”
    var setType: String                   // “Bone & Bamboo hybrid set”
    var storyBackground: String           // Historical or emotional story
    var symbolicMeaning: String           // “Luck, unity, family gathering”
    var culturalContext: String           // “Played during Lunar New Year”
    var inheritedYear: String             // “1948”
    var preservationStatus: String        // “Displayed, Stored, In Use”
    var relatedDocuments: String          // “Family records, old photos”
    var heritageValue: String             // “High sentimental and historical worth”
    var ledgerImage: Data?                // Optional image of the set or family
    var lastUpdated: Date
}
