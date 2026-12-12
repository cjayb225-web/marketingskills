import os, re, sys, zipfile, json

SRC = sys.argv[1]   # /home/user/downloads
OUT = sys.argv[2]   # output dir

SKIP_REPOS = {
    "thedotmack__claude-mem", "JuliusBrussee__caveman", "DietrichGebert__ponytail",
    "obra__superpowers", "czlonkowski__n8n-mcp", "upstash__context7",
    "stripe__agent-toolkit", "heygen-com__hyperframes", "anthropics__skills",
}
KWP_KEEP = {"marketing", "sales", "finance", "customer-support", "brand-voice", "small-business"}
BAD_PARTS = {"node_modules", ".git", "dist", "build", "test", "tests", "fixtures", "examples",
             "evals", "eval", ".cursor", ".codex", ".gemini", ".opencode", ".windsurf",
             ".kiro", ".trae", ".roo", ".github", "openclaw", "cli", "templates", "scripts"}
MEDIA = (".jpg", ".jpeg", ".png", ".webp", ".gif", ".mp3", ".mp4", ".mov", ".wav")
SKIP_FILES = (".DS_Store",)
MAX_MEDIA = 512 * 1024

def frontmatter(text):
    m = re.match(r"^---\s*\n(.*?)\n---\s*\n", text, re.S)
    return m

def field(fm, key):
    m = re.search(rf"^{key}:\s*(.*)$", fm, re.M)
    return m.group(1).strip().strip("'\"") if m else ""

def slug(s):
    s = re.sub(r"[^a-z0-9-]+", "-", s.lower()).strip("-")
    return re.sub(r"-{2,}", "-", s)[:64].strip("-")

found = []
for team in sorted(os.listdir(SRC)):
    for repo in sorted(os.listdir(os.path.join(SRC, team))):
        if repo in SKIP_REPOS:
            continue
        root = os.path.join(SRC, team, repo)
        for dp, dns, fns in os.walk(root):
            rel = os.path.relpath(dp, root)
            parts = set(rel.split(os.sep))
            dns[:] = [d for d in dns if d not in {"node_modules", ".git"}]
            if "SKILL.md" not in fns:
                continue
            if parts & BAD_PARTS:
                continue
            if repo == "anthropics__knowledge-work-plugins" and rel.split(os.sep)[0] not in KWP_KEEP:
                continue
            found.append((team, repo, dp, rel.count(os.sep)))

# prefer shallowest copy of each skill name
found.sort(key=lambda x: x[3])
seen, report, seen_rn = {}, [], set()
for team, repo, dp, _ in found:
    text = open(os.path.join(dp, "SKILL.md"), encoding="utf-8", errors="replace").read()
    m = frontmatter(text)
    name = slug(field(m.group(1), "name")) if m else ""
    base = repo.split("__", 1)[1] if os.path.samefile(dp, os.path.join(SRC, team, repo)) else os.path.basename(dp)
    name = name or slug(base)
    if (repo, name) in seen_rn:
        continue
    seen_rn.add((repo, name))
    if name in seen:
        name = slug(name + "-" + repo.split("__", 1)[1])[:64]
        if name in seen:
            continue
        if m:
            text = re.sub(r"^name:.*$", f"name: {name}", text, count=1, flags=re.M)
    desc = field(m.group(1), "description") if m else ""
    fixed = False
    if not m or not desc or not field(m.group(1), "name"):
        h1 = re.search(r"^#\s+(.+)$", text, re.M)
        body = re.sub(r"^---.*?---\s*", "", text, flags=re.S)
        para = next((p.strip() for p in body.split("\n\n") if p.strip() and not p.lstrip().startswith("#")), "")
        desc = (f"{h1.group(1).strip()}. " if h1 else "") + re.sub(r"\s+", " ", para)
        desc = desc.replace('"', "'")[:1000]
        text = f'---\nname: {name}\ndescription: "{desc}"\n---\n\n' + (body if m else text)
        fixed = True
    if m and not fixed:
        text = re.sub(r"^name:.*$", f"name: {name}", text, count=1, flags=re.M)
    seen[name] = True
    zpath = os.path.join(OUT, team, f"{name}.zip")
    os.makedirs(os.path.dirname(zpath), exist_ok=True)
    dropped = 0
    with zipfile.ZipFile(zpath, "w", zipfile.ZIP_DEFLATED) as z:
        for fdp, fdns, ffns in os.walk(dp):
            fdns[:] = [d for d in fdns if d not in {"node_modules", ".git", "__pycache__"}]
            for f in ffns:
                p = os.path.join(fdp, f)
                if f.endswith(SKIP_FILES):
                    continue
                if f.lower().endswith(MEDIA) and os.path.getsize(p) > MAX_MEDIA:
                    dropped += 1
                    continue
                arc = os.path.join(name, os.path.relpath(p, dp))
                if os.path.relpath(p, dp) == "SKILL.md":
                    z.writestr(arc, text)
                else:
                    z.write(p, arc)
    report.append({"team": team, "repo": repo.replace("__", "/", 1), "name": name,
                   "kb": os.path.getsize(zpath) // 1024, "frontmatter_added": fixed,
                   "media_dropped": dropped, "description": desc[:160]})

json.dump(report, open(os.path.join(OUT, "manifest.json"), "w"), indent=1)
print(len(report), "skills packaged")
