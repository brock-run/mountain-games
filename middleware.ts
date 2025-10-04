import { clerkMiddleware } from '@clerk/nextjs/server';

/**
 * Clerk middleware for Mountain Games
 * 
 * Public routes (no auth required):
 * - / (landing page)
 * - /sign-in
 * - /sign-up
 * - /api/webhooks (for Clerk/Supabase webhooks)
 * 
 * Protected routes will be handled at the component/page level
 * using auth() from @clerk/nextjs/server
 */
export default clerkMiddleware();

export const config = {
  matcher: [
    // Skip Next.js internals and all static files
    '/((?!_next|[^?]*\\.(?:html?|css|js(?!on)|jpe?g|webp|png|gif|svg|ttf|woff2?|ico|csv|docx?|xlsx?|zip|webmanifest)).*)',
    // Always run for API routes
    '/(api|trpc)(.*)',
  ],
};

