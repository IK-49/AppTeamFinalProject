Title: MyGameList

Description: Game collection app where users can update rating and organize into different play statuses. Help gamers track their catalogs across multiple platforms and provide ratings. 

Tools Used: Swift + SwiftUI, IGDB API

Features Implemented:
1. Search for games using the IGDB API (cover art, release year, platforms)
2. Add games to your library with a status: Playing, Completed, On Hold, Dropped, or Planned
3. Home screen grouped into sections by status
4. Detail view to change a game's status and rate it from 0 to 10
5. Library is saved to a JSON file and reloads when the app opens

Screenshots / Demo:

<img src="Screenshots/home.png" width="250"> <img src="Screenshots/search.png" width="250"> <img src="Screenshots/details.png" width="250">

Obstacles:
1. Setting up IGDB authentication through Twitch (Client ID and access token)
2. Decoding IGDB's nested data (covers, platforms) and converting release dates from Unix timestamps
3. Keeping the API token out of the public GitHub repo

Future Additions:
1. Trending / Explore games page
2. Find similar games when you click a individual game
3. Ability to remove games from your library
