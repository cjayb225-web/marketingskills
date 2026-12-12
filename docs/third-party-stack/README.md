# Third-party Claude Code stack: 10 teams, 60 tools

A catalog of the 60 repos in the "hire 10 AI teams" carousel (@aiagently), checked against GitHub on 2026-12-12. 59 exist under the names shown. `Shopify/dev-mcp` is not a public repo; it ships as the npm package `@shopify/dev-mcp`. Two names were blurred or cut off in the images and are corrected below (`Ryze-AI-Adgent/open-seo-mcp-claude-skills`, `rediumvex/hormozi-sales-cold-outreach-claude`).

None of these are part of Marketing Skills. They are other people's code: read a skill before you rely on it, because skills and plugins run with full agent permissions.

## Install

```bash
./docs/third-party-stack/install.sh --dry-run           # preview every command
./docs/third-party-stack/install.sh seo ads marketing   # chosen teams only
./docs/third-party-stack/install.sh --with-mcp          # everything, plus MCP servers
```

- **Skill repos** install with `npx skills add <repo> --skill '*' -g -a claude-code -y` into `~/.claude/skills`.
- **Plugin repos** (with hooks or subagents) install with `claude plugin marketplace add` and `claude plugin install`.
- **MCP servers** are only registered with `--with-mcp`. Most need an API key or OAuth before they work.
- **Apps** (Postiz, Activepieces, Twenty, LLM Council) are self-hosted programs, so the script only prints a note.

Kind: **S** skills (count of SKILL.md files), **P** Claude Code plugin, **M** MCP server, **A** self-hosted app. "Have" marks what this environment or this repo already covers.

## 1. Design team

| Tool | Repo | Kind | Have |
|---|---|---|---|
| UI UX Pro Max | nextlevelbuilder/ui-ux-pro-max-skill | S 13 | |
| Taste Skill | Leonxlnx/taste-skill | S 1 | |
| Impeccable | pbakaus/impeccable | S 27 | |
| Archify | tt-a1i/archify | S 6 | |
| Understand Anything | Lum1104/Understand-Anything | P | |
| Diagram Design | cathrynlavery/diagram-design | S 1 | |

## 2. Research team

| Tool | Repo | Kind | Have |
|---|---|---|---|
| Agent Reach | Panniantong/Agent-Reach | S 1 | |
| Last 30 Days | mvanhorn/last30days-skill | S 1 | |
| Graphify | safishamsi/graphify | S 1 | |
| Firecrawl | firecrawl/firecrawl-mcp-server | M | `tools/integrations/firecrawl.md` |
| Exa | exa-labs/exa-mcp-server | M | `tools/integrations/exa.md` |
| Context7 | upstash/context7 | M | |

## 3. Office team

| Tool | Repo | Kind | Have |
|---|---|---|---|
| Superpowers | obra/superpowers | P | |
| Ponytail | DietrichGebert/ponytail | P | |
| Skills by Anthropic | anthropics/skills | S 20 | docx/pdf/pptx/xlsx already enabled |
| Caveman | JuliusBrussee/caveman | P | |
| Claude-Mem | thedotmack/claude-mem | P | |
| Google Workspace | taylorwilsdon/google_workspace_mcp | M | Gmail, Calendar, Drive, Docs connectors already connected |

## 4. SEO team

| Tool | Repo | Kind | Have |
|---|---|---|---|
| Claude SEO | AgriciDaniel/claude-seo | S 40 | |
| Claude Blog | AgriciDaniel/claude-blog | S 33 | |
| GEO-SEO | zubair-trabzada/geo-seo-claude | S 16 | |
| Open SEO | Ryze-AI-Adgent/open-seo-mcp-claude-skills | S 8 | |
| Search Console MCP | AminForou/mcp-gsc | M | `tools/integrations/google-search-console.md` |
| DataForSEO | dataforseo/mcp-server-typescript | M | `tools/integrations/dataforseo.md` |

## 5. Marketing team

| Tool | Repo | Kind | Have |
|---|---|---|---|
| Marketing Skills | coreyhaines31/marketingskills | S | this repo |
| Humanizer | blader/humanizer | S 1 | installed |
| AI Marketing | zubair-trabzada/ai-marketing-claude | S 15 | |
| AI Marketing Skills | ericosiu/ai-marketing-skills | S 54 | |
| Resend | resend/mcp-send-email | M | `tools/integrations/resend.md` |
| PostHog | PostHog/mcp (moved to the PostHog monorepo) | M | `tools/integrations/posthog.md` |

## 6. Ads team

| Tool | Repo | Kind | Have |
|---|---|---|---|
| Claude Ads | AgriciDaniel/claude-ads | S 34 | |
| Meta Ads MCP | pipeboard-co/meta-ads-mcp | M | `tools/integrations/meta-ads.md` |
| Google Ads MCP | googleads/google-ads-mcp | M | `tools/integrations/google-ads.md` |
| Facebook Ads MCP | gomarble-ai/facebook-ads-mcp-server | M (Python script) | |
| Ads Audit | tapanshah/ads-audit-claude | S 18 | |
| Google Analytics MCP | googleanalytics/google-analytics-mcp | M | `tools/integrations/ga4.md` |

## 7. Social media team

| Tool | Repo | Kind | Have |
|---|---|---|---|
| Social Media Skills | charlie947/social-media-skills | S 17 | |
| HyperFrames | heygen-com/hyperframes | S 29 | installed |
| Remotion | remotion-dev/remotion (skills: remotion-dev/skills) | A / S | installed |
| Postiz | gitroomhq/postiz-app | A | Metricool connector already connected |
| Viral Content | vyralcontent/content-skills | S 7 | |
| ElevenLabs | elevenlabs/elevenlabs-mcp | M | ElevenLabs connector already connected |

## 8. Automation team

| Tool | Repo | Kind | Have |
|---|---|---|---|
| n8n MCP | czlonkowski/n8n-mcp | M | |
| n8n Skills | czlonkowski/n8n-skills | S 15 | |
| Composio | ComposioHQ/composio | M | `tools/integrations/composio.md` |
| Browser Use | browser-use/browser-use | S 7 | |
| Activepieces | activepieces/activepieces | A | |
| Playwright MCP | microsoft/playwright-mcp | M | |

## 9. Growth team

| Tool | Repo | Kind | Have |
|---|---|---|---|
| Knowledge Work | anthropics/knowledge-work-plugins | P (sales, finance, support, marketing) | |
| Stripe | stripe/agent-toolkit | M | `tools/integrations/stripe.md` |
| Hormozi Audit | viclaranja/hormozi-ai-skill | S 2 | |
| Wondel Skills | wondelai/skills | S 199 | |
| Twenty | twentyhq/twenty | A | |
| Shopify | `@shopify/dev-mcp` (npm, no public repo) | M | `tools/integrations/shopify.md` |

## 10. Expert team

| Tool | Repo | Kind | Have |
|---|---|---|---|
| LLM Council | karpathy/llm-council | A | |
| Council Skill | aiwithremy/claude-skills-llm-council | S 1 | |
| Hormozi Skills | alexsmedile/hormozi-skills | S 18 | |
| Cold Outreach | rediumvex/hormozi-sales-cold-outreach-claude | S 3 | |
| The Agency | msitarzewski/agency-agents | subagents | |
| 100+ Subagents | VoltAgent/awesome-claude-code-subagents | P | |

## Notes

- **Volume.** `wondelai/skills` (199) and `ericosiu/ai-marketing-skills` (54) add a lot of skills at once, and overlapping skills compete for the same triggers. Install by team, not all 60 at once.
- **Overlap with this repo.** The AI Marketing, AI Marketing Skills, Claude SEO and Claude Ads packs cover much of the same ground as Marketing Skills (CRO, copy, SEO, ads). Expect duplicate triggers.
- **Hooks.** Claude-Mem, Caveman and Superpowers install hooks that run on every session.
