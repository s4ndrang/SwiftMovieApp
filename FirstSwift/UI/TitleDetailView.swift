//
//  TitleDetailView.swift
//  FirstSwift
//
//  Created by Sandra Ng on 2026-02-06.
//

import SwiftUI
import SwiftData

struct TitleDetailView: View {
    let title: Title
    var titleName: String {
        return (title.name ?? title.title) ?? ""
    }
    let viewModel = ViewModel()
    @Environment(\.modelContext) var modelContext
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        GeometryReader {
            geo in
            switch viewModel.videoIdStatus {
            case .notStarted:
                EmptyView()
            case .fetching:
                ProgressView()
                    .frame(width: geo.size.width, height: geo.size.height)
            case .success:
                ScrollView(.vertical) {
                    LazyVStack(alignment: .leading) {
                        YoutubePlayer(videoId: viewModel.videoId)
                            .aspectRatio(1.3, contentMode: .fit)
                        Text((title.name ?? title.title) ?? "")
                            .padding(5)
                            .font(.title2)
                            .bold()
                        Text(title.overview ?? "")
                            .padding(5)
                        HStack {
                            Spacer()
                            Button {
                                //Title is now a class, the properties WITHIN the instance are still mutable with 'let'
                                let saveTitle = title
                                saveTitle.title = titleName
                                modelContext.insert(saveTitle)
                                try? modelContext.save()
                                dismiss()
                            } label: {
                                Text(Constants.downloadString)
                                    .ghostButton()
                            }
                            Spacer()
                        }
                    }
                }
            case .failed(let error):
                Text(error.localizedDescription)
                    .errorMessage()
                    .frame(width: geo.size.width, height: geo.size.height)
            }
        }
        //starts when the view is called and runs parallel to the UI
        .task {
            await viewModel.getVideoId(for: titleName)
        }
    }
}

#Preview {
    TitleDetailView(title: Title.previewTitles[0])
}
