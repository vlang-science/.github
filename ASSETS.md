# Brand Assets & Organization Avatar Setup

## Pixel-Art Logo

The **Vlang Science** pixel-art emblem unifies the V language geometric `V` with VSL's interlocking atomic orbitals and VTL's hexagonal tensor-circuit motif on a crisp 128×128 pixel grid, living in [`assets/`](assets/):

- [`assets/vlang-science-logo.svg`](assets/vlang-science-logo.svg) — Crisp 128×128 pixel-grid SVG (`shape-rendering="crispEdges"`)
- [`assets/vlang-science-logo.png`](assets/vlang-science-logo.png) — 512×512 nearest-neighbor PNG exported directly from the 128×128 pixel grid

### Palette

| Role | Hex |
|---|---|
| Obsidian-navy background | `#0D1321` |
| V-blue primary | `#3B82F6` |
| V-blue deep fold | `#1E3A8A` |
| Atomic orbital mint | `#4ADE80` |
| Orbital & tensor cyan | `#38BDF8` |
| Orbital violet | `#A78BFA` |
| Tensor spark coral-gold | `#FB923C` |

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
