//
//  GameRowView.swift
//  FinalProject
//
//  Created by ikhokhar on 11/30/26.
//


import SwiftUI
import Playgrounds

struct GameRowView: View {
    let game: Game

    var body: some View {
        HStack(spacing: 12) {
            AsyncImage(url: game.coverURL) { image in
                image
                    .resizable()
                    .scaledToFill()
            } placeholder: {
                Color.gray.opacity(0.3)
            }
            .frame(width: 50, height: 70)
            .clipShape(RoundedRectangle(cornerRadius: 6))

            VStack(alignment: .leading, spacing: 4) {
                Text(game.name)
                    .font(.headline)
                    .lineLimit(2)
                Text(game.releaseYear)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Text(game.platformNames)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }
        }
    }
}

#Preview {
    List {
        GameRowView(game: Game(
            id: 1022,
            name: "The Legend of Zelda",
            summary: "The first title in the Zelda series.",
            cover: Cover(imageId: "co1uii"),
            firstReleaseDate: 509328000,
            platforms: [Platform(name: "Nintendo Entertainment System"), Platform(name: "Wii U")]
        ))

        GameRowView(game: Game(
            id: 1,
            name: "Missing Data Game",
            summary: nil,
            cover: nil,
            firstReleaseDate: nil,
            platforms: nil
        ))
    }
}
