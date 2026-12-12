# Use the 10-team stack in regular Claude chats and Projects

This folder packages the third-party stack (see `docs/third-party-stack/`) for claude.ai, the desktop app and the mobile app. Skills and connectors you add there are tied to your account, so they work in every chat and every Project.

## 1. Turn on code execution

Skills only run when code execution is on. In claude.ai go to **Settings → Capabilities** and turn on **Code execution and file creation**. If your plan is Team or Enterprise, an admin may need to allow skills first.

## 2. Upload skills

Each `.zip` in a team folder is one skill. Upload them in **Settings → Capabilities → Skills → Upload skill** (one zip at a time), then make sure each one is switched on.

`bundles/<team>-skills.zip` holds all of one team's skill zips together. Unzip it on your computer first, then upload the zips inside one by one. claude.ai won't accept the bundle itself.

| Team | Skills | Start with |
|---|---|---|
| marketing | 70 | `humanizer`, plus the `market-*` set |
| seo | 97 | `seo`, `blog`, `geo` |
| ads | 52 | `ads-claude-ads`, `ads-audit` |
| social | 24 | the social-media-skills set, `content-skills` |
| design | 25 | `ui-ux-pro-max`, `impeccable`, `diagram-design` |
| research | 5 | `last30days`, `agent-reach`, `graphify` |
| growth | 168 | Hormozi audit, plus Anthropic's sales, finance, support and marketing skills |
| expert | 22 | `llm-council`, the hormozi-skills set |
| automation | 15 | n8n skills (pair with the n8n connector) |
| office | 1 | Google Workspace helper |

`manifest.json` lists every skill with its source repo and description.

**Upload only what you'll use.** Claude reads every enabled skill's description to decide which one fits a request. With hundreds switched on, overlapping skills (for example four different SEO audit skills) compete and the wrong one gets picked. One team at a time is a good pace.

**Known limits:**
- `design/design-taste-frontend.zip` is 26 MB because it ships a 1,600-file image library. If the upload is rejected for size, skip it.
- Skills that call APIs or browse the web need network access, which code execution may not have. Those skills work better paired with the matching connector below.
- When two packs used the same skill name, the second copy got its repo name added (for example `ads-claude-ads` next to `ads` from ads-audit-claude), so both upload.
- 15 skills (the `market-*` set from ai-marketing-claude) had no frontmatter. A name and description were added during packaging; nothing else in them was changed.
- Skills written for Claude Code slash commands (like `/market copy <url>`) also work in chat if you just ask in plain words: "run a copy analysis on example.com".

## 3. Add connectors

**In the connector directory** (Settings → Connectors → Browse, one click each): Firecrawl, Exa, Context7, Resend, PostHog, Stripe, Shopify, n8n.

**Custom connectors** (Settings → Connectors → Add custom connector, paste the URL, sign in when asked):

| Tool | URL |
|---|---|
| DataForSEO | `https://mcp.dataforseo.com/v3/mcp` |
| Meta Ads (Pipeboard) | `https://meta-ads.mcp.pipeboard.co/` |
| Google Ads (Pipeboard) | `https://google-ads.mcp.pipeboard.co/` |

**Already connected:** Gmail, Google Calendar, Drive, Docs, Sheets, Slides, ElevenLabs, Metricool (covers what Postiz does).

**Desktop only, not in browser chats:** Google Search Console MCP, Google Analytics MCP, the official Google Ads MCP, Facebook Ads MCP, Playwright MCP and Google Workspace MCP run as local programs. They work in the Claude desktop app via Settings → Developer → Edit config, not in claude.ai in a browser. For GA4 and Search Console in a browser, directory connectors like Windsor.ai or Supermetrics do the same job.

**Not possible in chat:** Claude-Mem, Caveman, Superpowers and Ponytail hook into Claude Code itself. Postiz, Twenty, Activepieces and LLM Council are self-hosted apps.

## 4. Set up Projects

Skills and connectors are already available inside every Project. A Project adds standing instructions and files. For each area you work on, create a Project and paste the matching block into **Project instructions**:

**SEO Project**
```
You are my SEO team. For audits use the claude-seo skills; for AI-search visibility use geo-seo;
for posts use claude-blog. Pull real data from DataForSEO and Firecrawl when connected.
Give me a prioritized fix list, not a lecture.
```

**Ads Project**
```
You are my paid media team. Use the claude-ads and ads-audit skills. Read live numbers from the
Meta Ads and Google Ads connectors before recommending anything. Flag wasted spend first.
```

**Content & Social Project**
```
You are my content team. Draft with the social-media-skills and content-skills hooks, then run
every draft through humanizer before showing it to me. Schedule approved posts in Metricool.
```

**Growth Project**
```
You are my growth team. Use the hormozi skills for offers and the sales and finance skills for
pipeline and revenue. Use Stripe and Shopify data when connected.
```

Add your brand files (voice guide, product facts, past winners) to each Project's knowledge so every chat starts with them.

## Rebuilding

The zips are generated and not committed to git. To rebuild them, clone the repos as `<downloads>/<team>/<owner>__<repo>` and run:

```bash
python3 -I scripts/pack-claude-ai-skills.py /path/to/downloads claude-ai-upload
```
