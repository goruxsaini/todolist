//
//  ItemModel.swift
//  ToDoList
//
//  Created by Goru Saini on 07/11/25.
//

import Foundation
struct ItemModel:Identifiable,Codable {
    let id : String
    let Title : String
    let isCompleted : Bool
    init(id: String = UUID().uuidString ,Title: String, isCompleted: Bool){
        self.id = id
        self.Title = Title
        self.isCompleted = isCompleted
    }
    func updateCompletion()->ItemModel{
        return ItemModel(id: id, Title: Title, isCompleted: !isCompleted)
    }
}
