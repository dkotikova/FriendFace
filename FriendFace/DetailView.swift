//
//  DetailView.swift
//  FriendFace
//
//  Created by Дарья on 08.08.2025.
//

import SwiftUI

struct DetailView: View {
    let user: User
    
    var body: some View {
        List {
            Section {
                Grid(alignment: .leading) {
                    GridRow {
                        Text("Age:")
                            .font(.headline)
                        Text("\(user.age)")
                    }
                    
                    GridRow {
                        Text("Company:")
                            .font(.headline)
                        Text("\(user.company)")
                    }
                }
            }
            
            Section("Contact Info") {
                Grid(alignment: .leading) {
                    GridRow {
                        Text("Email:")
                            .font(.headline)
                        Text("\(user.email)")
                    }
                    
                    GridRow {
                        Text("Address:")
                            .font(.headline)
                        Text("\(user.address)")
                            .padding(.vertical)
                    }
                }
            }
            
            Section("About") {
                    Text("\(user.about)")
            }
            
            Section {
                Grid(alignment: .leading) {
                    GridRow {
                        Text("Registered:")
                            .font(.headline)
                        Text("\(user.registered, style: .date)")
                    }
                    
                    GridRow {
                        Text("Tags:")
                            .font(.headline)
                        Text("\(user.tags.joined(separator: ", "))")
                            .padding(.vertical)
                    }
                    
                }
            }
        }
                .navigationTitle(user.name)
                .navigationBarTitleDisplayMode(.inline)
        
    }
}

#Preview {
    let example = User(
        id: UUID(),
        isActive: true,
        name: "Example User",
        age: 30,
        company: "Example Company",
        email: "example@example.com",
        address: "Example Street",
        about: "This is preview user for SwiftUI preview.",
        registered: Date(),
        tags: ["example", "preview"],
        friends: [
            Friend(id: UUID(), name: "John Doe"),
            Friend(id: UUID(), name: "Jane Doe")
        ]
    )
    DetailView(user: example)
}
