//
//  PhotoEditorApp.swift
//  PhotoEditor
//
//  Created by Mariya on 14.09.2025.
//

import SwiftUI
import FirebaseCore

@main
struct PhotoEditorApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    @StateObject var appRootManager = AppRootManager()
    
    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(appRootManager)
        }
    }
}


class AppDelegate: NSObject, UIApplicationDelegate {
  func application(_ application: UIApplication,
                   didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
    FirebaseApp.configure()

    return true
  }
}
