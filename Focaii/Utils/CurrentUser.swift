//
//  CurrentUser.swift
//  Focaii
//
//  Remembers the signed-in user's username. Goals and progress are stored in
//  Firestore under usernames/{username}, so every read and write needs it.
//

import Foundation

enum CurrentUser {
    private static let key = "currentUsername"

    static var username: String? {
        get { UserDefaults.standard.string(forKey: key) }
        set { UserDefaults.standard.set(newValue, forKey: key) }
    }
}
