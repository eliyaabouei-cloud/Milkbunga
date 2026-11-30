import SwiftUI

@main
struct MilkbungaApp: App {
    init() {
        if !fm.fileExists(atPath: documentsDirectory.path) {
            do {
                try fm.createDirectory(at: documentsDirectory, withIntermediateDirectories: false)
            } catch {
                Logger.shared.logMe("Error creating directory com.sstech.milkbunga")
            }
        }
        let _ = CCManager.getPresetsFolder()
    }
    
    var body: some Scene {
        WindowGroup {
            RootView()
        }
    }
}
