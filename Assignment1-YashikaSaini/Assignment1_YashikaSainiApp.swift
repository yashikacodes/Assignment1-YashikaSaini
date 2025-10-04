//
//  Assignment1_YashikaSainiApp.swift
//  Assignment1-YashikaSaini
//
//  Created by Default User on 10/4/25.
//

import SwiftUI

@main
struct Assignment1_YashikaSainiApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
