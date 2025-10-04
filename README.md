# Mountain Games

A collection of interactive two-person games and activities for long-distance partners.

## 📋 Project Documentation

- **[QUICK_START.md](./QUICK_START.md)** ⭐ - Start here! Setup guide and next steps
- **[PRD.md](./PRD.md)** - Product Requirements Document (complete specification)
- **[TASKS.md](./TASKS.md)** - Detailed task breakdown with estimates
- **[docs/adr/](./docs/adr/)** - Architecture Decision Records
- **[docs/GITHUB_ISSUES_GUIDE.md](./docs/GITHUB_ISSUES_GUIDE.md)** - How to create and use GitHub issues
- **[docs/summit-keepers/](./docs/summit-keepers/)** - Summit Keepers universe content

## 🏗️ Current Status

**Phase**: Planning → Implementation  
**Next**: Begin Phase 1 (Foundation)

## 🎯 Quick Overview

Mountain Games is a platform for two partners to play games together, both synchronously (real-time) and asynchronously (turn-based). Built with:

- **Framework**: Next.js 14, TypeScript, Tailwind CSS
- **Auth**: Clerk (simple, beautiful)
- **Database**: Supabase (PostgreSQL + real-time)
- **Design**: Mobile-first, mountain-themed
- **Focus**: Relationship-building and creative collaboration

## 🎮 Planned Games

1. **Memory Mountains** ✅ (existing)
2. **Story Builder** 🎯 (priority)
3. **Summit Keepers Suite** (4 activities)
4. **Relationship Games** (Peak-to-Peak Questions, Photo Challenge, etc.)

## 🚀 Getting Started

**Ready to start?** See **[QUICK_START.md](./QUICK_START.md)** for immediate next steps!

### Create GitHub Issues

```bash
# Install GitHub CLI: brew install gh (macOS) or https://cli.github.com/
gh auth login

# Create all issues (43 tasks, 7 milestones, 15 labels)
bash scripts/create-github-issues.sh
```

### Prerequisites
- Node.js 18+
- GitHub CLI (for creating issues)
- Supabase account (free tier) - create during Phase 1
- Clerk account (free tier) - create during Phase 1

## 📚 Key Decisions

See [Architecture Decision Records](./docs/adr/README.md) for details:

- **ADR-001**: Use Supabase (PostgreSQL + realtime)
- **ADR-002**: Use Clerk for authentication
- **ADR-003**: Equal partnership model (no hierarchies)
- **ADR-004**: Mobile-first design approach
- **ADR-005**: Game framework architecture
- **ADR-006**: Prioritize Story Builder as first new game
- **ADR-007**: Stay on free tier services

## 🤝 Contributing

This is a personal project, but we welcome feedback and ideas!

## 📄 License

See [LICENSE](./LICENSE) for details.