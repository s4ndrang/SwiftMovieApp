//
//  FirstSwiftApp.swift
//  FirstSwift
//
//  Created by Sandra Ng on 2026-01-12.
//

import SwiftUI
import SwiftData

@main
struct FirstSwiftApp: App {
    var body: some Scene {
        WindowGroup {
            //ContentView()
            SwiftUIView()
        }
        .modelContainer(for: Title.self)
    }
}
