//
//  Login.swift
//  FocaiiTests
//
//  Tests for the login rules in LoginValidator. They don't touch Firebase,
//  so they run offline and fail if the rules change.
//

import Foundation
import Testing
@testable import Focaii

struct LoginValidatorTests {

    @Test func rejectsEmptyUsernameAndPassword() {
        #expect(LoginValidator.inputError(username: "", password: "") == LoginValidator.missingFieldsMessage)
    }

    @Test func rejectsMissingPassword() {
        #expect(LoginValidator.inputError(username: "siluni", password: "") == LoginValidator.missingFieldsMessage)
    }

    @Test func rejectsMissingUsername() {
        #expect(LoginValidator.inputError(username: "", password: "secret123") == LoginValidator.missingFieldsMessage)
    }

    @Test func rejectsWhitespaceOnlyUsername() {
        #expect(LoginValidator.inputError(username: "   ", password: "secret123") == LoginValidator.missingFieldsMessage)
    }

    @Test func acceptsFilledInForm() {
        #expect(LoginValidator.inputError(username: "siluni", password: "secret123") == nil)
    }

    @Test func showsErrorWhenLoginFails() {
        let error = NSError(domain: "login", code: 401)
        #expect(LoginValidator.message(for: error) == LoginValidator.invalidCredentialsMessage)
    }

    @Test func clearsErrorWhenLoginSucceeds() {
        #expect(LoginValidator.message(for: nil) == nil)
    }
}
