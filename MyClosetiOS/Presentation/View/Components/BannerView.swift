//
//  BannerView.swift
//  MyClosetiOS
//
//  Created by Grace Toa on 18/11/24.
//

import SwiftUI

struct BannerView: View {
    @Binding var show:Bool
    @Binding var banner:BannerData
    
    var body: some View {
        ZStack {
            VStack {
                HStack{
                    VStack(alignment: .center, spacing: 2) {
                        Text(banner.title)
                            .bold()
                        Text(banner.detail)
                            .font(Font.system(size: 15, weight: Font.Weight.light, design: Font.Design.default))
                    }
                }
                .frame(width: 280)
                .foregroundColor(.textTitle)
                .padding()
                .background(banner.type.tintColor)
                .cornerRadius(8)
                Spacer()
            }
            .padding()
            .animation(.easeInOut)
            .transition(AnyTransition.move(edge: .top).combined(with: .opacity))
            .onTapGesture {
                withAnimation {
                    show = false
                }
            }.onAppear(perform: {
                DispatchQueue.main.asyncAfter(deadline: .now() + 4) {
                    withAnimation {
                        show = false
                    }
                }
            })
        }
    }
}

struct BannerData {
    var title:String
    var detail:String
    var type: BannerType
}

enum BannerType {
    case Info
    case Warning
    case Success
    case Error
    
    var tintColor: Color {
        switch self {
        case .Info:
            return Color(red: 67/255, green: 154/255, blue: 215/255)
        case .Success:
            return Color(Constants.colorFour)
        case .Warning:
            return Color.yellow
        case .Error:
            return Color.red
        }
    }
}
