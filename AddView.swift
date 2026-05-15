//
//  AddView.swift
//  ToDoList
//
//  Created by Goru Saini on 07/11/25.
//

import SwiftUI

struct AddView: View {
    @Environment(\.dismiss) var dismiss
    @Environment(ListViewModel.self) var listViewModel
    @State private var textFieldtxt : String = ""
    @State var alertTitle : String = ""
    @State var showAlert : Bool = false
    var body: some View {
        ScrollView{
            VStack{
                TextField("Type something here...", text: $textFieldtxt)
                    .padding(.horizontal)
                    
                    .frame(height: 55)
                    .background(Color.secondary.opacity(0.3))
                    .cornerRadius(10)
                Button {
                    saveButtonPressed() 
                } label: {
                    Text("Save".uppercased())
                        .foregroundStyle(.white)
                        .font(.headline)
                        .fontWeight(.semibold)
                        .frame(height: 55)
                        .frame(maxWidth: .infinity)
                        .background(.blue)
                        .cornerRadius(10)
                }

                    
            }.padding(.horizontal)
            .navigationTitle("Add an Item 🖊️")
            .alert(alertTitle, isPresented: $showAlert) {
                Button("Ok",role: .cancel){}
            }
        }
    }
    func saveButtonPressed(){
        if textIsAppropriate() {
            listViewModel.addItem(title: textFieldtxt)
            dismiss()
        }
    }
    func textIsAppropriate() -> Bool{
        if textFieldtxt.count<3{
            alertTitle = "Your new task must be at least 3 characters long! ❌"
            showAlert.toggle()
            return false
        }
        return true
    }
}

#Preview {
    NavigationStack{
        AddView()
    }
    .environment(ListViewModel())
}
