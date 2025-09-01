//
//  InputBox.swift
//  E-Commerce
//
//  Created by Mac on 23/8/25.
//

import SwiftUI

struct InputBox: View {
    var title: String
    var icon: String
    var icon2: String
    @Binding var text: String
    var placeholder: String = ""
    var body: some View {
        VStack(alignment: .leading){
            Text(title)
                .font(.title2)
                .fontWeight(.bold)
            HStack{
                Image(systemName: icon)
                    .font(.system(size: 18))
                    .frame(width: 20)
                TextField(placeholder, text: $text)
                    .keyboardType(.emailAddress)
                    .textContentType(.emailAddress)
                    .padding(.leading, 10)
                Image(systemName: icon2)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 15)
                    .foregroundColor(Color.gray.opacity(0.5))
            }.padding()
                .background(Color.gray.opacity(0.05))
                .cornerRadius(15)
                .foregroundStyle(Color.gray)

        }
    }
}
