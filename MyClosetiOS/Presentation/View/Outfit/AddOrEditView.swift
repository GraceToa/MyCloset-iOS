//
//  AddOrEditView.swift
//  MyClosetiOS
//
//  Created by Grace Toa on 14/11/24.
//

import SwiftUI
import SwiftData

struct SeasonOrOcassionView: View {
    @State var isEdit:Bool

    var body: some View {
        VStack(spacing:-20) {
            ZStack{
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .fill(Color(Constants.colorOne))
                    .frame(width: 350, height: 90)
                VStack (alignment: .leading,spacing: -20){
                    Text("What season of the year will you use it? ")
                        .customTextModifier(
                            font: .title3,
                            colorT:.secondary,
                            aligment: .leading)
                    CreateDropdown(
                        dropdownList: SeasonM.allCases.map { $0.rawValue },
                        tag: 0,
                        isEdit: isEdit
                    )
                }.padding(
                    EdgeInsets(
                        top: 10,
                        leading: 10,
                        bottom: 10,
                        trailing: 10)
                )
            }
            ZStack{
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .fill(Color(Constants.colorOne))
                    .frame(width: 350, height: 70)
                VStack(alignment: .leading,spacing: -20) {
                    Text("What occasion will you use it for?")
                        .customTextModifier(
                            font: .title3,
                            colorT:.secondary,
                            aligment: .leading)
                    CreateDropdown(
                        dropdownList: OcassionM.allCases.map { $0.rawValue },
                        tag: 1,
                        isEdit:  isEdit
                    )
                }
            }.padding(EdgeInsets(top: 10, leading: 10, bottom: 0, trailing: 10))
        }
    }
}

struct CreateDropdown: View {
    @EnvironmentObject var itemVModel: OutifitItemsViewModel
    @State private var isExpanded = false
    @State private var selectOption = ""
    @State var dropdownList:[ String]
    @State var tag:Int
    @State var isEdit:Bool
    
    var body: some View {
        Button(action: {
            withAnimation {
                isExpanded.toggle()
            }
        }) {
            HStack {
                Text(selectOption)
                    .foregroundColor(.primary)
                Spacer()
                Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                    .foregroundColor(.black)
            }
            .padding()
            .cornerRadius(5)
        }.onAppear{
            if isEdit {
                if tag == 0 {
                    selectOption = itemVModel.season
                }else {
                    selectOption = itemVModel.ocassion
                }
            }
        }
        if isExpanded {
            VStack {
                ForEach(dropdownList, id: \.self) { option in
                    Button(action: {
                        withAnimation {
                            selectOption = option
                            isExpanded = false
                        }
                    }) {
                        Text(option)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.white)
                            .foregroundColor(.black)
                    }
                    .cornerRadius(5)
                }
            }.onDisappear{
                if tag == 0 {
                    itemVModel.season = selectOption
                }else {
                    itemVModel.ocassion = selectOption
                }
            }
            .cornerRadius(5)
            .shadow(radius: 5)
        }
    }
}

struct NoteView:View {
    @EnvironmentObject var itemVModel: OutifitItemsViewModel
    @State var note:String = ""
    @State var isEdit:Bool
    
    var body: some View {
        ZStack{
            RoundedRectangle(
                cornerRadius: 20,
                style: .continuous)
            .fill(Color(Constants.colorOne))
            .frame(width: 350, height: 90)
               
            VStack (alignment: .leading,spacing: -10) {
                Text("Do you want to add a note?* ")
                    .customTextModifier(
                        font: .title3,
                        colorT:.secondary,
                        aligment: .leading
                    )
                TextField("Optional", text: $note)
                    .keyboardType(.alphabet)
                    .disableAutocorrection(true)
                    .font(.caption)
                    .padding()
                    .cornerRadius(5)
                    .onChange(of: note) {
                        itemVModel.note = note
                    }
            }
        }
        .padding(
            EdgeInsets(
                top:-5,
                leading: 10,
                bottom: 10,
                trailing: 10)
        )
        .onAppear{
            if isEdit {
                note = itemVModel.note
            }
        }
    }
}
