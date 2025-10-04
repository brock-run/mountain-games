# Mountain Games - Quick Start

## 📋 Project Status
**Current Phase**: Planning Complete → Ready for Implementation  
**Next Step**: Create GitHub Issues and Begin Phase 1

---

## 🚀 Getting Started

### 1. Create GitHub Issues (Now)

```bash
# Install GitHub CLI (if needed)
# macOS: brew install gh
# Or: https://cli.github.com/

# Authenticate
gh auth login

# Review what will be created
bash scripts/create-github-issues.sh --dry-run

# Create all 43 issues + 7 milestones + 15 labels
bash scripts/create-github-issues.sh
```

This creates structured issues for all 7 phases with dependencies, labels, and milestones.

### 2. Begin Phase 1: Foundation

**First 3 Issues to Tackle:**
1. **#1: Project Setup** (4 hours) - Initialize Next.js, install dependencies
2. **#2: Supabase Setup** (6 hours) - Create database schema, RLS policies  
3. **#3: Clerk Authentication** (6 hours) - Set up auth, webhooks

See [TASKS.md](./TASKS.md) for detailed breakdown.

---

## 📚 Documentation Map

| Document | Purpose |
|----------|---------|
| **[README.md](./README.md)** | Project overview, quick navigation |
| **[PRD.md](./PRD.md)** | Complete product requirements (1100+ lines) |
| **[TASKS.md](./TASKS.md)** | Detailed task breakdown (1500+ lines) |
| **[docs/adr/](./docs/adr/)** | 7 Architecture Decision Records |
| **[docs/GITHUB_ISSUES_GUIDE.md](./docs/GITHUB_ISSUES_GUIDE.md)** | How to use GitHub issues |
| **[QUICK_START.md](./QUICK_START.md)** | This file - get started quickly |

---

## 🏗️ Architecture Overview

```
Next.js 14 (App Router) + TypeScript
├── Clerk (Auth) - Free tier: 500 MAU
├── Supabase (Database) - PostgreSQL + Real-time
└── Vercel (Hosting) - Free tier

Mobile-First Design → Touch-optimized → <2s load on 4G
```

**Key Decisions**: See [docs/adr/README.md](./docs/adr/README.md)

---

## 🎮 Games Roadmap

### Phase 3-4 (Weeks 3-4)
- ✅ Memory Mountains (existing → refactor)
- 🎯 Story Builder (priority - async creative)

### Phase 5-6 (Weeks 5-7)
- Summit Keepers Suite (4 activities)
- Relationship Games (4 activities)

### Total: 12 games/activities

---

## 📊 Effort Summary

| Phase | Hours | Weeks |
|-------|-------|-------|
| Phase 1: Foundation | 36 | 1-2 |
| Phase 2: Framework | 39 | 2-3 |
| Phase 3: Memory Mountains | 26 | 3 |
| Phase 4: Story Builder | 45 | 4 |
| Phase 5: Summit Keepers | 42 | 5-6 |
| Phase 6: Relationship | 26 | 7 |
| Phase 7: Polish & Launch | 46 | 8 |
| **Total** | **260 hours** | **8 weeks** |

At 32 hours/week = 8 weeks total

---

## 🔑 Key Principles

From Architecture Decision Records:

1. **Supabase over Firebase** - PostgreSQL, better DX, team familiarity (ADR-001)
2. **Clerk for Auth** - Simple, beautiful, learning opportunity (ADR-002)
3. **Equal Partnership** - No hierarchies, one partner per user (ADR-003)
4. **Mobile-First** - Phone as primary device, 44px touch targets (ADR-004)
5. **Game Framework** - Reusable architecture, fast game development (ADR-005)
6. **Story Builder First** - Async creative, relationship-building (ADR-006)
7. **Stay Free Tier** - Optimize for $0/month operation (ADR-007)

---

## 🎯 Success Criteria

- [ ] Add 5+ games within 2 months of framework completion
- [ ] Authentication takes <30 seconds
- [ ] Both sync and async games feel natural
- [ ] Partners feel more connected after using platform
- [ ] Story Builder becomes regular creative outlet
- [ ] Stays within free tier limits

---

## 📱 Tech Stack Details

```json
{
  "dependencies": {
    "@clerk/nextjs": "^4.27.0",
    "@supabase/supabase-js": "^2.39.0",
    "@supabase/ssr": "^0.1.0",
    "@tiptap/react": "^2.1.0",
    "framer-motion": "^10.16.0",
    "next": "^14.0.0",
    "react": "^18.2.0"
  }
}
```

**Free Tier Limits:**
- Supabase: 500 MB DB, 2 GB bandwidth/month
- Clerk: 500 monthly active users  
- Vercel: 100 GB bandwidth/month

---

## 🤝 Equal Partnership Model

Two users with identical permissions:
1. User A signs up → generates invite code
2. User B accepts invite → partnership active
3. Both can start games, make moves, access all features
4. No "owner" or "admin" - true equality

---

## 🏔️ Mountain Theme

- Dark slate background (slate-950)
- Emerald green accents (emerald-600)
- Mountain iconography throughout
- Adventure/outdoor vocabulary
- Cozy, warm, inviting aesthetic

---

## 🚧 Current Blockers

None! Documentation complete, ready to implement.

**Prerequisites before starting:**
- [ ] Supabase account (free tier)
- [ ] Clerk account (free tier)
- [ ] Node.js 18+
- [ ] GitHub CLI installed

---

## 📞 Need Help?

- **Issues with tasks?** Comment on GitHub issue
- **Architectural questions?** Reference relevant ADR
- **Feature questions?** Check PRD.md
- **Implementation details?** See TASKS.md

---

## 🎉 Ready to Start?

```bash
# 1. Create GitHub issues
bash scripts/create-github-issues.sh

# 2. View Phase 1 issues
gh issue list --milestone "Phase 1: Foundation"

# 3. Start with first issue
gh issue view 1

# 4. Begin implementation!
```

**Let's build Mountain Games! 🏔️**

