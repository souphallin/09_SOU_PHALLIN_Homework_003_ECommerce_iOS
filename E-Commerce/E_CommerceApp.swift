//
//  E_CommerceApp.swift
//  E-Commerce
//
//  Created by Mac on 22/8/25.
//

import SwiftUI

@main
struct E_CommerceApp: App {
    @AppStorage("isLoggedIn") var isLoggedIn: Bool = false
    var body: some Scene {
        WindowGroup {
            if isLoggedIn {
                NavigationStack{
                    HomePage()
                }
            }else{
                LandingPage()
            }
        }
    }
}
