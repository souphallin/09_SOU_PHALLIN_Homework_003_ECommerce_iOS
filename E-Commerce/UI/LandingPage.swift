//
//  LandingPage.swift
//  E-Commerce
//
//  Created by Mac on 22/8/25.
//

import SwiftUI

struct LandingPage: View {
    let slideImages = ["watchTissot", "bagboy1", "watchWoman"]
    let timer = Timer.publish(every: 2, on: .main, in: .common).autoconnect()
    @State private var currentImage = 0
    var body: some View {
        NavigationStack{
            VStack{
                VStack{
                    TabView(selection: $currentImage){
                        ForEach(0..<slideImages.count, id: \.self){ image in
                            VStack{
                                Image(slideImages[image])
                                    .resizable()
                                    .scaledToFit()
                                    .frame(maxWidth: .infinity)
                                    .cornerRadius(20)
                                Spacer()
                                Group{
                                    Text("Various Collection of The Latest Products")
                                        .font(.title)
                                        .fontWeight(.bold)
                                    Text("Urna amet, suspendisse ullamcorper ac edit diam facillisis cursus verstibulum")
                                        .foregroundStyle(Color.gray)
                                }.multilineTextAlignment(.center)
                                    .padding(.bottom, 10)
                                Spacer()
                            }.padding(.bottom, 30)
                        }
                    }.tabViewStyle(PageTabViewStyle(indexDisplayMode: .always))
                        .indexViewStyle(PageIndexViewStyle(backgroundDisplayMode: .always))
                    
                        .onReceive(timer){_ in
                            withAnimation{
                                currentImage = (currentImage + 1) % slideImages.count
                            }
                        }
                    Spacer()
                }
                
                Group{
                    ButtonNoIcon(title: "Create Account", destination: CreateAccuntPage())
                    Button("Already have an Account"){
                        
                    }.foregroundColor(Color.indigo)
                        .fontWeight(.medium)
                        .padding(10)
                }
            }.padding(20)
        }
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    LandingPage()
}
