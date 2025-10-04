# ADR-001: Use Supabase for Database and Real-time

**Status**: Accepted  
**Date**: 2025-10-04  
**Deciders**: Product team

## Context

The existing Memory Mountains game uses Firebase Firestore for data storage and real-time synchronization. As we expand into a multi-game platform, we need to decide on a database solution that:

1. Supports real-time synchronization for synchronous gameplay
2. Handles relational data well (users, partnerships, sessions, game state)
3. Provides a good developer experience
4. Has a generous free tier for initial development
5. Team has existing familiarity with the technology

### Considered Options

1. **Firebase Firestore** (current implementation)
   - ✅ Already implemented in Memory Mountains
   - ✅ Great real-time capabilities
   - ✅ Scales well
   - ❌ NoSQL can be awkward for relational data
   - ❌ Less familiar to team
   - ❌ Complex security rules

2. **Supabase**
   - ✅ PostgreSQL (proper relational database)
   - ✅ Real-time subscriptions via Postgres changes
   - ✅ Row Level Security (RLS) is straightforward
   - ✅ Team has more experience with SQL
   - ✅ Better developer experience (SQL, admin panel)
   - ✅ Free tier: 500MB DB, 2GB bandwidth/month
   - ❌ Requires migration from Firebase

3. **Custom Backend** (Node.js + PostgreSQL + WebSockets)
   - ✅ Maximum control
   - ❌ More to maintain
   - ❌ Slower development
   - ❌ No managed hosting on free tier

## Decision

We will use **Supabase** as our database and real-time solution.

### Key Features We'll Use

- **PostgreSQL**: Relational data model with proper foreign keys and constraints
- **Real-time Subscriptions**: Listen to database changes for live gameplay
- **Row Level Security (RLS)**: Enforce partnership data access at the database level
- **Auth Integration**: Works seamlessly with Clerk via webhooks
- **Edge Functions**: For complex game logic if needed
- **Storage**: For future features (photos, avatars)

### Migration Path

1. Set up Supabase project
2. Define schema with migrations
3. Implement RLS policies
4. Set up Clerk webhook for user sync
5. Migrate Memory Mountains from Firebase to Supabase
6. Test real-time synchronization thoroughly

## Consequences

### Positive

- **Better data modeling**: Proper relational structure for users → partnerships → sessions → history
- **Familiar SQL**: Team can write queries more confidently
- **Simpler security**: RLS policies are easier to understand than Firebase rules
- **Better DX**: Supabase Studio provides great admin interface for development
- **Type safety**: Can generate TypeScript types from database schema
- **Free tier sufficient**: Can support 5-10 partnerships easily on free tier

### Negative

- **Migration effort**: Need to refactor existing Memory Mountains code
- **Learning curve**: Team needs to learn Supabase-specific patterns (minimal)
- **Real-time limitations**: Supabase realtime has some constraints (10 events/sec default)
- **Vendor lock-in**: Moving away from Supabase would require significant work (same as Firebase)

### Risks

- **Real-time performance**: Need to test that Supabase realtime performs well for synchronous games
  - *Mitigation*: Test early with Memory Mountains migration, optimize queries
- **Free tier limits**: Could hit bandwidth limits with active usage
  - *Mitigation*: Optimize queries, use connection pooling, monitor usage
- **Supabase availability**: Dependent on Supabase uptime
  - *Mitigation*: Acceptable for MVP, can evaluate alternatives if needed

## References

- [Supabase Documentation](https://supabase.com/docs)
- [Supabase Realtime Guide](https://supabase.com/docs/guides/realtime)
- [Row Level Security Guide](https://supabase.com/docs/guides/auth/row-level-security)
- [PRD: Technical Architecture](../../PRD.md#technical-architecture)


