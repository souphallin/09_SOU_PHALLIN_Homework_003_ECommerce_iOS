//
//  MyOrderPage.swift
//  E-Commerce
//
//  Created by Mac on 28/8/25.
//

import SwiftUI

struct MyOrderPage: View{
    @State private var isSelectedPicker = 0
    var body: some View {
        NavigationStack{
            HStack{
                Button(action: {isSelectedPicker = 0}){
                    VStack{
                        Text("My Order")
                        if isSelectedPicker == 0 {
                            Rectangle()
                                .frame(width: 100, height: 2)
                                .foregroundColor(.blue)
                                .padding(.bottom, 20)
                        }
                    }
                }.foregroundColor(.black)
                
                Spacer()
                
                Button(action: {isSelectedPicker = 1}, label: {
                    VStack{
                        Text("History")
                        if isSelectedPicker == 1 {
                            Rectangle()
                                .frame(width: 100, height: 2)
                                .foregroundColor(.blue)
                                .padding(.horizontal, 20)
                        }
                    }
                }).foregroundColor(.black)
            }
            .font(.title3)
            .fontWeight(.semibold)
            .padding(.horizontal, 60)
            .padding(.top, 20)
            .navigationTitle("My Order")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Image(systemName: "handbag")
                        .foregroundColor(.black)
                }
            }
            
            Divider()
            
            if isSelectedPicker == 0{
                MyOrderTabView()
            }else{
                HistoryTabView()
            }
            
            Spacer()
        }
    }
}

struct MyOrderTabView: View {
    var body: some View {
        ScrollView{
            CardMyOrderTab(image: "bagboy1", title: "Big Bag Limited Edition 229", color: "White", qty: 20, price: "100.00")
            CardMyOrderTab(image: "watchTissot", title: "Watch Limited Edition 2024", color: "White", qty: 1, price: "10.00")
            CardMyOrderTab(image: "bag3", title: "Bag Girl Limited Edition 2024", color: "White", qty: 20, price: "10.00")
            CardMyOrderTab(image: "nike2", title: "Bag Girl Limited Edition 2024", color: "White", qty: 20, price: "10.00")
            CardMyOrderTab(image: "watch", title: "Bag Girl Limited Edition 2024", color: "White", qty: 20, price: "10.00")
            CardMyOrderTab(image: "nike3", title: "Bag Girl Limited Edition 2024", color: "White", qty: 20, price: "10.00")
        }.scrollIndicators(.hidden)
    }
}

struct CardMyOrderTab: View {
    var image: String
    var title: String
    var color: String
    var qty: Int
    var price: String
    
    var isProgress: Bool = true
    
    var body: some View {
        VStack{
            HStack{
                Image(image)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 80, height: 80)
                    .clipped()
                    .cornerRadius(10)
                VStack(alignment: .leading){
                    Text(title)
                        .font(.title3)
                        .fontWeight(.bold)
                    Group{
                        HStack{
                            Text("Color:")
                                .foregroundColor(.gray)
                            Text(color)
                        }
                        HStack{
                            Text("QTY:")
                                .foregroundColor(.gray)
                            Text("\(qty)")
                        }
                    }.font(.system(size: 15))
                }
                Spacer()
                VStack{
                    Button(action: {
//                        isProgress
                    }, label: {
                        Text(isProgress ? "OnProgress" : "Progress")
                            .font(.system(size: 15))
                            .padding(10)
                            .overlay(content: {
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(isProgress ? Color.yellow : Color.green)
                            })
                            .foregroundColor(isProgress ? Color.yellow : Color.green)
                    })
                    Text("$ \(price)")
                        .font(.title3)
                        .fontWeight(.bold)
                }
            }
            HStack(alignment: .center){
                Button(action: {
                    
                }, label: {
                    Text("Detail")
                        .padding(.vertical, 8)
                        .frame(maxWidth: .infinity)
                        .foregroundColor(.black)
                        .overlay(content: {
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(Color.gray, lineWidth: 1)
                        })
                })
                
                Spacer()
                
                Button(action: {
                    
                }, label: {
                    Text("Tracking")
                        .padding(.vertical, 8)
                        .frame(maxWidth: .infinity)
                        .background(.blue)
                        .foregroundColor(.white)
                        .cornerRadius(20)
                })
            }.frame(width: .infinity)
                .fontWeight(.bold)
                .padding(.top, 10)
        }.padding(20)
            .overlay(content: {
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color.gray.opacity(0.5), lineWidth: 0.5)
            })
    }
}

struct HistoryTabView: View {
    var body: some View {
        ScrollView{
            CardMyOrderTab(image: "bagboy1", title: "Big Bag Limited Edition 229", color: "White", qty: 20, price: "100.00")
            CardMyOrderTab(image: "watchTissot", title: "Watch Limited Edition 2024", color: "White", qty: 1, price: "10.00")
            CardMyOrderTab(image: "bag3", title: "Bag Girl Limited Edition 2024", color: "White", qty: 20, price: "10.00")
            CardMyOrderTab(image: "nike2", title: "Bag Girl Limited Edition 2024", color: "White", qty: 20, price: "10.00")
            CardMyOrderTab(image: "watch", title: "Bag Girl Limited Edition 2024", color: "White", qty: 20, price: "10.00")
            CardMyOrderTab(image: "nike3", title: "Bag Girl Limited Edition 2024", color: "White", qty: 20, price: "10.00")        }.scrollIndicators(.hidden)
    }
}


#Preview {
    MyOrderPage()
}
