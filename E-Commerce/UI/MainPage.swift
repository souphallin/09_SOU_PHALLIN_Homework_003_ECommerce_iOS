//
//  MainPage.swift
//  E-Commerce
//
//  Created by Mac on 28/8/25.
//


import SwiftUI

struct MainPage: View{
    var body: some View {
        TabView {
            Tab("Home", systemImage: "house") {
                HomePage()
            }

            Tab("My Order", systemImage: "truck.box.fill") {
                MyOrderPage()
            }

            Tab("Favorite", systemImage: "heart.fill") {
                FavoritePage()
            }
            
            Tab("My Profile", systemImage: "person.fill") {
                MyProfilePage()
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    MainPage()
}
