#!/usr/bin/env bash
# Install the "10 teams / 60 specialists" Claude Code stack (see README.md here).
#
# Usage:
#   ./install.sh --dry-run            # print every command, change nothing
#   ./install.sh                      # install all teams
#   ./install.sh seo ads marketing    # install only these teams
#   ./install.sh --with-mcp seo       # also register the MCP servers (keys still needed)
#
# Teams: design research office seo marketing ads social automation growth expert
#
# Needs: node 18+ (npx), git, and the `claude` CLI for plugins/MCP servers.
# Skills go to ~/.claude/skills (global, Claude Code only). Third-party skills
# run with full agent permissions: skim each one before you rely on it.

set -uo pipefail

DRY=0; MCP=0; TEAMS=()
for a in "$@"; do
  case "$a" in
    --dry-run) DRY=1 ;;
    --with-mcp) MCP=1 ;;
    -h|--help) sed -n '2,15p' "$0"; exit 0 ;;
    *) TEAMS+=("$a") ;;
  esac
done
[ ${#TEAMS[@]} -eq 0 ] && TEAMS=(design research office seo marketing ads social automation growth expert)

FAILED=()
run() {
  echo "+ $*"
  [ "$DRY" -eq 1 ] && return 0
  "$@" || { echo "  ! failed: $*"; FAILED+=("$*"); }
}
want() { for t in "${TEAMS[@]}"; do [ "$t" = "$1" ] && return 0; done; return 1; }

# Skill repos (any repo with SKILL.md files) via the `skills` CLI.
skill() { run npx -y skills add "$1" --skill '*' -g -a claude-code -y; }
# Claude Code plugin marketplaces: skill() would miss their hooks/agents.
plugin() { local repo=$1 mkt=$2; shift 2
  run claude plugin marketplace add "$repo"
  for p in "$@"; do run claude plugin install "$p@$mkt"; done; }
# MCP servers: only registered with --with-mcp; most need an API key in env.
mcp() { [ "$MCP" -eq 1 ] && run claude mcp add --scope user "$@"; true; }
note() { echo "  - $*"; }

if want design; then echo "== Design team"
  skill nextlevelbuilder/ui-ux-pro-max-skill
  skill Leonxlnx/taste-skill
  skill pbakaus/impeccable
  skill tt-a1i/archify
  plugin Lum1104/Understand-Anything understand-anything understand-anything
  skill cathrynlavery/diagram-design
fi

if want research; then echo "== Research team"
  skill Panniantong/Agent-Reach
  skill mvanhorn/last30days-skill
  skill safishamsi/graphify
  mcp firecrawl -e FIRECRAWL_API_KEY="${FIRECRAWL_API_KEY:-fc-YOUR_KEY}" -- npx -y firecrawl-mcp
  mcp --transport http exa "https://mcp.exa.ai/mcp"
  mcp --transport http context7 "https://mcp.context7.com/mcp"
fi

if want office; then echo "== Office team"
  plugin obra/superpowers superpowers-dev superpowers
  plugin DietrichGebert/ponytail ponytail ponytail
  skill anthropics/skills
  plugin JuliusBrussee/caveman caveman caveman
  plugin thedotmack/claude-mem thedotmack claude-mem
  mcp workspace-mcp -- uvx workspace-mcp
  note "Google Workspace MCP needs Google OAuth client credentials: see taylorwilsdon/google_workspace_mcp README"
fi

if want seo; then echo "== SEO team"
  skill AgriciDaniel/claude-seo
  skill AgriciDaniel/claude-blog
  skill zubair-trabzada/geo-seo-claude
  skill Ryze-AI-Adgent/open-seo-mcp-claude-skills
  mcp gsc -- uvx mcp-search-console
  mcp --transport http dataforseo "https://mcp.dataforseo.com/v3/mcp"
fi

if want marketing; then echo "== Marketing team"
  note "coreyhaines31/marketingskills: this repo; install with /plugin marketplace add coreyhaines31/marketingskills"
  skill blader/humanizer
  skill zubair-trabzada/ai-marketing-claude
  skill ericosiu/ai-marketing-skills
  mcp --transport http resend "https://mcp.resend.com/mcp"
  mcp --transport http posthog "https://mcp.posthog.com/mcp"
fi

if want ads; then echo "== Ads team"
  skill AgriciDaniel/claude-ads
  mcp --transport http meta-ads "https://meta-ads.mcp.pipeboard.co/"
  mcp google-ads -- pipx run --spec git+https://github.com/googleads/google-ads-mcp.git google-ads-mcp
  note "gomarble-ai/facebook-ads-mcp-server: Python script, clone and run server.py with a Meta token"
  skill tapanshah/ads-audit-claude
  mcp analytics-mcp -- pipx run analytics-mcp
fi

if want social; then echo "== Social media team"
  skill charlie947/social-media-skills
  skill heygen-com/hyperframes
  skill remotion-dev/skills
  note "gitroomhq/postiz-app: self-hosted scheduler app (Docker), not a skill"
  skill vyralcontent/content-skills
  mcp elevenlabs -e ELEVENLABS_API_KEY="${ELEVENLABS_API_KEY:-YOUR_KEY}" -- uvx elevenlabs-mcp
fi

if want automation; then echo "== Automation team"
  mcp n8n-mcp -e MCP_MODE=stdio -- npx -y n8n-mcp
  skill czlonkowski/n8n-skills
  note "ComposioHQ/composio: see tools/integrations/composio.md in this repo"
  skill browser-use/browser-use
  note "activepieces/activepieces: self-hosted automation app (Docker), not a skill"
  mcp playwright -- npx -y @playwright/mcp@latest
fi

if want growth; then echo "== Growth team"
  plugin anthropics/knowledge-work-plugins knowledge-work-plugins sales finance customer-support marketing
  mcp --transport http stripe "https://mcp.stripe.com"
  skill viclaranja/hormozi-ai-skill
  skill wondelai/skills
  note "twentyhq/twenty: self-hosted CRM app (Docker), not a skill"
  mcp shopify-dev -- npx -y @shopify/dev-mcp@latest
fi

if want expert; then echo "== Expert team"
  note "karpathy/llm-council: a local web app (uv + npm), not a skill; clone and run it"
  skill aiwithremy/claude-skills-llm-council
  skill alexsmedile/hormozi-skills
  skill rediumvex/hormozi-sales-cold-outreach-claude
  # agency-agents ships plain subagent .md files: copy the business ones.
  if [ "$DRY" -eq 1 ]; then echo "+ copy msitarzewski/agency-agents marketing,paid-media,product,sales -> ~/.claude/agents"
  else tmp=$(mktemp -d) && git clone -q --depth 1 https://github.com/msitarzewski/agency-agents "$tmp/a" \
    && mkdir -p ~/.claude/agents \
    && for c in marketing paid-media product sales; do [ -d "$tmp/a/$c" ] && cp "$tmp/a/$c"/*.md ~/.claude/agents/; done
    rm -rf "$tmp"; fi
  plugin VoltAgent/awesome-claude-code-subagents voltagent-subagents voltagent-biz voltagent-research
fi

echo
if [ ${#FAILED[@]} -gt 0 ]; then echo "${#FAILED[@]} step(s) failed:"; printf '  %s\n' "${FAILED[@]}"; exit 1; fi
echo "Done. Restart Claude Code to load new skills and plugins."
