//
//  PostData.swift
//  H4XOR News
//
//  Created by Akash Yadav on 29/08/25.
//

import Foundation

struct Results: Decodable {
    let hits : [Post]
}

struct Post: Decodable, Identifiable {
    var id: String{
        return objectID
    }
    let objectID: String
    let points: Int
    let title: String
    let url: String?
}
