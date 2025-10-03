//
//  ResultError.swift
//  ToDoApp
//
//  Created by Thalita Prado Auad on 13/08/25.
//

import Foundation

public enum AppError: Error, LocalizedError {
    case unknown
    public var errorDescription: String? {
        switch self { case .unknown: return "Algo deu errado" }
    }
}
