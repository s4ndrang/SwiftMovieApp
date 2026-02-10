//
//  YoutubeSearchResponse.swift
//  FirstSwift
//
//  Created by Sandra Ng on 2026-02-07.
//

import Foundation

struct YoutubeSearchResponse: Codable {
    let items: [ItemProperties]?
}

struct ItemProperties: Codable {
    let id: IdProperties?
}

struct IdProperties: Codable {
    //Optional in case db returns nil
    let videoId: String?
}
