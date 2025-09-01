//
//  FavoritePage.swift
//  E-Commerce
//
//  Created by Mac on 28/8/25.
//

import SwiftUI

struct FavoritePage: View{
    let scrollViewItems = ["All", "Latest", "Most Popular", "Last Week", "Watch"]
    @State private var selectScroll: String = "All"
    var body: some View{
        NavigationStack{
            ScrollView(.horizontal){
                HStack(spacing: 10){
                    ForEach(scrollViewItems, id: \.self){item in
                        Button(action: {
                            selectScroll = item
                        }){
                            Text(item)
                                .padding(.horizontal, 20)
                                    .padding(.vertical, 10)
                                    .overlay(content: {
                                        RoundedRectangle(cornerRadius: 5)
                                            .stroke(Color.gray.opacity(0.5), lineWidth: 0.5)
                                    })
                                    .background(
                                        RoundedRectangle(cornerRadius: 10)
                                            .fill(selectScroll == item ? Color.blue : Color.gray.opacity(0.03))
                                    )
                                    .foregroundColor(selectScroll == item ? Color.white : Color.gray)
                        }
                    }
                }
            }.scrollIndicators(.hidden)
                .navigationTitle("My Order")
                .navigationBarTitleDisplayMode(.inline)
            
                Divider()
            
            ScrollView{
                HStack{
                    CardFavoriteTab(productImage: "bag", productTitle: "The Mirac Jiz", productSaler: "Lisa Robber", productPrice: "$195.00")
                    Spacer(minLength: 20)
                    CardFavoriteTab(productImage: "bag3", productTitle: "The Mirac Jiz", productSaler: "Lisa Robber", productPrice: "$195.00")
                }
                HStack{
                    CardFavoriteTab(productImage: "bag4", productTitle: "The Mirac Jiz", productSaler: "Lisa Robber", productPrice: "$195.00")
                    Spacer(minLength: 20)
                    CardFavoriteTab(productImage: "bagboy1", productTitle: "The Mirac Jiz", productSaler: "Lisa Robber", productPrice: "$195.00")
                }
                HStack{
                    CardFavoriteTab(productImage: "nike2", productTitle: "The Mirac Jiz", productSaler: "Lisa Robber", productPrice: "$195.00")
                    Spacer(minLength: 20)
                    CardFavoriteTab(productImage: "Dior", productTitle: "The Mirac Jiz", productSaler: "Lisa Robber", productPrice: "$195.00")
                }
                HStack{
                    CardFavoriteTab(productImage: "nike3", productTitle: "The Mirac Jiz", productSaler: "Lisa Robber", productPrice: "$195.00")
                    Spacer(minLength: 20)
                    CardFavoriteTab(productImage: "promotion", productTitle: "The Mirac Jiz", productSaler: "Lisa Robber", productPrice: "$195.00")
                }
                HStack{
                    CardFavoriteTab(productImage: "shootnike", productTitle: "The Mirac Jiz", productSaler: "Lisa Robber", productPrice: "$195.00")
                    Spacer(minLength: 20)
                    CardFavoriteTab(productImage: "watch", productTitle: "The Mirac Jiz", productSaler: "Lisa Robber", productPrice: "$195.00")
                }
                HStack{
                    CardFavoriteTab(productImage: "watchTissot", productTitle: "The Mirac Jiz", productSaler: "Lisa Robber", productPrice: "$195.00")
                    Spacer(minLength: 20)
                    CardFavoriteTab(productImage: "watchWoman", productTitle: "The Mirac Jiz", productSaler: "Lisa Robber", productPrice: "$195.00")
                }
            }.scrollIndicators(.hidden)
        }.padding(.horizontal, 20)
    }
}


#Preview {
    FavoritePage()
}
