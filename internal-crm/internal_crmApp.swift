//
//  internal_crmApp.swift
//  internal-crm
//
//  Created by Sameer on 30/05/26.
//

import SwiftUI
import SwiftData
@main
struct internal_crmApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Note.self)
    }
}
