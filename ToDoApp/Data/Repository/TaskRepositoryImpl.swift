//
//  TaskRepositoryImpl.swift
//  ToDoApp
//
//  Created by Thalita Prado Auad on 13/08/25.
//

import Foundation

public final class TaskRepositoryImpl: TaskRepository {
    private let service: LocalTaskServiceProtocol
    public init(service: LocalTaskServiceProtocol) { self.service = service }

    public func list() -> [Task] {
        service.fetchAll()
    }

    public func add(_ task: Task) throws {
        try service.save(task)
    }

    public func toggle(id: UUID) throws {
        try service.toggle(id: id)
    }
}
