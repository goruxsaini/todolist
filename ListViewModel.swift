//
//  ListViewModel.swift
//  ToDoList
//
//  Created by Goru Saini on 08/11/25.
//

import Foundation
import SwiftUI
@Observable class ListViewModel {
    var items : [ItemModel] = []{
        didSet{
            saveItems()
        }
    }
    let itemsKey :String = "Items_key"
    init(){
        addItems()
    }
    func addItems(){
        guard
            let data = UserDefaults.standard.data(forKey: itemsKey),
            let savedItems = try?JSONDecoder().decode([ItemModel].self, from: data)
        else { return}
        self.items = savedItems
    }
    func delete(indexSet : IndexSet){
        items.remove(atOffsets: indexSet)
    }
    func move(from source: IndexSet, to destination: Int) {
        items.move(fromOffsets: source, toOffset: destination)
    }
    func addItem(title:String){
        let newItem = ItemModel(Title: title, isCompleted: false)
        items.append(newItem)
    }
    func updateItems(item:ItemModel){
        if let index = items.firstIndex(where: { $0.id == item.id}) {
            items[index] = item.updateCompletion()
        }
    }
    func saveItems(){
        if let encodedData = try? JSONEncoder().encode(items){
            UserDefaults.standard.set(encodedData, forKey: itemsKey)
        }
    }
}
