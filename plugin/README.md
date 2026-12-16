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

## Data and other services

The plugin contains only Markdown skills and the MCP server's address. It runs no hooks, scripts or other local code of its own, and it stores no data.

The Rivet MCP server receives the requests Claude makes through it. What Claude creates or changes in your Rivet account (actors, deployments, builds and secrets) stays there until you delete it, as the [Rivet privacy policy](https://rivet.dev/privacy/) describes.

Some skills tell Claude to run commands in your shell that contact services other than the Rivet MCP server. Claude asks before it runs them:

- **`rivet-deploy-image`** uploads your container image to a single-use presigned Rivet storage URL that the MCP server returns.
- **`rivet-open-orange`** uses the OpenOrange CLI (`openorange.dev`), installs it from npm, and uses Cloudflare's Wrangler to read the Worker you are moving.
- **`sandbox-agent`** and the other product skills show how to call the sandbox providers (such as E2B, Daytona, Modal and Vercel) and LLM providers (such as Anthropic and OpenAI) that you choose, with credentials you supply.

## Source

The skills in this folder are a Markdown-only copy of the skills at the root of [rivet-dev/skills](https://github.com/rivet-dev/skills), rebuilt on every publish. To change a skill, edit its source documentation in the repository that owns it.

## License

[Apache-2.0](LICENSE)
