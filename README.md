# LoLSkin.info MCP Server

[![kknaga/lolskin-mcp MCP server](https://glama.ai/mcp/servers/kknaga/lolskin-mcp/badges/score.svg)](https://glama.ai/mcp/servers/kknaga/lolskin-mcp)

Public, free, read-only Model Context Protocol (MCP) server for [LoLSkin.info](https://lolskin.info/en-us). Search and inspect League of Legends, Teamfight Tactics (TFT), Wild Rift, and Riftbound TCG assets, with direct links back to lolskin.info for interactive 3D viewing, splash art, spotlight videos, and voiceovers.

- **Remote endpoint (Streamable HTTP, no auth):** `https://lolskin.info/api/mcp`
- **Documentation:** https://lolskin.info/en-us/mcp
- **Server card:** https://lolskin.info/.well-known/mcp/server-card.json
- **Namespace:** `info.lolskin/explorer`
- **Version:** 2.0.0

No API key, account, or login is required. The server is read-only: it cannot access Riot accounts or make purchases.

This repository is the public companion for the hosted remote server. It contains the registry metadata (`server.json`), a client config (`mcp.json`), and the agent skill in `skills/lolskin-explorer/SKILL.md`. Clients connect to the remote endpoint above; the included `Dockerfile` runs an `mcp-remote` stdio proxy to it for local clients and registries.

## Tools

| Tool | What it does |
| --- | --- |
| `search_content` | Search across all LoLSkin.info content (League skins, champions, wards, creatures, maps, announcers, Nexus finishers, icons, emotes, TFT Tacticians/Arenas/Booms/Portals, Wild Rift skins, and Riftbound TCG cards) with filters and direct links back to lolskin.info. |
| `get_content_details` | Retrieve structured JSON details for any single skin, champion, cosmetic, map, TFT item, Wild Rift skin, or Riftbound TCG card, including direct links to the 3D model viewer, splash art, spotlight video, and voiceover pages on lolskin.info. |
| `compare_assets` | Compare two League of Legends skins or two TFT Tacticians/Arenas side by side, returning structured comparison fields and a direct link to the interactive 3D comparison tool on lolskin.info. |
| `get_live_updates` | Retrieve time-sensitive data: live weekly RP skin/champion sales, Mythic Shop rotations, active Sanctum banners, upcoming PBE skins/chromas, specific patch roundups, or Riftbound TCG 7d/30d market movers. |
| `get_statistics` | Retrieve aggregate statistics across League of Legends, TFT, Wild Rift, or Riftbound TCG (counts, longest skin droughts, most-skinned champions, rarity breakdowns, yearly volume) with links to interactive charts on lolskin.info. |

Results are available across 22 locales. Pass `locale` when the user writes in a non-English language.

## Connect

### Cursor

Add to `.cursor/mcp.json` in your project, or `~/.cursor/mcp.json` for every project:

```json
{
  "mcpServers": {
    "lolskin": {
      "url": "https://lolskin.info/api/mcp"
    }
  }
}
```

### VS Code

Add to `.mcp.json` at the workspace root, or `~/.copilot/mcp-config.json` for a personal setup:

```json
{
  "mcpServers": {
    "lolskin": {
      "type": "http",
      "url": "https://lolskin.info/api/mcp"
    }
  }
}
```

Older editor-managed setups use `.vscode/mcp.json` with a top-level `servers` key instead of `mcpServers`; the entry inside is the same.

### Claude

Claude (web and Desktop) does not take JSON for remote servers. Go to Customize > Connectors > Add custom connector, paste `https://lolskin.info/api/mcp`, and choose no authentication.

For Claude Code, run:

```bash
claude mcp add --transport http lolskin https://lolskin.info/api/mcp
```

Or add to `.mcp.json` at the project root:

```json
{
  "mcpServers": {
    "lolskin": {
      "type": "http",
      "url": "https://lolskin.info/api/mcp"
    }
  }
}
```

### ChatGPT

ChatGPT does not take JSON for remote servers. In Plugins / Connectors, add a custom MCP server and paste `https://lolskin.info/api/mcp` as the URL, with no authentication.

### Codex

Codex uses TOML, not JSON. Add to `~/.codex/config.toml`, or to `.codex/config.toml` in a trusted project:

```toml
[mcp_servers.lolskin]
url = "https://lolskin.info/api/mcp"
```

Or run:

```bash
codex mcp add lolskin --url https://lolskin.info/api/mcp
```

### Antigravity

Add to `.agents/mcp_config.json` in your workspace, or `~/.gemini/config/mcp_config.json` globally:

```json
{
  "mcpServers": {
    "lolskin": {
      "serverUrl": "https://lolskin.info/api/mcp"
    }
  }
}
```

## Example prompts

- "Look up Star Guardian Ahri and give me links to view it in 3D, splash art, and spotlight video."
- "What League of Legends skins are on weekly RP sale right now?"
- "Compare High Noon Lucian and Dark Cosmic Jhin."
- "Which champions have waited longest for a skin?"

## Links

- Website: https://lolskin.info/en-us
- MCP documentation: https://lolskin.info/en-us/mcp
- Privacy policy: https://lolskin.info/en-us/privacy
- Terms of service: https://lolskin.info/en-us/tos
- Support: admin@lolskin.info

## License

MIT — see [LICENSE](LICENSE).

## Legal

LoLSkin.info isn't endorsed by Riot Games and doesn't reflect the views or opinions of Riot Games or anyone officially involved in producing or managing Riot Games properties. Riot Games and all associated properties are trademarks or registered trademarks of Riot Games, Inc.

LoLSkin.info was created under Riot Games' "Legal Jibber Jabber" policy using assets owned by Riot Games. Riot Games does not endorse or sponsor this project.
