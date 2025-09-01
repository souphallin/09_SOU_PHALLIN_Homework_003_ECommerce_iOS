//
//  Setting.swift
//  E-Commerce
//
//  Created by Mac on 28/8/25.
//

import SwiftUI

struct Setting: View{
    @Environment(\.dismiss) var dismiss
    var body: some View{
        VStack{
            List{
                Section(header: Text("General")){
                    SettingNavigation(icon: "person", label: "Edit Profile", destination: HomePage())
                    SettingNavigation(icon: "exclamationmark.lock", label: "Change Password", destination: HomePage())
                    SettingNavigation(icon: "bell", label: "Notification", destination: HomePage())
                    SettingNavigation(icon: "key.viewfinder", label: "Security", destination: HomePage())
                }

                Section(header: Text("Accounta")){
                    SettingNavigation(icon: "cloud", label: "iCloud", destination: HomePage())
                    SettingNavigation(icon: "lock", label: "Password & Security", destination: HomePage())
                }

                Section(header: Text("About")){
                    SettingNavigation(icon: "info.circle", label: "General", destination: HomePage())
                    SettingNavigation(icon: "arrow.up.right.circle", label: "Software Update", destination: HomePage())
                }
                
//                SettingNavigation(icon: "rectangle.portrait.and.arrow.forward", label: "LogOut", destination: LandingPage())
//                    .foregroundColor(Color.red)
               
                
                NavigationLink(destination: LandingPage(), label: {
                    Group{
                        Image(systemName: "rectangle.portrait.and.arrow.forward")
                        Text("LogOut")
                    }.foregroundColor(Color.red)
                })
            }
            .navigationTitle("Setting")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarBackButtonHidden(true)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading){
                    Button(action: {
                        dismiss()
                    }){
                        HStack{
                            Image(systemName: "arrow.left")
                        }
                    }
                }
            }
        }
    }
}


struct SettingNavigation<Destination: View>: View {
    var icon: String
    var label: String
    var destination: Destination
    var body: some View {
        NavigationLink(destination: destination){
            Image(systemName: icon)
                .frame(width: 20)
            Text(label)
        }
    }
}

#Preview {
    Setting()
}
