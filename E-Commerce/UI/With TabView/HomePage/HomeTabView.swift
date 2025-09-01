//
//  HomeTabView.swift
//  E-Commerce
//
//  Created by Mac on 1/9/25.
//

import SwiftUI

struct HomeTabView: View {
    let slideImages = ["bannerPromotion1", "bannerPomotion2", "bannerPromotion3", "bannerPromotion4"]
    let timer = Timer.publish(every: 2, on: .main, in: .common).autoconnect()
    @State private var currentImage = 0
    var body: some View {
        ScrollView{
            TabView(selection: $currentImage){
                ForEach(0..<slideImages.count, id: \.self){ image in
                    VStack{
                        Image(slideImages[image])
                            .resizable()
                            .cornerRadius(20)
                    }
                }
            }.tabViewStyle(PageTabViewStyle(indexDisplayMode: .always))
                .frame(height: 210)
                .onReceive(timer){_ in
                    withAnimation{
                        currentImage = (currentImage + 1) % slideImages.count
                    }
                }
            
            HStack{
                Text("New Arrivals")
                Spacer()
                Text("See All")
                    .foregroundColor(Color.blue)
            }.font(.title3)
                .fontWeight(.semibold)
                .padding(.vertical, 20)
            
            
            VStack{
                HStack{
                    ProductCard(productImage: "bag", productTitle: "The Mirac Jiz", productSaler: "Lisa Robber", productPrice: "$195.00")
                    Spacer(minLength: 20)
                    ProductCard(productImage: "bag3", productTitle: "The Mirac Jiz", productSaler: "Lisa Robber", productPrice: "$195.00")
                }
                HStack{
                    ProductCard(productImage: "bag4", productTitle: "The Mirac Jiz", productSaler: "Lisa Robber", productPrice: "$195.00")
                    Spacer(minLength: 20)
                    ProductCard(productImage: "bagboy1", productTitle: "The Mirac Jiz", productSaler: "Lisa Robber", productPrice: "$195.00")
                }
                HStack{
                    ProductCard(productImage: "nike2", productTitle: "The Mirac Jiz", productSaler: "Lisa Robber", productPrice: "$195.00")
                    Spacer(minLength: 20)
                    ProductCard(productImage: "Dior", productTitle: "The Mirac Jiz", productSaler: "Lisa Robber", productPrice: "$195.00")
                }
                HStack{
                    ProductCard(productImage: "nike3", productTitle: "The Mirac Jiz", productSaler: "Lisa Robber", productPrice: "$195.00")
                    Spacer(minLength: 20)
                    ProductCard(productImage: "promotion", productTitle: "The Mirac Jiz", productSaler: "Lisa Robber", productPrice: "$195.00")
                }
                HStack{
                    ProductCard(productImage: "shootnike", productTitle: "The Mirac Jiz", productSaler: "Lisa Robber", productPrice: "$195.00")
                    Spacer(minLength: 20)
                    ProductCard(productImage: "watch", productTitle: "The Mirac Jiz", productSaler: "Lisa Robber", productPrice: "$195.00")
                }
                HStack{
                    ProductCard(productImage: "watchTissot", productTitle: "The Mirac Jiz", productSaler: "Lisa Robber", productPrice: "$195.00")
                    Spacer(minLength: 20)
                    ProductCard(productImage: "watchWoman", productTitle: "The Mirac Jiz", productSaler: "Lisa Robber", productPrice: "$195.00")
                }
            }
        }.scrollIndicators(.hidden)
    }
}
