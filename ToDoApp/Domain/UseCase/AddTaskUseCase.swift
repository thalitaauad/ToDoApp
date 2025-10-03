//
//  AddTaskUseCase.swift
//  ToDoApp
//
//  Created by Thalita Prado Auad on 12/08/25.
//

import Foundation

public protocol AddTaskUseCase {
    func execute(title: String, dueDate: Date?) throws
}

public enum DomainError: Error, LocalizedError {
    case invalidTitle
    public var errorDescription: String? {
        switch self { case .invalidTitle: return "Título inválido" }
    }
}

public final class AddTaskUseCaseImpl: AddTaskUseCase {
    private let repository: TaskRepository
    public init(repository: TaskRepository) { self.repository = repository }

    public func execute(title: String, dueDate: Date?) throws {
        let trimmed = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { throw DomainError.invalidTitle }
        try repository.add(Task(title: trimmed, dueDate: dueDate))
    }
}
