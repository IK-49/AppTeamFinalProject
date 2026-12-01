//
//  Status.swift
//  FinalProject
//
//  Created by ikhokhar on 11/28/26.
//


import Foundation

enum Status: String, Codable, CaseIterable, Identifiable {
    case playing, completed, onHold, dropped, planned

    var id: String { rawValue }

    var title: String {
        switch self {
        case .playing: return "Playing"
        case .completed: return "Completed"
        case .onHold: return "On Hold"
        case .dropped: return "Dropped"
        case .planned: return "Planned"
        }
    }
}
