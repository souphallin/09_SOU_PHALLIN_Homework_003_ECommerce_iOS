//
//  CardFavoriteTab.swift
//  E-Commerce
//
//  Created by Mac on 1/9/25.
//

import SwiftUI

struct CardFavoriteTab: View {
    var productImage: String
    var productTitle: String
    var productSaler: String
    var productPrice: String
    @State var isFavorite: Bool = true
    var body: some View{
        VStack{
            ZStack(alignment: .topTrailing){
                Image(productImage)
                    .resizable()
                    .frame(width: .infinity, height: 200)
                    .clipped()
                    .cornerRadius(10)
                Button(action: {
                    isFavorite.toggle()
                }, label: {
                    Image(systemName: isFavorite ? "heart.fill" : "heart")
                        .font(.system(size: 20))
                        .foregroundColor(isFavorite ? .red : .white)
                        .padding(8)
                        .background(.gray.opacity(0.5))
                        .clipShape(Circle())
                })
                .padding(15)
            }
            
            Group{
                Text(productTitle)
                    .font(.title3)
                    .fontWeight(.bold)
                Text(productSaler)
                    .foregroundColor(Color.gray)
                Text(productPrice)
                    .font(.title3)
                    .fontWeight(.bold)
            }.padding(2)
        }
    }
}
