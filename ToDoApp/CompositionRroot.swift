//
//  CompositionRroot.swift
//  ToDoApp
//
//  Created by Thalita Prado Auad on 09/08/25.
//

// CompositionRoot.swift
import SwiftUI

enum CompositionRoot {
    @MainActor
    static func makeTaskListScreen() -> some View {
        // Service (mock/local)
        let service = LocalTaskService(seed: [
            Task(id: .init(), title: "Ler vaga", isDone: false, dueDate: .now),
            Task(id: .init(), title: "Escrever ViewModel", isDone: true, dueDate: nil)
        ])

        // Repository
        let repo = TaskRepositoryImpl(service: service)

        // Use Cases
        let listUC   = ListTasksUseCaseImpl(repository: repo)
        let addUC    = AddTaskUseCaseImpl(repository: repo)
        let toggleUC = ToggleTaskUseCaseImpl(repository: repo)

        // ViewModel
        let vm = TaskListViewModel(listTasks: listUC, addTask: addUC, toggleTask: toggleUC)

        // Controller
        let controller = TaskListViewController(viewModel: vm)

        // View
        return TaskListView(controller: controller, viewModel: vm)
    }
}
