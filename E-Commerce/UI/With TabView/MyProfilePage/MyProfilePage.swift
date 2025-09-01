//
//  MyProfilePage.swift
//  E-Commerce
//
//  Created by Mac on 28/8/25.
//

import SwiftUI

struct MyProfilePage: View {
    @State private var username = ""
    @State private var email = ""
    @State private var dynamicTitle = ""
    
    var body: some View {
        VStack{
            NavigationStack{
                Group{
                    Image("bagboy1")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 120, height: 120)
                        .cornerRadius(100)
                    
                    VStack (alignment: .leading){
                        Group{
                            InputBox(title: "Username", icon: "person", icon2: "", text: $username, placeholder: "Create your username")
                            
                            InputBox(title: "Email or Phone Number", icon: "envelope", icon2: "", text: $username, placeholder: "Enter your email or phone number")
                            
                        }
                        .padding(.top, 20)
                        
                        Text("Account Linked With")
                            .font(.title2)
                            .fontWeight(.bold)
                            .padding(.bottom, 10)
                            .padding(.top, 15)
                        Group{
                            ButtonWithIcon(icon: "google", title: "SignUp with Google", destination: MainPage())
                            ButtonWithIcon(icon: "facebook", title: "SignUp with Facebook", destination: MainPage())
                        }.frame(maxWidth: .infinity)
                            .overlay(
                                RoundedRectangle(cornerRadius: 50).stroke(Color.gray, lineWidth: 0.2)
                            )
                            .foregroundColor(Color.black)
                    }
                    .navigationTitle("My Profile")
                    .navigationBarTitleDisplayMode(.inline)
                    .toolbar {
                        ToolbarItem(placement: .navigationBarTrailing) {
                            NavigationLink(destination: Setting()) {
                                Image(systemName: "gearshape")
                                    .foregroundColor(.black)
                            }
                        }
                    }
                }.padding(20)
            }.overlay(
                VStack{
                    Spacer().frame(height: 40)
                    Divider()
                    Spacer()
                }
            )
        }
    }
}

#Preview {
    MyProfilePage()
}
