# Brand Assets & Organization Avatar Setup

## Pixel-Art Logo

The **Vlang Science** pixel-art emblem lives in [`assets/`](assets/):

- [`assets/vlang-science-logo.svg`](assets/vlang-science-logo.svg) — Crisp 32×32 pixel-grid SVG (`shape-rendering="crispEdges"`)
- [`assets/vlang-science-logo.png`](assets/vlang-science-logo.png) — 512×512 nearest-neighbor PNG exported from the 32×32 pixel grid

### Palette

| Role | Hex |
|---|---|
| Slate background | `#0F172A` |
| Badge border | `#334155` |
| V-blue primary | `#5D87BF` |
| V-blue fold / deep | `#4B75B0` |
| V-blue highlight | `#8BB3E8` |
| Science teal primary | `#2DD4BF` |
| Science cyan core | `#99F6E4` |

## Setting the Organization Avatar (Manual Web UI Upload)

GitHub's REST API (`PATCH /orgs/vlang-science`) and GraphQL API do not expose a programmatic endpoint to upload or change an organization's avatar (`POST /orgs/vlang-science/avatar` returns `404 Not Found`, and `PATCH /orgs/vlang-science` ignores `avatar` / `avatar_url` fields). Organization avatars must be uploaded through the GitHub web UI by an organization owner:

1. Download or locate [`assets/vlang-science-logo.png`](assets/vlang-science-logo.png) (`512x512` PNG).
2. Open **Organization Profile Settings**:
   <https://github.com/organizations/vlang-science/settings/profile>
3. Under **Profile picture**, click **Upload new picture** and select `assets/vlang-science-logo.png`.
4. Confirm the square crop (no cropping needed for the 512×512 badge) and click **Set new profile picture**.
5. Click **Update profile** at the bottom of the page if prompted, then verify on <https://github.com/vlang-science> and via:

   ```bash
   gh api orgs/vlang-science --jq .avatar_url
   ```
