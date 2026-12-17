//
//  Uni_notes_IOSApp.swift
//  Uni_notes_IOS
//
//  Created by Floris, Giulia on 17/12/2026.
//

import SwiftUI

@main
struct Uni_notes_IOSApp: App {
    @State private var library = LibraryStore()

    var body: some Scene {
        WindowGroup {
            HomeView()
                .environment(library)
        }
    }
}
