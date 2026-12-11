# Brand Assets & Organization Avatar Setup

## Unified Transparent Vector Brand Suite (Pure SVG + Transparent PNG)

All **Vlang Science** emblems and mascot illustrations are hand-crafted transparent-background SVGs designed to look sharp on both light and dark themes, built directly on the official [V language logo](https://github.com/vlang/v-logo) and (for the organization emblem and Schrödinger's Veasel artwork) the official [Veasel mascot](https://github.com/vlang/v-mascot/blob/add-mascot/veasel.svg):

<table>
  <tr>
    <td align="center" width="33%">
      <img src="assets/vlang-science-logo.png" width="128" height="128" alt="Vlang Science org logo"><br>
      <strong>Vlang Science (Org)</strong><br>
      <sub>Official Veasel + V + unifying science orbits</sub>
    </td>
    <td align="center" width="33%">
      <img src="assets/vsl-logo.png" width="128" height="128" alt="VSL logo"><br>
      <strong>VSL</strong><br>
      <sub>Official V + interlaced 3-fold atomic orbits</sub>
    </td>
    <td align="center" width="33%">
      <img src="assets/vtl-logo.png" width="128" height="128" alt="VTL logo"><br>
      <strong>VTL</strong><br>
      <sub>Official V + 3D isometric tensor cube &amp; slice</sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="33%">
      <img src="assets/vql-logo.png" width="128" height="128" alt="VQL logo"><br>
      <strong>VQL</strong><br>
      <sub>Official V + 3D Bloch sphere, phase rings &amp; state vector</sub>
    </td>
    <td align="center" width="33%">
      <img src="assets/vpqc-logo.png" width="128" height="128" alt="VPQC logo"><br>
      <strong>VPQC</strong><br>
      <sub>Official V + geometric lattice shield &amp; key-bridge crest</sub>
    </td>
    <td align="center" width="33%">
      <img src="assets/schrodingers-veasel.png" width="128" height="128" alt="Schrödinger's Veasel quantum superposition artwork"><br>
      <strong>Schrödinger's Veasel</strong><br>
      <sub>Official Veasel in an open isometric quantum crate (<code>|0⟩ + |1⟩</code>)</sub>
    </td>
  </tr>
</table>

- **Organization:** [`assets/vlang-science-logo.svg`](assets/vlang-science-logo.svg) · [`assets/vlang-science-logo.png`](assets/vlang-science-logo.png)
- **VSL:** [`assets/vsl-logo.svg`](assets/vsl-logo.svg) · [`assets/vsl-logo.png`](assets/vsl-logo.png)
- **VTL:** [`assets/vtl-logo.svg`](assets/vtl-logo.svg) · [`assets/vtl-logo.png`](assets/vtl-logo.png)
- **VQL:** [`assets/vql-logo.svg`](assets/vql-logo.svg) · [`assets/vql-logo.png`](assets/vql-logo.png)
- **VPQC:** [`assets/vpqc-logo.svg`](assets/vpqc-logo.svg) · [`assets/vpqc-logo.png`](assets/vpqc-logo.png)
- **Schrödinger's Veasel (VQL Mascot Artwork):** [`assets/schrodingers-veasel.svg`](assets/schrodingers-veasel.svg) · [`assets/schrodingers-veasel.png`](assets/schrodingers-veasel.png) (`640×640` transparent PNG)

> Dedicated emblems for expanding initiatives (**LangChainV**, **VDL**, **VSciML**, **Studio**, **Science MCP**, **VSim**) follow this same transparent SVG palette (`#6998D4`→`#4A79B8` V-blue + domain accents) and are added as each initiative reaches release readiness.

### Palette (Light & Dark Mode Compatible, Transparent Background)

| Role | Hex |
|---|---|
| V-blue left arm (official `v-logo`) | `#6998D4` → `#4A79B8` |
| V-blue right arm (official `v-logo`) | `#516E94` → `#3B5373` |
| Veasel coat & inner ear (`veasel.svg`) | `#4B6C88` / `#90B8DB` / `#304557` |
| VSL atomic mint | `#7EE29A` → `#47C27E` |
| VSL atomic teal | `#5CD6C7` → `#2AA9A1` |
| Shared scientific indigo-violet | `#8B74D6` → `#654EB3` |
| VTL tensor cyan | `#4CC9F0` → `#1E9ED8` |
| VTL tensor coral | `#FF8A6B` → `#E45C3E` |
| VQL Bloch cyan | `#38BDF8` → `#0284C7` |
| VQL Bloch teal & equator | `#5EEAD4` → `#14B8A6` / `#2DD4BF` |
| VQL Bloch violet | `#A78BFA` → `#7C3AED` |
| VPQC lattice shield emerald | `#34D399` → `#059669` |
| VPQC lattice shield sapphire | `#38BDF8` → `#2563EB` |
| VPQC lattice shield amber | `#FBBF24` → `#D97706` |

### Attribution & Licensing

- **V logo geometry** (`vlang-science-logo`, `vsl-logo`, `vtl-logo`, `vql-logo`, `vpqc-logo`) adapted from [`vlang/v-logo`](https://github.com/vlang/v-logo) (MIT License, Copyright © 2019 Don Alfons Nisnoni).
- **Veasel mascot** (`vlang-science-logo`, `schrodingers-veasel`) incorporates [`vlang/v-mascot/veasel.svg`](https://github.com/vlang/v-mascot/blob/add-mascot/veasel.svg) (CC BY-NC 4.0).
- **Project-specific SVG & PNG emblems** (`vsl-logo.*`, `vtl-logo.*`, `vql-logo.*`, `vpqc-logo.*`) are published under the MIT License as part of `vlang-science/.github`.

## Setting the Organization Avatar (Manual Web UI Upload)

GitHub's REST API (`PATCH /orgs/vlang-science`) and GraphQL API do not expose a programmatic endpoint to upload or change an organization's avatar. Organization avatars must be uploaded through the GitHub web UI by an organization owner:

1. Locate [`assets/vlang-science-logo.png`](assets/vlang-science-logo.png) (`512x512` transparent PNG).
2. Open **Organization Profile Settings**:
   <https://github.com/organizations/vlang-science/settings/profile>
3. Under **Profile picture**, click **Upload new picture** and select `assets/vlang-science-logo.png`.
4. Confirm the square crop and click **Set new profile picture**.
5. Click **Update profile** at the bottom of the page if prompted, then verify on <https://github.com/vlang-science> and via:

   ```bash
   gh api orgs/vlang-science --jq .avatar_url
   ```
