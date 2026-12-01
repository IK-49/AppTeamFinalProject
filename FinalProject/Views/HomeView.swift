//
//  HomeView.swift
//  FinalProject
//
//  Created by ikhokhar on 11/30/26.
//

import SwiftUI

struct HomeView: View {
    @State private var entries: [LibraryEntry] = LibraryStorage.load()
    @State private var showingSearch = false

    var body: some View {
        NavigationStack {
            List {
                ForEach(Status.allCases) { status in
                    if entries.contains(where: { $0.status == status }) { // remove if i want all 5 sections visible at all time
                        Section(status.title) {
                            ForEach(entries) { entry in
                                if entry.status == status {
                                    NavigationLink(value: entry.id) {
                                        HStack {
                                            GameRowView(game: entry.game)
                                            Spacer()
                                            Text("\(entry.rating.formatted())/10")
                                                .font(.subheadline)
                                                .foregroundStyle(.secondary)
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("My Games")
            .navigationDestination(for: Int.self) { id in
                if let index = entries.firstIndex(where: { $0.id == id }) {
                    DetailView(entry: $entries[index])
                }
            }
            .toolbar {
                Button {
                    showingSearch = true
                } label: {
                    Image(systemName: "plus")
                }
            }
            .sheet(isPresented: $showingSearch) {
                SearchView(entries: $entries)
            }
            .overlay {
                if entries.isEmpty {
                    ContentUnavailableView(
                        "No Games Yet",
                        systemImage: "gamecontroller",
                        description: Text("Tap + to add a game.")
                    )
                }
            }
            .onChange(of: entries) { _, newEntries in
                            LibraryStorage.save(newEntries)
                        }
        }
    }
}

#Preview {
    HomeView()
}
