//
//  ContentView.swift
//  FriendFace
//
//  Created by Дарья on 07.08.2025.
//

import SwiftUI

struct ContentView: View {
    @State private var users = [User]()
    
    var body: some View {
        List(users, id: \.id) {
                Text($0.name)

        }
        .task {
            await loadData()
        }
    }
    
    func loadData() async {
        guard let url = URL(string: "https://www.hackingwithswift.com/samples/friendface.json") else {
            print("Invalid URL")
            return
        }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .iso8601
            
            if let decodedUsers = try? decoder.decode([User].self, from: data) {
                users = decodedUsers
            } else {
                print("Failed to decode")
            }
        } catch {
            print("Invalid Data")
        }
    }
}

#Preview {
    ContentView()
}
