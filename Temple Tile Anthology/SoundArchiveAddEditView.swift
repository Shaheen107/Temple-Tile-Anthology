import SwiftUI
import PhotosUI

struct MaterialAddEditView: View {
    @Environment(\.dismiss) private var dismiss
    var onSave: (MaterialEntry) -> Void
    @State var model: MaterialEntry
    @State private var selectedPhoto: PhotosPickerItem?

    var body: some View {
        NavigationStack {
            Form {
                Section("Material Info") {
                    TextField("Material Name", text: $model.materialName)
                    TextField("Origin Country", text: $model.originCountry)
                    TextField("Composition Type", text: $model.compositionType)
                    TextField("Density Level", text: $model.densityLevel)
                    TextField("Texture Description", text: $model.textureDescription, axis: .vertical)
                    TextField("Color Tone", text: $model.colorTone)
                    TextField("Sustainability Rating", text: $model.sustainabilityRating)
                    TextField("Aging Behavior", text: $model.agingBehavior)
                    TextField("Sound When Tapped", text: $model.soundWhenTapped)
                }

                Section("History & Storage") {
                    TextField("Production Era", text: $model.productionEra)
                    TextField("Collector Notes", text: $model.collectorNotes, axis: .vertical)
                    TextField("Storage Advice", text: $model.storageAdvice, axis: .vertical)
                }

                Section("Sample Image") {
                    if let data = model.sampleImage,
                       let uiImage = UIImage(data: data) {
                        Image(uiImage: uiImage)
                            .resizable().scaledToFit().frame(height: 140)
                    }

                    PhotosPicker("Add Image", selection: $selectedPhoto, matching: .images)
                        .onChange(of: selectedPhoto) { new in
                            Task {
                                if let data = try? await new?.loadTransferable(type: Data.self) {
                                    model.sampleImage = data
                                }
                            }
                        }
                }
            }
            .navigationTitle("Material Entry")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        model.lastUpdated = Date()
                        onSave(model)
                        dismiss()
                    }.disabled(model.materialName.isEmpty)
                }
            }
        }
    }
}

struct ArtisanAddEditView: View {
    @Environment(\.dismiss) private var dismiss
    var onSave: (ArtisanEntry) -> Void
    @State var model: ArtisanEntry
    @State private var selectedPhoto: PhotosPickerItem?

    var body: some View {
        NavigationStack {
            Form {
                Section("Artisan Info") {
                    TextField("Artisan Name", text: $model.artisanName)
                    TextField("Workshop Name", text: $model.workshopName)
                    TextField("Region", text: $model.region)
                    TextField("Years of Experience", text: $model.yearsOfExperience)
                    TextField("Tile Specialty", text: $model.tileSpecialty)
                    TextField("Tools Used", text: $model.toolsUsed)
                }

                Section("Achievements") {
                    TextField("Notable Works", text: $model.notableWorks, axis: .vertical)
                    TextField("Family Tradition", text: $model.familyTradition)
                    TextField("Preservation Efforts", text: $model.preservationEfforts, axis: .vertical)
                    TextField("Collaborations", text: $model.collaborations)
                    TextField("Awards", text: $model.awards)
                    TextField("Contact Info", text: $model.contactInfo)
                }

                Section("Portrait Image") {
                    if let data = model.portraitImage,
                       let uiImage = UIImage(data: data) {
                        Image(uiImage: uiImage)
                            .resizable().scaledToFit().frame(height: 140)
                    }

                    PhotosPicker("Add Portrait", selection: $selectedPhoto, matching: .images)
                        .onChange(of: selectedPhoto) { new in
                            Task {
                                if let data = try? await new?.loadTransferable(type: Data.self) {
                                    model.portraitImage = data
                                }
                            }
                        }
                }
            }
            .navigationTitle("Artisan Profile")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        model.lastUpdated = Date()
                        onSave(model)
                        dismiss()
                    }.disabled(model.artisanName.isEmpty)
                }
            }
        }
    }
}


struct RestorationAddEditView: View {
    @Environment(\.dismiss) private var dismiss
    var onSave: (RestorationEntry) -> Void
    @State var model: RestorationEntry
    @State private var selectedBefore: PhotosPickerItem?
    @State private var selectedAfter: PhotosPickerItem?

    var body: some View {
        NavigationStack {
            Form {
                Section("Restoration Info") {
                    TextField("Title", text: $model.restorationTitle)
                    TextField("Set Origin", text: $model.setOrigin)
                    TextField("Date", text: $model.restorationDate)
                    TextField("Artisan Responsible", text: $model.artisanResponsible)
                }

                Section("Techniques") {
                    TextField("Techniques Used", text: $model.techniquesUsed)
                    TextField("Materials Replaced", text: $model.materialsReplaced)
                    TextField("Condition Before", text: $model.conditionBefore, axis: .vertical)
                    TextField("Condition After", text: $model.conditionAfter, axis: .vertical)
                    TextField("Time Spent", text: $model.timeSpent)
                    TextField("Notes", text: $model.notes, axis: .vertical)
                }

                Section("Photos") {
                    VStack(alignment: .leading) {
                        Text("Before Restoration").font(.caption)
                        if let data = model.photoBefore,
                           let uiImage = UIImage(data: data) {
                            Image(uiImage: uiImage)
                                .resizable().scaledToFit().frame(height: 120)
                        }
                        PhotosPicker("Add Before Photo", selection: $selectedBefore, matching: .images)
                            .onChange(of: selectedBefore) { new in
                                Task {
                                    if let data = try? await new?.loadTransferable(type: Data.self) {
                                        model.photoBefore = data
                                    }
                                }
                            }
                    }

                    VStack(alignment: .leading) {
                        Text("After Restoration").font(.caption)
                        if let data = model.photoAfter,
                           let uiImage = UIImage(data: data) {
                            Image(uiImage: uiImage)
                                .resizable().scaledToFit().frame(height: 120)
                        }
                        PhotosPicker("Add After Photo", selection: $selectedAfter, matching: .images)
                            .onChange(of: selectedAfter) { new in
                                Task {
                                    if let data = try? await new?.loadTransferable(type: Data.self) {
                                        model.photoAfter = data
                                    }
                                }
                            }
                    }
                }
            }
            .navigationTitle("Restoration Log")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        model.lastUpdated = Date()
                        onSave(model)
                        dismiss()
                    }.disabled(model.restorationTitle.isEmpty)
                }
            }
        }
    }
}


struct CulturalAddEditView: View {
    @Environment(\.dismiss) private var dismiss
    var onSave: (CulturalEntry) -> Void
    @State var model: CulturalEntry
    @State private var selectedPhoto: PhotosPickerItem?

    var body: some View {
        NavigationStack {
            Form {
                Section("Entry Info") {
                    TextField("Title", text: $model.entryTitle)
                    TextField("Owner Name", text: $model.ownerName)
                    TextField("Region", text: $model.region)
                    TextField("Generation Count", text: $model.generationCount)
                    TextField("Set Type", text: $model.setType)
                }

                Section("Story") {
                    TextField("Story Background", text: $model.storyBackground, axis: .vertical)
                    TextField("Symbolic Meaning", text: $model.symbolicMeaning)
                    TextField("Cultural Context", text: $model.culturalContext, axis: .vertical)
                    TextField("Inherited Year", text: $model.inheritedYear)
                    TextField("Preservation Status", text: $model.preservationStatus)
                    TextField("Related Documents", text: $model.relatedDocuments)
                    TextField("Heritage Value", text: $model.heritageValue)
                }

                Section("Ledger Image") {
                    if let data = model.ledgerImage,
                       let uiImage = UIImage(data: data) {
                        Image(uiImage: uiImage)
                            .resizable().scaledToFit().frame(height: 140)
                    }

                    PhotosPicker("Add Image", selection: $selectedPhoto, matching: .images)
                        .onChange(of: selectedPhoto) { new in
                            Task {
                                if let data = try? await new?.loadTransferable(type: Data.self) {
                                    model.ledgerImage = data
                                }
                            }
                        }
                }
            }
            .navigationTitle("Cultural Ledger")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        model.lastUpdated = Date()
                        onSave(model)
                        dismiss()
                    }.disabled(model.entryTitle.isEmpty)
                }
            }
        }
    }
}


