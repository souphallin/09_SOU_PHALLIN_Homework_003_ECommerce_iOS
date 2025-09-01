//
//  CategoryTabView.swift
//  E-Commerce
//
//  Created by Mac on 1/9/25.
//

import SwiftUI

struct CategoryTabView: View {
    var body: some View {
        ScrollView{
            CardCategory(image: "bagmodel", title: "New Arriavals", productQTY: "205 Products", textAlign: true)
            CardCategory(image: "jean", title: "Closthes", productQTY: "205 Products", textAlign: false)
            CardCategory(image: "tshirt2", title: "Closthes", productQTY: "205 Products", textAlign: true)
            CardCategory(image: "zara", title: "Closthes", productQTY: "205 Products", textAlign: false)
            CardCategory(image: "zara1", title: "Closthes", productQTY: "205 Products", textAlign: true)
            CardCategory(image: "zarabag", title: "Closthes", productQTY: "205 Products", textAlign: false)
        }.scrollIndicators(.hidden)
    }
}

struct CardCategory: View {
    var image: String
    var title: String
    var productQTY: String
    var textAlign: Bool
    
//    @State private var isImage = 0
    var body: some View {
        ZStack{
            Image(image)
                .resizable()
                .scaledToFill()
                .frame(width: .infinity, height: 160)
                .clipped()
                .cornerRadius(20)
            
            VStack(alignment: textAlign ? .trailing : .leading){
                Text(title)
                    .font(.system(size: 20, weight: .bold))
                Text(productQTY)
            }.frame(maxWidth: .infinity, alignment: textAlign ? .trailing : .leading)
                .padding(.horizontal, 20)
            
//            if isImage == 0{
//                VStack(alignment: .leading){
//                    Text(title)
//                        .font(.system(size: 20, weight: .bold))
//                    Text(productQTY)
//                }.frame(maxWidth: .infinity)
//            }else if isImage == (isImage/2 != 0 ? 1 : 0){
//                VStack(alignment: .trailing){
//                    Text(title)
//                        .font(.system(size: 20, weight: .bold))
//                    Text(productQTY)
//                }
//            }
        }
    }
}
