# ADR-003: Equal Partnership Model

**Status**: Accepted  
**Date**: 2025-10-04  
**Deciders**: Product team

## Context

The platform is designed for two people to play games together. We need to define the relationship model between these two users. Key questions:

1. Is one user the "owner" and the other a "guest"?
2. Do both users have equal permissions?
3. Can users have multiple partners?
4. How do partnerships get established?

The target users are long-distance partners who want to connect through games and creative activities. The relationship is inherently equal—neither person is "hosting" or "leading."

### Considered Options

1. **Room-based model** (like current Memory Mountains)
   - One person creates a room, shares code
   - No persistent relationship
   - Anyone with code can join
   - ❌ No persistence across games
   - ❌ Have to share codes repeatedly

2. **Owner/Guest model**
   - One person is the "owner" who invites
   - Owner has elevated permissions
   - Guest has limited access
   - ❌ Creates hierarchy (not appropriate for partners)
   - ❌ Feels transactional

3. **Equal Partnership model**
   - Both users are equal partners
   - Same permissions for everything
   - One-to-one relationship
   - Persists across all games
   - ✅ Matches real relationship dynamic
   - ✅ Simple to understand

## Decision

We will implement an **Equal Partnership Model** where:

1. **Both partners are equal**: Same permissions, same capabilities
2. **One partner per user**: Keep it simple—one person, one partner
3. **Persistent relationship**: Partnership persists across all games/sessions
4. **Simple invitation**: Either person can initiate, other accepts
5. **No hierarchy**: No "owner," "host," "admin," or special privileges

### Partnership Lifecycle

```
1. User A signs up → No partner (status: 'none')
2. User A generates invite link/code
3. User B receives invite link
4. User B signs up via invite link OR enters code
5. Partnership created (status: 'pending')
6. User A accepts partnership
7. Partnership active (status: 'active')
8. Both users can now play all games together
```

### Data Model

```sql
CREATE TABLE partnerships (
  id UUID PRIMARY KEY,
  user_id_1 UUID REFERENCES users(id),
  user_id_2 UUID REFERENCES users(id),
  status TEXT CHECK (status IN ('pending', 'active', 'paused')),
  invite_code TEXT UNIQUE,
  created_at TIMESTAMPTZ,
  CONSTRAINT different_users CHECK (user_id_1 != user_id_2)
);
```

**Important**: `user_id_1` and `user_id_2` are arbitrary—neither has special meaning. Order doesn't matter.

## Consequences

### Positive

- **Appropriate for relationships**: Matches the real-world dynamic of equal partners
- **Simple to understand**: No complex permissions or role confusion
- **Easy to implement**: No RBAC system needed
- **Natural UX**: Both people feel like equal participants
- **Focused scope**: One partner keeps feature set simple

### Negative

- **No multi-partner support**: Can't play with multiple people (intentional)
- **No group games**: Limited to two-person games (acceptable for MVP)
- **Partnership changes are manual**: If someone wants to change partners, requires manual process
- **Single point of failure**: If partner leaves, need to establish new partnership

### Risks

- **Relationship changes**: What if users want to change partners?
  - *Mitigation*: Manual process initially. Can add self-service later if needed.
  - *Approach*: Mark old partnership as 'paused', create new one
  
- **One partner stops playing**: Active user left without partner
  - *Mitigation*: Acceptable for MVP. Future: could add "pause" option or AI opponent
  
- **User wants to play with multiple people**: Current design doesn't support this
  - *Mitigation*: Out of scope for MVP. Could add "secondary partnerships" later if needed

## Implementation Notes

### Route Protection

All game/activity routes verify:
1. User is authenticated (Clerk middleware)
2. User has an active partnership (Supabase RLS)
3. User is accessing their own partnership data (RLS)

### Invitation Flow Variants

**Variant A: Invite Link**
```
1. User A clicks "Invite Partner"
2. Generate unique invite code (e.g., "ALPINE-472")
3. Create shareable link: /partner/accept/ALPINE-472
4. User B clicks link, signs up
5. Partnership auto-created pending User A acceptance
```

**Variant B: Enter Code**
```
1. User A shares code "ALPINE-472" via text/call
2. User B signs up normally
3. User B enters code in dashboard
4. Partnership created, User A accepts
```

## Future Considerations

- **Multiple partnerships**: Could add support later if use case emerges
- **Partnership history**: Could track past partnerships for data continuity
- **Temporary partners**: Could add "guest mode" for one-off games
- **Partnership metadata**: Could add relationship labels (friends, partners, siblings, etc.)

## References

- [PRD: Partnership Model](../../PRD.md#partnership-model)
- [PRD: User Stories - Authentication](../../PRD.md#authentication--onboarding)
- [Data Model](../../PRD.md#data-model-supabasepostgresql)


