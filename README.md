# Antigravity Stack

Master index and setup hub for all **Google Antigravity** plugins, skills, and MCP servers used in this open-source creator & developer stack.

## Repositories in This Stack

| Repository | Focus | Key Components |
| :--- | :--- | :--- |
| **antigravity-voiceover-creating** | Local TTS & Narration | Custom `kokoro_mcp.py` MCP server, `kokoro-tts-preset` skill, `stitch_segments.py` |
| **antigravity-video-creating** | AI & Code Video Generation | `hyperframes`, `remotion-skills`, `kling-ai`, `cinematic-skills`, `threejs-skills`, `gemini-api` |
| **antigravity-video-editing** | Video Analysis & Editing | `rea-video`, `claude-video`, `hyperframes` reverse/porting, `remotion-skills` captions/render |
| **antigravity-design-automation** | Design & App Automation | `canva`, `zapier` |
| **antigravity-google-workspace** | Docs, Drive & Sheets | `gdocs`, `gdrive`, `gsheets` |
| **antigravity-dev-tools** | SDKs, Cloud, Testing & UI | `gemini-api`, `firebase`, `karpathy-skills`, `webapp-testing`, `avalonia-docs` MCP |

## Combined MCP Configuration

See [`config/mcp_config.example.json`](./config/mcp_config.example.json) for the combined `avalonia-docs` + `kokoro-tts` MCP server configuration. Merge it into `~/.gemini/config/mcp_config.json` (replacing `~` with your `$HOME` path if required).

## Security & `.env` Handling

- Every repository includes a `.gitignore` that excludes `.env`, `.env.*` (except `.env.example`), `auth.json`, `remote_auth.json`, `*credentials*.json`, `*.key`, `*.pem`, and large binary model/media files (`*.onnx`, `*.bin`, `*.wav`, `*.mp4`).
- Copy `.env.example` to `.env` locally and never commit `.env` to GitHub.

## Publishing All Repositories to GitHub

1. Install the GitHub CLI (`gh`) and authenticate:
   ```bash
   gh auth login
   ```
2. *(Optional)* Set your global git identity if not already configured:
   ```bash
   git config --global user.name "Your Name"
   git config --global user.email "you@users.noreply.github.com"
   ```
3. Run the publish script from this repo:
   ```bash
   chmod +x scripts/publish-all-to-github.sh
   ./scripts/publish-all-to-github.sh --visibility public
   ```

## License

Custom scripts, manifests, and templates in this hub are licensed under the **MIT License** (see [LICENSE](./LICENSE)). Upstream marketplace and community plugins remain under their respective authors' licenses.
