//
//  CreateAccuntPage.swift
//  E-Commerce
//
//  Created by Mac on 22/8/25.
//

import SwiftUI

struct CreateAccuntPage: View{
    @State private var username = ""
    @State private var email = ""
    @State private var password = ""
    var body: some View{
        VStack{
            Group{
                Text("Create Account")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                Text("Start learning with create your account")
                    .foregroundStyle(Color.gray)
            }.frame(maxWidth: .infinity, alignment: .leading)
                .padding(1)
            Spacer()

            Group{
                InputBox(title: "Username", icon: "person", icon2: "", text: $username, placeholder: "Create your username")
                Spacer()

                InputBox(title: "Email or Phone Number", icon: "envelope", icon2: "", text: $username, placeholder: "Enter your email or phone number")
                Spacer()

                InputBox(title: "Password", icon: "exclamationmark.lock", icon2: "eye", text: $username, placeholder: "Create your password")
            }
            Spacer()
            
            Group{
                ButtonNoIcon(title: "Create Account", destination: MainPage())
                Text("Or using other method")
                    .padding(10)
                    .foregroundColor(Color.gray)
            }
            .cornerRadius(50)
            
            Group{
                ButtonWithIcon(icon: "google", title: "SignUp with Google", destination: MainPage())
                ButtonWithIcon(icon: "facebook", title: "SignUp with Facebook", destination: MainPage())
            }.frame(maxWidth: .infinity)
                .overlay(
                    RoundedRectangle(cornerRadius: 50).stroke(Color.gray, lineWidth: 0.2)
                )
                .foregroundColor(Color.black)
            
            Spacer()

        }.padding(20)
            .navigationBarBackButtonHidden(true)
    }
}

//#Preview {
//    CreateAccuntPage()
//}
