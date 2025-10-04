# Environment Variables Setup

This document explains how to set up your environment variables for Mountain Games.

## Required Services

### 1. Clerk (Authentication)

1. Go to [clerk.com](https://clerk.com) and create an account
2. Create a new application
3. Copy the following from your dashboard:
   - `NEXT_PUBLIC_CLERK_PUBLISHABLE_KEY`
   - `CLERK_SECRET_KEY`

### 2. Supabase (Database & Real-time)

1. Go to [supabase.com](https://supabase.com) and create an account
2. Create a new project
3. Go to **Settings > API**
4. Copy the following:
   - `NEXT_PUBLIC_SUPABASE_URL` (Project URL)
   - `NEXT_PUBLIC_SUPABASE_ANON_KEY` (anon/public key)
   - `SUPABASE_SERVICE_ROLE_KEY` (service_role key - **keep secret!**)

## Create .env.local

Create a `.env.local` file in the project root with the following:

```bash
# Clerk Authentication
NEXT_PUBLIC_CLERK_PUBLISHABLE_KEY=pk_test_...
CLERK_SECRET_KEY=sk_test_...
NEXT_PUBLIC_CLERK_SIGN_IN_URL=/sign-in
NEXT_PUBLIC_CLERK_SIGN_UP_URL=/sign-up
NEXT_PUBLIC_CLERK_AFTER_SIGN_IN_URL=/dashboard
NEXT_PUBLIC_CLERK_AFTER_SIGN_UP_URL=/dashboard

# Supabase
NEXT_PUBLIC_SUPABASE_URL=https://your-project.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=your-anon-key
SUPABASE_SERVICE_ROLE_KEY=your-service-role-key

# Application
NODE_ENV=development
NEXT_PUBLIC_APP_URL=http://localhost:3000
```

## Security Notes

- **Never commit `.env.local` to git** (already in `.gitignore`)
- The `SUPABASE_SERVICE_ROLE_KEY` bypasses Row Level Security - use it only in server-side code
- All `NEXT_PUBLIC_*` variables are exposed to the browser
- For production, set these in your Vercel dashboard

## Next Steps

After setting up your `.env.local`:

1. Install dependencies: `npm install`
2. Run the dev server: `npm run dev`
3. Complete Supabase setup (Issue #2)
4. Configure Clerk authentication (Issue #3)

