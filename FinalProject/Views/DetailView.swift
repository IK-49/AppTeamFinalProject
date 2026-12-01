//
//  DetailView.swift
//  FinalProject
//
//  Created by ikhokhar on 12/1/26.
//


import SwiftUI

struct DetailView: View {
    @Binding var entry: LibraryEntry
    @FocusState private var ratingFocused: Bool

    var body: some View {
        Form {
            Section {
                GameRowView(game: entry.game)
            }

            Section("My Progress") {
                Picker("Status", selection: $entry.status) {
                    ForEach(Status.allCases) { status in
                        Text(status.title).tag(status)
                    }
                }
                .pickerStyle(.menu)

                HStack {
                    Text("Rating")
                    Spacer()
                    TextField("0", value: $entry.rating, format: .number)
                        .keyboardType(.decimalPad)
                        .multilineTextAlignment(.trailing)
                        .frame(width: 60)
                        .focused($ratingFocused)
                    Text("/ 10")
                }
            }

            Section("Summary") {
                Text(entry.game.summary ?? "No summary available.")
            }
        }
        .navigationTitle(entry.game.name)
        .navigationBarTitleDisplayMode(.inline)
        .onChange(of: entry.rating) { _, newValue in
            entry.rating = min(max(newValue, 0), 10)
        }
        .toolbar {
            ToolbarItemGroup(placement: .keyboard) {
                Spacer()
                Button("Done") {
                    ratingFocused = false
                }
            }
        }
    }
}

#Preview {
    @Previewable @State var entry = LibraryEntry(
        game: Game(
            id: 1022,
            name: "The Legend of Zelda",
            summary: "The first title in the Zelda series.",
            cover: Cover(imageId: "co1uii"),
            firstReleaseDate: 509328000,
            platforms: [Platform(name: "Nintendo Entertainment System")]
        ),
        status: .playing
    )

    NavigationStack {
        DetailView(entry: $entry)
    }
}
