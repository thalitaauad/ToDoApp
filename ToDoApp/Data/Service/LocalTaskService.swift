//
//  LocalTaskService.swift
//  ToDoApp
//
//  Created by Thalita Prado Auad on 13/08/25.
//

import Foundation

public protocol LocalTaskServiceProtocol {
    func fetchAll() -> [Task]
    func save(_ task: Task) throws
    func toggle(id: UUID) throws
}

public final class LocalTaskService: LocalTaskServiceProtocol {
    private var tasks: [Task]

    public init(seed: [Task] = []) {
        self.tasks = seed
    }

    public func fetchAll() -> [Task] { tasks }

    public func save(_ task: Task) throws {
        tasks.append(task)
    }

    public func toggle(id: UUID) throws {
        guard let idx = tasks.firstIndex(where: { $0.id == id }) else { return }
        tasks[idx].isDone.toggle()
    }
}
