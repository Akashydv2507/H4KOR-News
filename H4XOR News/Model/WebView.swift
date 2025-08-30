//
//  WebView.swift
//  H4XOR News
//
//  Created by Akash Yadav on 30/08/25.
//

import Foundation
import WebKit
import SwiftUI



struct WebView: UIViewRepresentable {
    
    var urlString: String?
    
    func makeUIView(context: Context) -> WKWebView {
        return WKWebView()
    }
    func updateUIView(_ uiView: WKWebView, context: Context) {
        if let safeString = urlString{
            if let url = URL(string: safeString){
                let request = URLRequest(url:url)
                uiView.load(request)
            }
        }
    }
}
