//
//  ContentView.swift
//  H4XOR News
//
//  Created by Akash Yadav on 29/08/25.
//

import SwiftUI

struct ContentView: View {
    
    @ObservedObject var networkManager = NetworkManager()
    
    var body: some View {
        VStack {
            NavigationView{
                List(networkManager.posts){ post in
                    NavigationLink(destination: DetailView(url: post.url)) {
                        HStack {
                            Text(String(post.points))
                            Text(post.title)
                        }
                    }
                }
                .navigationTitle("N4XOR News")
            }
            .onAppear {
                self.networkManager.fetchData()
            }
        }
    }
}

#Preview {
    ContentView()
}


//let posts = [
//    Post(id: "1", title: "Post 1"),
//    Post(id: "2", title: "Post 2"),
//    Post(id: "3", title: "Post 3"),
//]
