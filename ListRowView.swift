//
//  ListRowView.swift
//  ToDoList
//
//  Created by Goru Saini on 06/11/25.
//

import SwiftUI

struct ListRowView:View {
    let item : ItemModel
    var body: some View {
        HStack{
            Image(systemName: item.isCompleted ? "checkmark.circle" : "circle")
                .foregroundStyle(item.isCompleted ? Color.green : Color.red)
            Text(item.Title)
            Spacer()
        }
        .font(.title2)
        .padding(.vertical,8)
    }

}

#Preview {
    Group{
            ListRowView(item: ItemModel(Title: "This is the first item", isCompleted: false))
            ListRowView(item: ItemModel(Title: "This is the second item", isCompleted: true))
    }

}
