//
//  ToDoAppApp.swift
//  ToDoApp
//
//  Created by Thalita Prado Auad on 12/08/25.
//

import SwiftUI

@main
struct ToDoAppApp: App {
    var body: some Scene {
        WindowGroup {
            CompositionRoot.makeTaskListScreen()
        }
    }
}
