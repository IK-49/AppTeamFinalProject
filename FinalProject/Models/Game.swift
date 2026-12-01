//
//  Game.swift
//  FinalProject
//
//  Created by ikhokhar on 11/28/26.
//


import Foundation

struct Game: Codable, Identifiable, Equatable {
    let id: Int
    let name: String
    let summary: String?
    let cover: Cover?
    let firstReleaseDate: Int?
    let platforms: [Platform]?

    enum CodingKeys: String, CodingKey {
        case id, name, summary, cover, platforms
        case firstReleaseDate = "first_release_date"
    }

    var coverURL: URL? {
        guard let imageId = cover?.imageId else { return nil }
        return URL(string: "https://images.igdb.com/igdb/image/upload/t_cover_big/\(imageId).jpg")
    }

    var releaseYear: String {
        guard let timestamp = firstReleaseDate else { return "Unknown" }
        let date = Date(timeIntervalSince1970: TimeInterval(timestamp))
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(identifier: "UTC") ?? .current
        return String(calendar.component(.year, from: date))
    }
    
    var platformNames: String {
        guard let platforms, !platforms.isEmpty else { return "Unknown platforms" }
        return platforms.map { $0.name }.joined(separator: ", ")
    }
}

struct Cover: Codable, Equatable {
    let imageId: String

    enum CodingKeys: String, CodingKey {
        case imageId = "image_id"
    }
}

struct Platform: Codable, Equatable {
    let name: String
}
