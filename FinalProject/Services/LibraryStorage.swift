//
//  LibraryStorage.swift
//  FinalProject
//
//  Created by ikhokhar on 12/1/26.
//


import Foundation

class LibraryStorage {
    static let fileURL = URL.documentsDirectory.appending(path: "library.json")

    static func load() -> [LibraryEntry] {
        guard FileManager.default.fileExists(atPath: fileURL.path()) else { return [] }

        do {
            let data = try Data(contentsOf: fileURL)
            let entries = try JSONDecoder().decode([LibraryEntry].self, from: data)
            return entries
        } catch {
            print("Load error: \(error)")
            return []
        }
    }

    static func save(_ entries: [LibraryEntry]) {
        do {
            let data = try JSONEncoder().encode(entries)
            try data.write(to: fileURL, options: .atomic)
        } catch {
            print("Save error: \(error)")
        }
    }
}
