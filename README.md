# mehefil. — Clean Rebuild v3

## Test
Do **not** test with `file:///.../index.html` for the YouTube player. Upload the folder to GitHub Pages and test over `https://`.

## Features
- 15 Mehefils
- 4 scene themes per Mehefil
- 60 local WebP theme assets in `assets/themes/<mehefil>/`
- YouTube IFrame API playlist playback
- Random Start Mehfil
- Next / Previous
- YouTube-rejected videos are skipped
- Video / Audio visual mode switch
- Searchable Mehefil catalogue
- Reactions + Mehefil Meter
- Mobile responsive layout

## Playlist note
Playlist IDs are centralized in `index.html` inside `MEHFILS`. Daru uses the playlist supplied for the project. Other mood playlists are suitable provisional public YouTube Music playlists and can be replaced one-by-one later. The 60s playlist currently uses the 90s public playlist as a temporary fallback because a clean public 60s YouTube Music playlist ID was not verified during this build.

## Audio note
Audio Mode does **not** extract an MP3 from YouTube. It hides the visual player while the YouTube player continues supplying audio. Lock-screen/background playback is controlled by YouTube, the browser, and the device; the site cannot guarantee it.

## GitHub Pages
Replace `index.html` and the `assets` folder in the existing `Mehefil` repository, then open:
`https://akshayshah23.github.io/Mehefil/`
