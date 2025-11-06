//
//  WelcomeView.swift
//  MyClosetiOS
//
//  Created by Grace Toa on 13/11/24.
//

import SwiftUI

struct WelcomeView: View {
    
    @ObservedObject var homeVM: HomeViewModel
    @State private var backAddOutfit = false
    @State private var isScaled = false
    @Binding var showBannerOutfit: Bool
    @Binding var bannerData: BannerData
        
    var body: some View {
        ZStack {
            RoundedRectangle(
                cornerRadius: 20,
                style: .continuous)
            .fill(Color(Constants.colorFour)).frame( width: 350, height: 480)
            VStack (alignment: .center) {
                VStack (spacing: -10){
                    Text("Hola")
                        .customTextModifier(
                            font: .custom(Constants.fontTitle, size: 46),
                            colorT:.textTitle, aligment: .center)
                    Image("girlStart")
                        .resizable()
                        .scaledToFit()
                        .frame(width: isScaled ? 250 : 150,height:isScaled ? 200 : 100)
                        .onAppear {
                            withAnimation(.easeInOut(duration: 3)) {
                                isScaled.toggle()
                            }
                        }
                }
                VStack {
                    Text("List@ para empezar a crear tus Outfit? ")
                        .customTextModifier(
                            font: .title2,
                            colorT: .secondary,
                            aligment: .centerLastTextBaseline)
                }
                .onAppear(){
                    isScaled = homeVM.isScaledImageStartCOView
                }
            }
        }
        .padding(EdgeInsets(top: 40, leading: 40, bottom: 0, trailing: 40))
    }
}
