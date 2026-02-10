//
//  UpcomingView.swift
//  FirstSwift
//
//  Created by Sandra Ng on 2026-02-07.
//

import SwiftUI

struct UpcomingView: View {
    let viewModel = ViewModel()
    //@State private var titleDetailPath = NavigationPath() //Navigation stack
    
    var body: some View {
        NavigationStack { //parent: NavStack, child: NavLink
            GeometryReader { geo in
                switch viewModel.upcomingStatus {
                case .notStarted:
                    EmptyView()
                case .fetching:
                    ProgressView()
                        .frame(width: geo.size.width, height: geo.size.height)
                case .success:
                    VerticalListView(titles: viewModel.upcomingMovies, canDelete: false)
                case .failed(let error):
                    Text(error.localizedDescription)
                        .errorMessage()
                        .frame(width: geo.size.width, height: geo.size.height)
                }
            }
            .task {
                await viewModel.getUpcomingMovies()
            }
            /*.navigationDestination(for: Title.self) {
                title in TitleDetailView(title: title)
            }*/
        }
    }
}

#Preview {
    UpcomingView()
}
