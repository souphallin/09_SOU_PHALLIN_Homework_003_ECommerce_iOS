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


#Preview {
    MyOrderPage()
}
