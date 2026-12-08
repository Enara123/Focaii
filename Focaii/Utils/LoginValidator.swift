//
//  LoginValidator.swift
//  Focaii
//
//  Login rules kept outside the SwiftUI view so they can be unit tested.
//

import Foundation

enum LoginValidator {
    static let missingFieldsMessage = "Please enter both username and password."
    static let invalidCredentialsMessage = "Incorrect login credentials. Please try again."

    /// Returns an error message when the form can't be submitted, or nil when it can.
    static func inputError(username: String, password: String) -> String? {
        guard Validator.isNotBlank(username), !password.isEmpty else {
            return missingFieldsMessage
        }
        return nil
    }

    /// Maps the result of a login attempt to the message shown under the form.
    static func message(for error: Error?) -> String? {
        error == nil ? nil : invalidCredentialsMessage
    }
}
