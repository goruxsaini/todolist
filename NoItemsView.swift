//
//  NoItemsView.swift
//  ToDoList
//
//  Created by Goru Saini on 09/11/25.
//

import SwiftUI

struct NoItemsView: View {
    @State var animate : Bool = false
    var body: some View {
        ScrollView{
            VStack(spacing:10) {
                Text("There are no items!!")
                    .font(.title)
                    .fontWeight(.semibold)
                Text("Are you a productive person? I think you should click the add button and add a bunch of Todo items in your list!")
                    .padding(20)
                NavigationLink {
                    AddView()
                } label: {
                    Text("Add Someting 🥳")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(height: 55)
                        .frame(maxWidth: .infinity)
                        .background(animate ? Color.red : Color.accentColor)
                        .cornerRadius(10)
                }
                .padding(.horizontal,animate ? 30 : 50)
                .shadow(
                    color: animate ? Color.red.opacity(0.7) : Color.accentColor.opacity(0.7),
                    radius: animate ? 10 : 15,
                    x: 0,
                    y: animate ? 10 : 20
                )
                .scaleEffect(animate ? 1.1 : 1.0)
                .offset(y: animate ? -7 : 0)

            }.frame(maxWidth: 400)
            .multilineTextAlignment(.center)
                .padding(40)
                .onAppear(perform: addAnimation)
        }
        .frame(maxWidth: .infinity,maxHeight: .infinity,alignment: .center)
    }
    func addAnimation(){
        guard !animate else {return}
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            withAnimation(
                Animation
                    .easeInOut(duration: 2.0)
                    .repeatForever()
            ) {
                animate.toggle()
            }
        }
    }
}

#Preview {
    NavigationStack {
        NoItemsView()
            .navigationTitle("title")
    }
}
