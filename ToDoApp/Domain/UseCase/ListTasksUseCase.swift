//
//  ListTasksUseCase.swift
//  ToDoApp
//
//  Created by Thalita Prado Auad on 12/08/25.
//

import Foundation

public protocol ListTasksUseCase {
    func execute() -> [Task]
}

public final class ListTasksUseCaseImpl: ListTasksUseCase {
    private let repository: TaskRepository
    public init(repository: TaskRepository) { self.repository = repository }
    public func execute() -> [Task] { repository.list() }
}
