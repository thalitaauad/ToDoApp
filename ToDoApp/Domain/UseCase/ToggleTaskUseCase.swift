//
//  ToggleTaskUseCase.swift
//  ToDoApp
//
//  Created by Thalita Prado Auad on 12/08/25.
//

import Foundation

public protocol ToggleTaskUseCase {
    func execute(id: UUID) throws
}

public final class ToggleTaskUseCaseImpl: ToggleTaskUseCase {
    private let repository: TaskRepository
    public init(repository: TaskRepository) { self.repository = repository }

    public func execute(id: UUID) throws {
        try repository.toggle(id: id)
    }
}
