# Brand Assets & Organization Avatar Setup

## Unified Pixel-Art Brand Suite (128×128 Grid → 512×512 PNG & `crispEdges` SVG)

All three **Vlang Science** emblems share one cohesive obsidian-navy (`#0D1321`) geometric pixel-art crest language that visually encodes our layered architecture:

<table>
  <tr>
    <td align="center" width="33%">
      <img src="assets/vlang-science-logo.png" width="128" height="128" alt="Vlang Science org logo"><br>
      <strong>Vlang Science (Org)</strong><br>
      <sub>Atomic orbits + hexagonal tensor crest</sub>
    </td>
    <td align="center" width="33%">
      <img src="assets/vsl-logo.png" width="128" height="128" alt="VSL logo"><br>
      <strong>VSL</strong><br>
      <sub>Interlocking atomic orbits &amp; scientific core</sub>
    </td>
    <td align="center" width="33%">
      <img src="assets/vtl-logo.png" width="128" height="128" alt="VTL logo"><br>
      <strong>VTL</strong><br>
      <sub>Hexagonal N-D tensor &amp; neural circuit</sub>
    </td>
  </tr>
</table>

- **Organization:** [`assets/vlang-science-logo.png`](assets/vlang-science-logo.png) · [`assets/vlang-science-logo.svg`](assets/vlang-science-logo.svg)
- **VSL:** [`assets/vsl-logo.png`](assets/vsl-logo.png) · [`assets/vsl-logo.svg`](assets/vsl-logo.svg)
- **VTL:** [`assets/vtl-logo.png`](assets/vtl-logo.png) · [`assets/vtl-logo.svg`](assets/vtl-logo.svg)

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

GitHub's REST API (`PATCH /orgs/vlang-science`) and GraphQL API do not expose a programmatic endpoint to upload or change an organization's avatar. Organization avatars must be uploaded through the GitHub web UI by an organization owner:

1. Locate [`assets/vlang-science-logo.png`](assets/vlang-science-logo.png) (`512x512` PNG).
2. Open **Organization Profile Settings**:
   <https://github.com/organizations/vlang-science/settings/profile>
3. Under **Profile picture**, click **Upload new picture** and select `assets/vlang-science-logo.png`.
4. Confirm the square crop and click **Set new profile picture**.
5. Click **Update profile** at the bottom of the page if prompted, then verify on <https://github.com/vlang-science> and via:

   ```bash
   gh api orgs/vlang-science --jq .avatar_url
   ```
