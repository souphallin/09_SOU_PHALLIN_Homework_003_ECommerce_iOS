//
//  HomePage.swift
//  E-Commerce
//
//  Created by Mac on 28/8/25.
//

import SwiftUI

struct HomePage: View{
    @State private var isSelectedPicker = 0
    var body: some View {
        VStack{
            HStack{
                Image("bagboy1")
                    .resizable()
                    .frame(width: 60, height: 60)
                    .cornerRadius(100)
                VStack(alignment: .leading){
                    Text("Hi, Phallin Sou")
                        .font(.title2)
                        .fontWeight(.bold)
                    Text("Let's go shopping!")
                        .font(.callout)
                        .foregroundColor(Color.gray)
                }
                
                Spacer()
                
                HStack{
                    Image(systemName: "magnifyingglass")
                    Image(systemName: "bell")
                }
                .font(.title)
                .frame(width: 100, height: 30, alignment: .trailing)
            }
            
            HStack{
                Button(action: {isSelectedPicker = 0}){
                    VStack{
                        Text("Home")
                            .frame(width: 100, height: 30, alignment: .top)
                        if isSelectedPicker == 0 {
                            Capsule()
                                .fill(Color.blue)
                                .frame(width: 100, height: 2)
                        }
                    }
                }.foregroundColor(.black)
                
                Spacer()
                
                Button(action: {isSelectedPicker = 1}, label: {
                    VStack{
                        Text("Category")
                            .frame(width: 100, height: 30, alignment: .top)
                        if isSelectedPicker == 1 {
                            Capsule()
                                .fill(Color.blue)
                                .frame(width: 100, height: 2)
                        }
                    }
                }).foregroundColor(.black)
                
            }
            .font(.title3)
            .fontWeight(.semibold)
            .padding(.horizontal, 60)
            .padding(.vertical, 20)
            
            Divider()
            
            if isSelectedPicker == 0{
                HomeTabView()
            }else{
                CategoryTabView()
            }
            
            Spacer()
        }.padding(.horizontal, 20)
            .navigationBarBackButtonHidden(true)
    }
}


#Preview {
    HomePage()
}
