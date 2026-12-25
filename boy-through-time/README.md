# A Boy Through Time

Ari is a fictional character in a time-based developmental simulation.

## Run locally
Open `index.html` in a modern browser. No build step is required.

## Features
- Responsive dark interface with an animated CSS character
- Accelerated or real-time developmental age
- Developmental stages and milestone timeline
- Conversation and memory journal stored in browser localStorage
- Pause/resume, rename, reset, and JSON export

## Important limitations
This first version uses scripted, age-aware replies rather than a live AI model. It does not claim consciousness, feelings, or independent awareness. Browser localStorage is device/browser-specific and is not cloud sync. Developmental time catches up when the page is reopened; no background process is running while the page is closed.

## Publish
The repository workflow in `.github/workflows/ari-pages.yml` publishes this folder as a GitHub Pages site. Enable GitHub Pages in repository Settings if required, using GitHub Actions as the source.
