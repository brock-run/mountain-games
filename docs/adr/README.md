# Architecture Decision Records (ADRs)

This directory contains Architecture Decision Records (ADRs) for the Mountain Games platform.

## What is an ADR?

An Architecture Decision Record (ADR) is a document that captures an important architectural decision made along with its context and consequences.

## Format

Each ADR follows this structure:
- **Title**: Short descriptive title
- **Status**: Proposed, Accepted, Deprecated, or Superseded
- **Date**: When the decision was made
- **Context**: What is the issue we're trying to solve?
- **Decision**: What is the change we're proposing/making?
- **Consequences**: What becomes easier or harder as a result?

## Index

- [ADR-001: Use Supabase for Database and Real-time](./001-use-supabase.md)
- [ADR-002: Use Clerk for Authentication](./002-use-clerk-auth.md)
- [ADR-003: Equal Partnership Model](./003-equal-partnership-model.md)
- [ADR-004: Mobile-First Design Approach](./004-mobile-first-design.md)
- [ADR-005: Game Framework Architecture](./005-game-framework-architecture.md)
- [ADR-006: Prioritize Story Builder as First New Game](./006-prioritize-story-builder.md)
- [ADR-007: Stay on Free Tier Services](./007-stay-on-free-tier.md)

## Contributing

When making a significant architectural decision:
1. Copy the template from `template.md`
2. Number it sequentially
3. Fill in all sections
4. Update this README index
5. Commit with the ADR as part of the change


