//
//  AddEntriesView.swift
//  Assignment1-YashikaSaini
//
//  Created by Default User on 10/4/25.
//

import SwiftUI

struct AddEntriesView: View {
    
    @State var name : String = ""
    @State var email : String = ""
    @State var age : String = ""
    @State var address : String = ""
    @State private var selectedAvatar: String = ""
    @State private var showAlert = false
    
    
    let avatars = ["avatar1", "avatar2", "avatar3"]
    
    
    @Environment(\.managedObjectContext) var viewContext
    
    var body: some View {
        ZStack {
            Color.pink.opacity(0.1)
            
            VStack{
                Form{
                    Section(header: Text("Add New Profile")
                            .font(.headline)
                            .foregroundColor(.green)
                    ){
                        TextField("Name", text: $name)
                        TextField("Address", text: $address)
                        TextField("Email", text: $email)
                        TextField("Age", text: $age)
                    }
                    
                    Section(header: Text("Choose Avatar")
                            .font(.headline)
                            .foregroundColor(.purple)                    ) {
                        HStack {
                            ForEach(avatars, id: \.self) { avatar in
                                Image(avatar)
                                    .resizable()
                                    .frame(width: 60, height: 60)
                                    .onTapGesture {
                                        selectedAvatar = avatar
                                    }
                            }
                        }
                    }
                    
                    
                    
                    Section{
                        Button("Save"){
                            print("Saving")
                            addNewPerson()
                            showAlert = true
                        }
                        .alert(isPresented: $showAlert){
                            Alert(
                                title: Text("Thank you \(name) for your submission"),
                                dismissButton: .default(Text("OK"))
                            )
                        }
                    }
                    
                    
                }
            }.navigationTitle("Add New Profile")
        }
    }
    
    func addNewPerson(){
        let pers = PersistenceController.shared
        pers.saveEntry(n: name, e: email, a: age, addr: address, ava: selectedAvatar)
    }
}

#Preview {
    AddEntriesView()
}
