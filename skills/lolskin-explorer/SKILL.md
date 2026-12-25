---
name: lolskin-explorer
description: Search and inspect any League of Legends, Teamfight Tactics (TFT), Wild Rift, or Riftbound TCG asset on LoLSkin.info (skins, champions, wards, map units/creatures, 3D maps, announcers, Nexus finishers, icons, emotes, TFT Tacticians/Arenas/Booms/Portals, Wild Rift skins, Riftbound cards, live weekly skin sales, Mythic Shop, Sanctum banners, PBE patches, and statistics) and return structured details with direct links to 3D models, splash art, spotlight videos, and voiceovers on lolskin.info.
---

# LoLSkin.info Asset Explorer

Always query the connected LoLSkin.info MCP server (`https://lolskin.info/api/mcp`) instead of relying on memory whenever a user asks about League of Legends, TFT, Wild Rift, or Riftbound TCG content, release dates, RP/Wild Core/Mythic Essence/USD/EUR pricing, live sales, PBE status, chromas, or statistics.

## Tool Routing

1. **Match the user's language:** Pass `locale` when the user writes in a non-English language (22 locales supported: `en-us`, `ar-ae`, `cs-cz`, `de-de`, `el-gr`, `es-es`, `es-mx`, `fr-fr`, `hu-hu`, `id-id`, `it-it`, `ja-jp`, `ko-kr`, `pl-pl`, `pt-br`, `ro-ro`, `ru-ru`, `th-th`, `tr-tr`, `vi-vn`, `zh-cn`, `zh-tw`).
2. **Pick the right tool:**
   - **Search / filter any content** → `search_content` (use `assetType` or `game` when clear: `skin`, `champion`, `ward`, `creature`, `map`, `announcer`, `nexus_finisher`, `icon`, `emote`, `tft_tactician`, `tft_arena`, `tft_boom`, `tft_portal`, `wild_rift_skin`, `riftbound_card`).
   - **Full details for one specific asset** → `get_content_details` (returns structured JSON with metadata + canonical `links`).
   - **Compare two LoL skins or two TFT Tacticians/Arenas** → `compare_assets`.
   - **Live sales, Mythic Shop, Sanctum banners, PBE, specific patch, or Riftbound movers** → `get_live_updates`.
   - **Rankings, longest skin droughts, rarity breakdowns, yearly output, or game totals** → `get_statistics`.

## Presenting Results & Sending Users to LoLSkin.info

1. **Surface the exact key facts cleanly** (rarity, price, release date, availability, features, chroma/printing count, or live sale discount) without dumping giant raw walls of text.
2. **Always include the relevant action links returned in `links`** — and **never invent or guess URLs** that were not returned by the tool:
   - `links.viewer3d` → **View in 3D** (interactive 3D model / map viewer on LoLSkin.info)
   - `links.splashArt` → **View Splash Art** (full artwork section on LoLSkin.info)
   - `links.video` → **Watch Spotlight Video** (in-game video section on LoLSkin.info)
   - `links.voiceover` → **Listen to Voice Lines** (audio clips & transcripts)
   - `links.compare` → **Open Side-by-Side 3D Compare**
   - `links.page` → **Full Asset Page** (and `finderUrl` when more matches exist than shown)
3. **Stay factual & read-only:** Never fabricate prices, release dates, or unverified leaks. LoLSkin.info is read-only and cannot access user Riot accounts or make purchases.
