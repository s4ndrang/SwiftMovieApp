//
//  HomeView.swift
//  FirstSwift
//
//  Created by Sandra Ng on 2026-02-01.
//

import SwiftUI
import SwiftData

struct HomeView: View {
    var heroTestTitle = Constants.testTitleUrl
    let viewModel = ViewModel()
    @State private var titleDetailPath = NavigationPath() //Navigation stack
    @Environment(\.modelContext) var modelContext
    
    //all views load asynchronously
    var body: some View {
        NavigationStack(path: $titleDetailPath) {
            GeometryReader {
                geo in
                ScrollView(.vertical) {
                    switch viewModel.homeStatus {
                    case .notStarted:
                        EmptyView()
                    case .fetching:
                        ProgressView().frame(width: geo.size.width, height: geo.size.height)
                    case .success:
                        LazyVStack {
                            AsyncImage(url: URL(string: viewModel.heroTitle.posterPath ?? "")) { image in
                                image
                                    .resizable()
                                    .scaledToFit()
                                    .overlay {
                                        LinearGradient(
                                            stops: [Gradient.Stop(color: .gradient, location: 0), Gradient.Stop(color: .clear, location: 0.02),
                                                    Gradient.Stop(color: .clear, location: 0.8), Gradient.Stop(color: .gradient, location: 1)],
                                            startPoint: .top,
                                            endPoint: .bottom)
                                    }
                            } placeholder: {
                                ProgressView() //progress image while image is loading
                            }.frame(width: geo.size.width, height: geo.size.height * 0.85)
                            
                            
                            HStack {
                                Button {
                                    titleDetailPath.append(viewModel.heroTitle)
                                } label: {
                                    Text(Constants.playString)
                                        .ghostButton() //Command + click to see ghostButton
                                }
                                Button {
                                    modelContext.insert(viewModel.heroTitle)
                                    try? modelContext.save()
                                } label: {
                                    Text(Constants.downloadString)
                                        .ghostButton()
                                }
                            }
                            
                            HorizontalListView(header: Constants.trendingMovieString, titles: viewModel.trendingMovies) { title in
                                titleDetailPath.append(title)
                            }
                            HorizontalListView(header: Constants.trendingTvString, titles: viewModel.trendingTv) { title in
                                titleDetailPath.append(title)

                            }
                            HorizontalListView(header: Constants.topRatedMovieString, titles: viewModel.topratedMovies) { title in
                                titleDetailPath.append(title)
                            }
                            HorizontalListView(header: Constants.topRatedTvString, titles: viewModel.topratedTv) { title in
                                titleDetailPath.append(title)
                            }
                        }
                    case .failed(let error):
                        Text(error.localizedDescription)
                            .errorMessage()
                            .frame(width: geo.size.width, height: geo.size.height)
                    }
                    
                }
                //get the data without blocking the UI
                .task {
                    await viewModel.getTitles()
                }
                .navigationDestination(for: Title.self) {
                    title in TitleDetailView(title: title)
                }
            }
        }
    }
}

#Preview {
    HomeView()
}




