# Rivet plugin for Claude

Skills that teach Claude to build with [Rivet](https://rivet.dev), together with the Rivet MCP server.

## Install

In Claude Code:

```sh
claude plugin install rivet --marketplace rivet-dev/skills
```

## What's included

- **Skills** for Rivet Actors, Workflows, agentOS, Sandbox Agent, Secure Exec and Dynamic Apps, generated from the documentation at [rivet.dev/docs](https://rivet.dev/docs). Each skill links to the runnable examples its documentation embeds on GitHub.
- **`rivet-deploy-image`**: deploys a Docker image to a Rivet Cloud cluster, or rolls it back, through the Rivet MCP server.
- **`rivet-open-orange`**: runs a Cloudflare Workers project on Rivet with OpenOrange.
- **The Rivet MCP server** at `https://mcp.rivet.dev/mcp`. It signs in with your Rivet account over OAuth and lets Claude search the Rivet API, inspect actors and namespaces, and deploy to your Rivet Cloud projects.

The plugin contains only Markdown skills and the MCP server's address. It runs no local code, hooks or scripts, and sends nothing anywhere other than the Rivet MCP server.

## Source

The skills in this folder are a Markdown-only copy of the skills at the root of [rivet-dev/skills](https://github.com/rivet-dev/skills), rebuilt on every publish. To change a skill, edit its source documentation in the repository that owns it.

## License

[Apache-2.0](LICENSE)
