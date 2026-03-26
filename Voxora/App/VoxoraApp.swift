//
//  VoxoraApp.swift
//  Voxora
//
//  Created by mr.Blue on 26.03.2026.
//

import SwiftUI
import CoreData

@main
struct VoxoraApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            LibraryView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
