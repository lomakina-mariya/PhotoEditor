//
//  RootView.swift
//  PhotoEditor
//
//  Created by Mariya on 16.09.2025.
//

import Foundation
import SwiftUI

struct RootView: View {
    @EnvironmentObject var appRootManager: AppRootManager
    @EnvironmentObject var alertManager: AlertManager
    
    var body: some View {
        Group {
            switch appRootManager.authState {
            case .loggedIn:
                MainEditorView()
                    .transition(.opacity)
            case .login:
                LoginView()
                    .transition(.move(edge: .trailing))
            case .registration:
                RegisterView()
                    .transition(.move(edge: .leading))
            case .loading:
                ProgressView("Загрузка...")
            }
        }
        .animation(.easeInOut, value: appRootManager.authState)
        .globalAlert(manager: alertManager)
    }
}

struct RootView_Previews: PreviewProvider {
    static var previews: some View {
        RootView()
            .environmentObject(AppRootManager())
    }
}
