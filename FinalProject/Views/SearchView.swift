//
//  SearchView.swift
//  FinalProject
//
//  Created by ikhokhar on 11/30/26.
//


import SwiftUI

struct SearchView: View {
    @Binding var entries: [LibraryEntry]
    @Environment(\.dismiss) private var dismiss

    @State private var searchText = ""
    @State private var results: [Game] = []
    @State private var isLoading = false

    var body: some View {
        NavigationStack {
            VStack {
                TextField("Search games", text: $searchText)
                    .textFieldStyle(.roundedBorder)
                    .submitLabel(.search)
                    .onSubmit { search() }
                    .padding()

                if isLoading {
                    ProgressView()
                    Spacer()
                } else {
                    List {
                        ForEach(results) { game in
                            HStack {
                                GameRowView(game: game)
                                Spacer()
                                if isInLibrary(game) {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundStyle(.green)
                                        .font(.title2)
                                } else {
                                    Menu {
                                        ForEach(Status.allCases) { status in
                                            Button(status.title) {
                                                add(game, as: status)
                                            }
                                        }
                                    } label: {
                                        Image(systemName: "plus.circle")
                                            .font(.title2)
                                    }
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Add Game")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }

    // helpers
    
    private func search() {
        let text = searchText.trimmingCharacters(in: .whitespaces)
        guard !text.isEmpty else { return }

        isLoading = true
        Task {
            results = await IGDBService.searchGames(query: text)
            isLoading = false
        }
    }

    private func isInLibrary(_ game: Game) -> Bool {
        entries.contains { $0.game.id == game.id }
    }

    private func add(_ game: Game, as status: Status) {
        entries.append(LibraryEntry(game: game, status: status))
    }
}
