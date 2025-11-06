//
//  ViewModifiers.swift
//  MyClosetiOS
//
//  Created by Grace Toa on 14/11/24.
//

import SwiftUI

struct CustomTextModifier: ViewModifier {
    var font: Font
    var colorT:Color
    var alignment:Alignment = .center
    func body(content: Content) -> some View {
        content
            .font(font)
           .foregroundColor(colorT)
           .padding()
           .frame(alignment: alignment)
    }
}

struct CustomLabelModifier: ViewModifier {
    var font: Font
    var textColor:Color
    var iconColor:Color
    var fontSize: CGFloat

    func body(content: Content) -> some View {
        content
            .labelStyle(CustomLabelStyle(font: font, textColor: textColor, iconColor: iconColor, fontSize: fontSize))
    }
}

struct CustomLabelStyle: LabelStyle {
    var font: Font
    var textColor: Color
    var iconColor: Color
    var fontSize: CGFloat

    func makeBody(configuration: Configuration) -> some View {
        HStack {
            configuration.icon
                .foregroundColor(iconColor)
            configuration.title
                .foregroundColor(textColor)
                .font(font)
                .font(.system(size: fontSize))
        }
    }
}

struct CustomNavigationBar: ViewModifier {
    var title: String
    
    func body(content: Content) -> some View {
        content
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text(title)
                        .foregroundColor(Color("textTitle"))
                        .font(.custom("titleNav", size: 18))
                }
            }
    }
}

//MARK: - View Custom
struct getImage: View {
    var image:String
    var body: some View {
        Image(systemName: image)
            .resizable()
            .frame(width: 24, height: 24)
    }
}


//MARK: - View ViewModifier
extension View {
    func customTextModifier(font: Font, colorT: Color, aligment:Alignment) -> some View {
        self.modifier(CustomTextModifier( font: font, colorT: colorT, alignment: aligment))
    }
    func customLabelModifier(font: Font, textColor: Color, iconColor: Color, fontSize: CGFloat) -> some View {
        self.modifier(CustomLabelModifier(font: font, textColor: textColor, iconColor: iconColor, fontSize: fontSize))
    }
 
    func customNavigationBar(title: String) -> some View {
        self.modifier(CustomNavigationBar(title: title))
    }

}

