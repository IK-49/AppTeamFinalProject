//
//  IGDBService.swift
//  FinalProject
//
//  Created by ikhokhar on 11/29/26.
//


import Foundation

class IGDBService {
    static func searchGames(query: String) async -> [Game] {
        guard let url = URL(string: "https://api.igdb.com/v4/games") else { return [] }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue(Secrets.clientID, forHTTPHeaderField: "Client-ID")
        request.setValue("Bearer \(Secrets.accessToken)", forHTTPHeaderField: "Authorization")

        let cleanQuery = query.replacingOccurrences(of: "\"", with: "")
        let body = "search \"\(cleanQuery)\"; fields name, summary, cover.image_id, first_release_date, platforms.name; limit 20;"
        request.httpBody = body.data(using: .utf8)

        do {
            let (data, response) = try await URLSession.shared.data(for: request)

            if let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode != 200 {
                print("IGDB returned status \(httpResponse.statusCode)")
                return []
            }

            let games = try JSONDecoder().decode([Game].self, from: data)
            return games
        } catch {
            print("IGDB error: \(error)")
            return []
        }
    }
}
