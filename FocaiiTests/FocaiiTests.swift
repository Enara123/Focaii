//
//  FocaiiTests.swift
//  FocaiiTests
//
//  Created by Siluni 025 on 2025-03-25.
//

import Testing
@testable import Focaii

struct ValidatorTests {

    @Test(arguments: ["siluni", "focus_user", "abc", "user_123456789a"])
    func acceptsValidUsernames(_ username: String) {
        #expect(Validator.isValidUsername(username))
    }

    @Test(arguments: ["ab", "has space", "way_too_long_username", "bad-dash", ""])
    func rejectsInvalidUsernames(_ username: String) {
        #expect(!Validator.isValidUsername(username))
    }

    @Test func blocksReservedUsernamesRegardlessOfCase() {
        #expect(!Validator.isUsernameAllowed("Admin"))
        #expect(!Validator.isUsernameAllowed("root"))
        #expect(Validator.isUsernameAllowed("siluni"))
    }

    @Test func validatesEmailFormat() {
        #expect(Validator.isValidEmail("name@example.com"))
        #expect(!Validator.isValidEmail("name@example"))
        #expect(!Validator.isValidEmail("not-an-email"))
    }

    @Test func requiresPasswordsOfAtLeastEightCharacters() {
        #expect(Validator.isValidPassword("12345678"))
        #expect(!Validator.isValidPassword("1234567"))
    }

    @Test func strongPasswordNeedsUpperLowerDigitAndSymbol() {
        #expect(Validator.isStrongPassword("Focus2025!"))
        #expect(!Validator.isStrongPassword("focus2025!"))
        #expect(!Validator.isStrongPassword("Focus2025"))
        #expect(!Validator.isStrongPassword("Fo2!"))
    }

    @Test func checksPasswordConfirmation() {
        #expect(Validator.passwordsMatch("Focus2025!", "Focus2025!"))
        #expect(!Validator.passwordsMatch("Focus2025!", "focus2025!"))
    }

    @Test func treatsWhitespaceAsBlank() {
        #expect(!Validator.isNotBlank("  \n"))
        #expect(!Validator.isValidName("   "))
        #expect(Validator.isValidName("Siluni"))
    }
}
