//
//  AuthService.swift
//  PhotoEditor
//
//  Created by Mariya on 14.09.2025.
//

import Foundation
import FirebaseAuth
import FirebaseCore
import GoogleSignIn
import GoogleSignInSwift

final class AuthService {
    static let shared = AuthService()
    private init() {}
    
    func signIn(email: String, password: String) async throws -> User {
        let result = try await Auth.auth().signIn(withEmail: email, password: password)
        return result.user
    }
    
    
    func signUp(email: String, password: String) async throws -> User {
        let result = try await Auth.auth().createUser(withEmail: email, password: password)
        let user = result.user
        try await user.sendEmailVerification()
        return user
    }
    
    
    func resetPassword(email: String) async throws {
        try await Auth.auth().sendPasswordReset(withEmail: email)
    }
    
    
    func signOut() throws {
        try Auth.auth().signOut()
        GIDSignIn.sharedInstance.signOut()
    }
    
    func sendEmailVerification() async throws {
        guard let user = Auth.auth().currentUser else {
            throw NSError(domain: "AuthService",
                          code: -1,
                          userInfo: [NSLocalizedDescriptionKey: "Нет текущего пользователя"])
        }
        try await user.sendEmailVerification()
    }
    
    func signInWithGoogle(presentingVC: UIViewController) async throws -> AuthDataResult {
        do {
            let signInResult = try await GIDSignIn.sharedInstance.signIn(withPresenting: presentingVC)
            
            guard let idToken = signInResult.user.idToken?.tokenString else {
                throw AuthError.missingIDToken
            }
            
            let accessToken = signInResult.user.accessToken.tokenString
        
            let credential = GoogleAuthProvider.credential(
                withIDToken: idToken,
                accessToken: accessToken
            )
            
            let authResult = try await Auth.auth().signIn(with: credential)
            return authResult
            
        } catch {
            throw error
        }
    }
    
    enum AuthError: LocalizedError {
        case missingIDToken
        case signOutFailed
        
        var errorDescription: String? {
            switch self {
            case .missingIDToken:
                return "Отсутствует ID токен от Google"
            case .signOutFailed:
                return "Ошибка при выходе из аккаунта"
            }
        }
    }
}
