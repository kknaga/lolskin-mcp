# lolskin.info MCP server (remote, read-only, no auth)
# Runs a stdio proxy to the hosted streamable-HTTP endpoint so
# local MCP clients and registries can introspect the server.
FROM node:22-alpine

RUN npm install -g mcp-remote

ENTRYPOINT ["mcp-remote", "https://lolskin.info/api/mcp"]
