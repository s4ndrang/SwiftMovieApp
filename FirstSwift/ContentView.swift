//
//  ContentView.swift
//  FirstSwift
//
//  Created by Sandra Ng on 2026-01-12.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView{
            Tab(Constants.homeString, systemImage: Constants.homeIconString) {
                HomeView()
            }.badge("3") //also HomeView().badge("3").tabItem {Label("Home", systemImage:"house")}
            Tab(Constants.upcomingString, systemImage: Constants.upcomingIconString) {
                UpcomingView()
            }
            Tab(Constants.searchString, systemImage: Constants.searchIconString) {
                SearchView()
            }
            Tab(Constants.downloadString, systemImage: Constants.downloadIconString) {
                DownloadView()
            }
        }
    }
}

#Preview {
    ContentView()
}
