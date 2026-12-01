//
//  LibraryEntry.swift
//  FinalProject
//
//  Created by ikhokhar on 11/28/26.
//


import Foundation

struct LibraryEntry: Codable, Identifiable, Equatable {
    var id: Int { game.id }
    let game: Game
    var status: Status
    var rating: Double = 0
}
