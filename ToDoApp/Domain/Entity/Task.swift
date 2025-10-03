//
//  Task.swift
//  ToDoApp
//
//  Created by Thalita Prado Auad on 12/08/25.
//

import Foundation

public struct Task: Identifiable, Equatable, Codable {
    public let id: UUID
    public var title: String
    public var isDone: Bool
    public var dueDate: Date?

    public init(id: UUID = UUID(), title: String, isDone: Bool = false, dueDate: Date? = nil) {
        self.id = id
        self.title = title
        self.isDone = isDone
        self.dueDate = dueDate
    }
}
