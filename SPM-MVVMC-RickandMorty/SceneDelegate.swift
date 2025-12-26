//
//  SceneDelegate.swift
//  SPM-MVVMC-RickandMorty
//
//  Created by rico on 26.12.2025.
//

import UIKit
import RMFeatures

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = (scene as? UIWindowScene) else { return }
        
        let window = UIWindow(windowScene: windowScene)
        window.rootViewController = RMHomeViewController()
        self.window = window
        window.makeKeyAndVisible()
    }
}

