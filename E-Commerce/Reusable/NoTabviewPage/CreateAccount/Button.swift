//
//  Button.swift
//  E-Commerce
//
//  Created by Mac on 23/8/25.
//

import SwiftUI

struct ButtonNoIcon<Destination: View>: View{
    var title: String
    var destination: Destination
    var body: some View{
        NavigationLink(destination: destination){
            Text(title)
                .foregroundColor(Color.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.indigo)
                .cornerRadius(50)
        }
    }
}

struct ButtonWithIcon<Destination: View>: View{
    @State var icon: String
    @State var title: String
    @State var destination: Destination
    var body: some View{
        NavigationLink(destination: destination){
            HStack{
                Image(icon)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 25)
                Text(title)
            }
        }.padding()
    }
}
