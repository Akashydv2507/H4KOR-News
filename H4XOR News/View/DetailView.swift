//
//  DetailView.swift
//  H4XOR News
//
//  Created by Akash Yadav on 30/08/25.
//

import SwiftUI

struct DetailView: View {
    
    let url: String?
    var body: some View {
        WebView(urlString: url)
    }
}

#Preview {
    DetailView(url:"https://www.google.com")
}


