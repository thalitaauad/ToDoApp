//
//  TaskListViewController.swift
//  ToDoApp
//
//  Created by Thalita Prado Auad on 07/08/25.
//

import Foundation

public final class TaskListViewController {
    private let viewModel: TaskListViewModel

    public init(viewModel: TaskListViewModel) {
        self.viewModel = viewModel
    }

    @MainActor public func onAppear() { viewModel.onAppear() }
    @MainActor public func onAddTapped(title: String, dueToday: Bool) { viewModel.add(title: title, dueToday: dueToday) }
    @MainActor public func onToggle(id: UUID) { viewModel.toggle(id: id) }
    @MainActor public func onFilterChanged(_ filter: TaskListViewModel.Filter) { viewModel.filter = filter }
}
