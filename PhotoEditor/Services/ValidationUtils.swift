//
//  ValidationUtils.swift
//  PhotoEditor
//
//  Created by Mariya on 16.09.2025.
//

import Foundation

struct ValidationUtils {
    
    // MARK: - Валидация email
    static func isValidEmail(_ email: String) -> Bool {
        let emailRegEx = #"^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"#
        return NSPredicate(format:"SELF MATCHES %@", emailRegEx).evaluate(with: email)
    }
    
    // MARK: - Валидация пароля
    static func dynamicPasswordError(_ password: String) -> String? {
        guard password.count >= 3 else { return nil }
        
        if !containsUppercase(password) {
            return "Пароль должен содержать хотя бы одну заглавную латинскую букву"
        }
        if !containsLowercase(password) {
            return "Пароль должен содержать хотя бы одну строчную латинскую букву"
        }
        if password.count < 6 {
            return "Пароль должен быть не меньше 6 символов"
        }
        if !containsDigit(password) {
            return "Пароль должен содержать хотя бы одну цифру"
        }
        return nil
    }
    
    static private func containsUppercase(_ text: String) -> Bool {
        let regex = ".*[A-Z]+.*"
        return NSPredicate(format: "SELF MATCHES %@", regex).evaluate(with: text)
    }
    static private func containsLowercase(_ text: String) -> Bool {
        let regex = ".*[a-z]+.*"
        return NSPredicate(format: "SELF MATCHES %@", regex).evaluate(with: text)
    }
    static private func containsDigit(_ text: String) -> Bool {
        let regex = ".*[0-9]+.*"
        return NSPredicate(format: "SELF MATCHES %@", regex).evaluate(with: text)
    }
}
