# ADR-002: Use Clerk for Authentication

**Status**: Accepted  
**Date**: 2025-10-04  
**Deciders**: Product team

## Context

The current Memory Mountains game has no persistent authentication—users enter their name each time and join via room codes. As we build a platform for long-distance partners to play multiple games over time, we need:

1. Persistent user identity across sessions
2. Simple sign-up/sign-in flow
3. User profile management
4. Session management across devices
5. Minimal complexity (no RBAC, organizations, etc.)

The team wants to explore Clerk specifically because of interest in using it for another project.

### Requirements

- Quick sign-up (<30 seconds)
- Multiple auth providers (email, Google, GitHub)
- Works well with Next.js App Router
- Free tier supports our usage
- Easy to integrate with Supabase
- Simple to implement (no complex permissions)

### Considered Options

1. **Clerk**
   - ✅ Excellent Next.js integration
   - ✅ Beautiful pre-built UI components
   - ✅ Multiple sign-in methods
   - ✅ Webhooks for user sync
   - ✅ Middleware for route protection
   - ✅ Free tier: 500 monthly active users
   - ✅ Team wants to learn it
   - ❌ Another service to manage

2. **NextAuth.js**
   - ✅ Free (self-hosted)
   - ✅ Popular in Next.js ecosystem
   - ❌ More configuration required
   - ❌ Need to handle UI ourselves
   - ❌ More boilerplate code

3. **Supabase Auth**
   - ✅ Integrated with Supabase
   - ✅ Free with Supabase
   - ❌ Less mature than Clerk
   - ❌ More manual UI work
   - ❌ Doesn't align with learning goals

## Decision

We will use **Clerk** for authentication.

### Implementation Approach

- **Sign-in methods**: Email, Google, GitHub (configurable)
- **User profile**: Use Clerk's built-in profile management
- **Session management**: Automatic token refresh via Clerk
- **Route protection**: Clerk middleware protects authenticated routes
- **User sync**: Webhook syncs Clerk users to Supabase `users` table
- **Keep it simple**: No roles, permissions, or organizations

### What We Won't Use

- Custom roles/permissions (not needed for two-person partnerships)
- Organizations (just individual users in partnerships)
- Complex RBAC
- Paid features beyond basic auth

## Consequences

### Positive

- **Fast implementation**: Pre-built components get us to market faster
- **Great DX**: Clerk's Next.js SDK is developer-friendly
- **Professional UI**: Auth flows look polished out of the box
- **Reliable**: Clerk handles security, sessions, tokens
- **Learning opportunity**: Team gains experience with Clerk for future projects
- **Free tier sufficient**: 500 MAU is plenty for 5-10 partnerships

### Negative

- **External dependency**: Relies on Clerk service availability
- **Cost at scale**: Would need to upgrade if we grow beyond 500 MAU (unlikely for MVP)
- **Vendor lock-in**: Switching auth providers later would be significant work
- **Added complexity**: One more service to configure/manage

### Risks

- **Clerk downtime**: Users can't sign in if Clerk is down
  - *Mitigation*: Acceptable for MVP; Clerk has good uptime SLA
- **Free tier limits**: Could hit 500 MAU limit
  - *Mitigation*: Unlikely with target of 5-10 partnerships; can upgrade if needed
- **Webhook reliability**: User sync depends on webhooks working
  - *Mitigation*: Implement retry logic; can manually sync if needed

## Implementation Notes

```typescript
// Clerk → Supabase webhook flow
1. User signs up in Clerk
2. Clerk fires webhook to /api/webhooks/clerk
3. Webhook handler creates user in Supabase users table
4. User data is now available in both systems
5. Clerk handles auth, Supabase handles data
```

### Environment Variables Needed

```
# Clerk
NEXT_PUBLIC_CLERK_PUBLISHABLE_KEY
CLERK_SECRET_KEY
CLERK_WEBHOOK_SECRET

# Supabase
NEXT_PUBLIC_SUPABASE_URL
NEXT_PUBLIC_SUPABASE_ANON_KEY
SUPABASE_SERVICE_ROLE_KEY
```

## References

- [Clerk Documentation](https://clerk.com/docs)
- [Clerk + Next.js Guide](https://clerk.com/docs/quickstarts/nextjs)
- [Clerk Webhooks](https://clerk.com/docs/integrations/webhooks)
- [PRD: Authentication with Clerk](../../PRD.md#authentication-with-clerk)


