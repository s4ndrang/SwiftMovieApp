//
//  HorizontalListView.swift
//  FirstSwift
//
//  Created by Sandra Ng on 2026-02-05.
//

import SwiftUI

struct HorizontalListView: View {
    let header : String
    let titles : [Title]
    let onSelect : (Title) -> Void
    
    var body: some View {
        VStack(alignment : .leading) {
            Text(header)
                .font(.title)
            ScrollView (.horizontal) {
                LazyHStack {
                    ForEach(titles) { title in
                        AsyncImage(url: URL(string: title.posterPath ?? "")) {  image in //or default URL instead of empty string
                            image
                                .resizable()
                                .scaledToFit()
                                .clipShape(RoundedRectangle(cornerRadius: 10))
                        } placeholder: {
                            ProgressView()
                        }
                        .frame(width: 120, height: 200)
                        .onTapGesture {
                            onSelect(title)
                        }
                    }
                }
            }
        }
        .frame(height: 250) //max height 250
        .padding(10)
    }
}

#Preview {
    HorizontalListView(header: Constants.trendingMovieString, titles: Title.previewTitles) { title in
        
    }
}
