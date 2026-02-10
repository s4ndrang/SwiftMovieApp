//
//  YoutubePlayer.swift
//  FirstSwift
//
//  Created by Sandra Ng on 2026-02-07.
//

import SwiftUI
import WebKit

struct YoutubePlayer: UIViewRepresentable {
    let webView = WKWebView()
    let videoId: String
    let youtubeBaseURL = APIConfig.shared?.youtubeBaseURL
    
    func makeUIView(context: Context) -> WKWebView {
        webView
    }
    
    func updateUIView(_ webView: WKWebView, context: Context) {
        let html = """
         <!DOCTYPE html>
         <html>
         <head>
         <meta name="viewport" content="width=device-width, initial-scale=1.0">
         <style>
         html, body {
             margin: 0;
             padding: 0;
             width: 100%;
             height: 100%;
             background-color: black;
         }
         iframe {
             width: 100%;
             height: 100%;
             border: 0;
         }
         </style>
         </head>
         <body>
         <iframe
             src="https://www.youtube.com/embed/\(videoId)?playsinline=1"
             allow="accelerometer; autoplay; encrypted-media; picture-in-picture"
             allowfullscreen>
         </iframe>
         </body>
         </html>
        """

        webView.loadHTMLString(html, baseURL: URL(string: youtubeBaseURL ?? ""))
    }
    
        
    /*func updateUIView(_ uiView: UIViewType, context: Context) {
        guard let baseURLString = youtubeBaseURL,
              let baseURL = URL(string: baseURLString) else {return}
        let fullURL = baseURL.appending(path: videoId)
        webView.load(URLRequest(url: fullURL))
    }*/
}

#Preview {
    YoutubePlayer(videoId: "6txjTWLoSc8")
}

/* THIS WORKS BUT THE VIDEO PLAYS WITHIN THE WEBVIEW (InlineMediaPlayback)
 
 func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.allowsInlineMediaPlayback = true
        config.mediaTypesRequiringUserActionForPlayback = []

        let webView = WKWebView(frame: .zero, configuration: config)
        webView.scrollView.isScrollEnabled = false
        webView.backgroundColor = .black
        webView.isOpaque = false

        return webView
    }*/
