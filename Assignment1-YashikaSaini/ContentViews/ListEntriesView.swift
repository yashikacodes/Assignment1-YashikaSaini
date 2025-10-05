//
//  ListEntriesView.swift
//  Assignment1-YashikaSaini
//
//  Created by Default User on 10/4/25.
//

import SwiftUI

struct EntriesRow: View{
    var person : Entries
    var body: some View{
            VStack{
                Text(person.name ?? "No Name Given")
                    .font(.headline)
                    .foregroundColor(.purple)
                    .frame(width: 300, height: 30, alignment: .leading)
                Text(person.address ?? "No Address Given")
                    .font(.subheadline)
                    .foregroundColor(.teal)
                    .frame(width: 300, height: 30, alignment: .leading)
                Text(person.email ?? "No Email Given")
                    .font(.subheadline)
                    .foregroundColor(.green)
                    .frame(width: 300, height: 30, alignment: .leading)
                Text(person.age ?? "No Age Given")
                    .font(.subheadline)
                    .foregroundColor(.orange)
                    .frame(width: 300, height: 30, alignment: .leading)
                
                if let avatar = person.avatar, !avatar.isEmpty {
                    Image(avatar)
                        .resizable()
                        .frame(width: 60, height: 60)
                } else {
                    Text("No Avatar Given")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                        .frame(width: 300, height: 30, alignment: .leading)
                }
            }
    }
}

struct ListEntriesView: View {
    
    @Environment(\.managedObjectContext) var context
    
    @FetchRequest(
        entity: Entries.entity(),
        sortDescriptors: [NSSortDescriptor(keyPath: \Entries.name, ascending: true)]
    ) var people : FetchedResults<Entries>
    
    @State private var showDeleteAlert = false
    
    var body: some View {
        ZStack {
            Color.pink.opacity(0.1)
                .ignoresSafeArea()
            
            List(people, id:\.self){ p in
                EntriesRow(person : p)
                    .swipeActions(edge: .trailing){
                        Button{
                            print("Deleted")
                            context.delete(p)
                            try? context.save()
                            showDeleteAlert = true
                            
                        } label: {
                            Label("Delete", systemImage: "trash")
                        }.tint(.red)
                    }
            }
            .navigationTitle("List of Profiles")
            .alert(isPresented: $showDeleteAlert) {
                Alert(
                    title: Text("Deleted"),
                    message: Text("The record has been successfully deleted."),
                    dismissButton: .default(Text("OK"))
                )
            }
        }
    }
}

#Preview {
    ListEntriesView()
}
