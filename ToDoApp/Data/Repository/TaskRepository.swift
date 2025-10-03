//
//  TaskRepository.swift
//  ToDoApp
//
//  Created by Thalita Prado Auad on 13/08/25.
//

import Foundation

public protocol TaskRepository {
    func list() -> [Task]
    func add(_ task: Task) throws
    func toggle(id: UUID) throws
}
