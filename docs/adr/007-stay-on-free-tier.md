# ADR-007: Stay on Free Tier Services

**Status**: Accepted  
**Date**: 2025-10-04  
**Deciders**: Product team

## Context

We're building a platform for personal use by long-distance partners, starting with 1 partnership and potentially growing to 5-10 partnerships for friends/family. We need to decide on our cost structure and service tier strategy.

### Service Costs

**Supabase**
- Free tier: 500 MB database, 2GB bandwidth/month, 500K Edge Function invocations
- Pro tier: $25/month (8GB database, 250GB bandwidth)

**Clerk**
- Free tier: 500 monthly active users (MAU)
- Pro tier: $25/month (unlimited MAU)

**Vercel**
- Free tier: 100GB bandwidth/month, serverless functions
- Pro tier: $20/month (1TB bandwidth)

### Usage Estimates

**For 10 partnerships (20 users):**
- Database: ~100-200 MB (user data, sessions, stories)
- Bandwidth: ~1-2 GB/month (images, game assets, API calls)
- MAU: 20 users (well under 500)
- Edge Functions: <10K invocations/month

### Philosophy

This is a personal project for connecting with a partner, potentially shared with close friends. The goal is:
- Build meaningful experiences
- Keep it sustainable long-term
- Optimize for simplicity, not scale
- Learn and experiment
- Stay financially sustainable ($0/month preferred)

## Decision

We will **stay on free tier services** and optimize the platform to work within those constraints.

### Free Tier Limits

| Service | Limit | Usage Strategy |
|---------|-------|----------------|
| Supabase DB | 500 MB | Optimize queries, archive old sessions |
| Supabase Bandwidth | 2 GB/month | Optimize images, use CDN for static assets |
| Clerk MAU | 500 users | 10 partnerships = 20 users (plenty of room) |
| Vercel Bandwidth | 100 GB/month | More than enough for our use case |

### Design Constraints

To stay within free tiers, we will:

1. **Optimize images**
   - Use WebP format
   - Compress all uploads
   - Lazy load images
   - Consider using external image hosting (Cloudinary free tier) if needed

2. **Limit stored data**
   - Archive completed game sessions after 90 days
   - Move archived data to JSON exports (download)
   - Keep only active sessions in database

3. **Efficient queries**
   - Use proper indexes
   - Limit result sets
   - Cache frequently accessed data
   - Use Supabase's built-in caching

4. **Monitor usage**
   - Track bandwidth monthly
   - Set up alerts at 75% of limits
   - Optimize if approaching limits

5. **Content strategy**
   - Summit Keepers stories stored as text (efficient)
   - Photos optional (most bandwidth-intensive)
   - Game assets optimized and cached

### Growth Path (If Needed)

If we exceed free tiers:

**Option 1: Stay Free (Preferred)**
- Optimize further
- Reduce data retention
- Add data export features
- Users can archive locally

**Option 2: Minimal Upgrade**
- Supabase Pro: $25/month
- Only if we exceed 500 MB or 2 GB bandwidth
- Re-evaluate if this happens

**Option 3: Monetization (Unlikely)**
- Small fee for new partnerships ($2-5/month per partnership)
- Only if organic growth beyond 10 partnerships
- Not a goal for MVP

## Consequences

### Positive

- **Financially sustainable**: $0/month operational cost
- **Forces good practices**: Optimization is a feature
- **Simple operations**: No billing to manage
- **Learning opportunity**: Work within real constraints
- **Freedom to experiment**: No cost pressure
- **Long-term viable**: Can run indefinitely

### Negative

- **Growth constraints**: Can't scale beyond ~10 partnerships easily
- **Optimization required**: Must be thoughtful about data usage
- **Feature limitations**: Can't add unlimited photo storage, etc.
- **Monitoring needed**: Must watch usage periodically

### Risks

- **Unexpected usage spike**: Could exceed bandwidth limits
  - *Mitigation*: Set up Supabase/Vercel usage alerts
  - *Approach*: Monitor monthly, optimize proactively
  - *Fallback*: Temporary upgrade if needed
  
- **Database growth**: Stories and session data accumulate
  - *Mitigation*: Archive old data, add export features
  - *Approach*: Monthly cleanup of completed sessions >90 days
  
- **Photo storage**: If users upload many photos
  - *Mitigation*: Compress images, use external hosting
  - *Approach*: Consider Cloudinary free tier (25GB/month)

## Implementation Guidelines

### Database Optimization

```sql
-- Archive old sessions (keep last 90 days active)
CREATE OR REPLACE FUNCTION archive_old_sessions()
RETURNS void AS $$
BEGIN
  -- Move to archive table or export to JSON
  DELETE FROM sessions 
  WHERE status = 'completed' 
  AND completed_at < NOW() - INTERVAL '90 days';
END;
$$ LANGUAGE plpgsql;
```

### Image Optimization

```typescript
// Compress images before upload
import imageCompression from 'browser-image-compression';

const options = {
  maxSizeMB: 0.5,
  maxWidthOrHeight: 1920,
  useWebWorker: true,
  fileType: 'image/webp'
};

const compressedFile = await imageCompression(file, options);
```

### Monitoring Dashboard

Create a simple admin page showing:
- Database size (MB used / 500 MB)
- Bandwidth this month (GB used / 2 GB)
- Active users (count / 500)
- Edge function calls (count / 500K)

### Usage Alerts

```typescript
// Check monthly usage
if (bandwidthUsed > 1.5) { // 75% of 2GB
  sendAlert('Approaching bandwidth limit');
}

if (dbSize > 375) { // 75% of 500MB
  sendAlert('Database growing, consider archiving');
}
```

## Future Considerations

- **Self-hosting**: Could move to self-hosted solution if needed
- **Data exports**: Users can export their data anytime
- **Alternative storage**: External image hosting for photos
- **Tiered features**: Keep core free, optional paid features later

## References

- [Supabase Pricing](https://supabase.com/pricing)
- [Clerk Pricing](https://clerk.com/pricing)
- [Vercel Pricing](https://vercel.com/pricing)
- [Optimizing Images for Web](https://web.dev/fast/#optimize-your-images)
- [Database Archival Strategies](https://www.postgresql.org/docs/current/sql-createtable.html)


