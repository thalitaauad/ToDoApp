//
//  TaskListViewModel.swift
//  ToDoApp
//
//  Created by Thalita Prado Auad on 12/08/25.
//

import Foundation

@MainActor
public final class TaskListViewModel: ObservableObject {
    public enum State: Equatable {
        case idle
        case loading
        case empty
        case error(String)
        case content([Task])
    }

    @Published public private(set) var state: State = .idle
    @Published public var filter: Filter = .all { didSet { applyFilter() } }

    public enum Filter: CaseIterable { case all, active, completed, today }

    private let listTasks: ListTasksUseCase
    private let addTask: AddTaskUseCase
    private let toggleTask: ToggleTaskUseCase

    private var allTasks: [Task] = []

    public init(listTasks: ListTasksUseCase, addTask: AddTaskUseCase, toggleTask: ToggleTaskUseCase) {
        self.listTasks = listTasks
        self.addTask = addTask
        self.toggleTask = toggleTask
    }

    public func onAppear() {
        state = .loading
        allTasks = listTasks.execute()
        updateState(with: filtered(allTasks))
    }

    public func add(title: String, dueToday: Bool) {
        do {
            try addTask.execute(title: title, dueDate: dueToday ? .now : nil)
            onAppear() 
        } catch {
            state = .error(error.localizedDescription)
        }
    }

    public func toggle(id: UUID) {
        do {
            try toggleTask.execute(id: id)
            onAppear()
        } catch {
            state = .error(error.localizedDescription)
        }
    }

    private func applyFilter() {
        updateState(with: filtered(allTasks))
    }

    private func filtered(_ list: [Task]) -> [Task] {
        switch filter {
        case .all: return list
        case .active: return list.filter { !$0.isDone }
        case .completed: return list.filter { $0.isDone }
        case .today:
            let cal = Calendar.current
            return list.filter { t in
                guard let d = t.dueDate else { return false }
                return cal.isDateInToday(d)
            }
        }
    }

    private func updateState(with items: [Task]) {
        state = items.isEmpty ? .empty : .content(items)
    }
}
