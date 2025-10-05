//
//  ContentView.swift
//  Assignment1-YashikaSaini
//
//  Created by Default User on 10/4/25.
//

import SwiftUI
import CoreData

struct ContentView: View {
    @Environment(\.managedObjectContext) private var viewContext

    var body: some View {
        NavigationView {
            
            ZStack{
                Image("backgroundimg")
                .resizable()
                .scaledToFill()
                .edgesIgnoringSafeArea(.all)
                
                
                VStack{
                    
                    Text("Profile App")
                        .font(.largeTitle)
                        .bold()
                        .padding(50)
                    
                    NavigationLink(destination: AddEntriesView()){
                        Text("Add Profiles")
                            .padding(20)
                            .background(Color.white)
                            .cornerRadius(12)
                    }
                    
                    NavigationLink(destination: ListEntriesView()){
                        Text("View Profiles")
                            .padding(20)
                            .background(Color.white)
                            .cornerRadius(12)
                    }
                    
                }
            }
        }
    }
}

#Preview {
    ContentView().environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}
