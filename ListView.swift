//
//  ListView.swift
//  ToDoList
//
//  Created by Goru Saini on 06/11/25.


import SwiftUI

struct ListView: View {
    @Environment(ListViewModel.self) var listViewModel
    var body: some View {
        ZStack{
            if listViewModel.items.isEmpty {
                NoItemsView()
            }else {
                List{
                    ForEach(listViewModel.items){item in
                        ListRowView(item: item)
                            .onTapGesture {
                                withAnimation(.linear){
                                    listViewModel.updateItems(item: item)
                                }
                            }
                    }
                    .onDelete(perform: listViewModel.delete)
                    .onMove(perform: listViewModel.move)
                }
            }
        }
        .navigationTitle("To-Do List 📝")
        .toolbar{
            ToolbarItem(placement: .topBarLeading) {
                EditButton()
            }
            ToolbarItem(placement: .topBarTrailing) {
                NavigationLink("Add") {
                    AddView()
                }
            }
        }.accentColor(.blue)
    }
}

#Preview {
    NavigationStack{
        ListView()
    }.environment(ListViewModel())
}

