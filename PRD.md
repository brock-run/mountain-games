# Product Requirements Document: Mountain Games
## Two-Person Interactive Games Platform

**Version:** 1.0  
**Date:** October 4, 2025  
**Status:** Planning

---

## Executive Summary

Mountain Games is a collection of interactive two-person games and activities designed for a single pair of users to play together both synchronously (real-time) and asynchronously (turn-based). The platform will evolve from the existing Memory Flip Battle game into a comprehensive framework that supports multiple game types while maintaining simplicity through lightweight authentication.

---

## Background & Context

### Current State
- Single game: **Memory Flip Battle** (mountain-themed memory/matching card game)
- Real-time multiplayer using Firebase Firestore
- Room-based sessions with shareable codes (e.g., "PEAKS-472")
- No persistent identity or authentication
- Built with Next.js App Router, TypeScript, Tailwind CSS, Framer Motion

### Target Audience
Two long-distance partners who share a love of:
- Mountains, exploration, skiing, and hiking
- Co-creative storytelling (Summit Keepers universe)
- Relationship-building activities and meaningful connection
- Both real-time play sessions and casual turn-based activities

### Problem Statement
The current implementation is tightly coupled to a single game and lacks:
1. User identity persistence across sessions
2. Game history and statistics
3. Extensible architecture for adding new games
4. Support for asynchronous gameplay patterns
5. User relationship management (the same two people)
6. Relationship-building focused activities
7. Integration with shared creative projects (like Summit Keepers)

---

## Goals & Objectives

### Primary Goals
1. **Framework Architecture**: Create a reusable game framework that simplifies adding new two-person games
2. **Simple Authentication**: Implement Clerk for easy, secure user authentication without complexity
3. **Dual Play Modes**: Support both synchronous (real-time) and asynchronous (turn-based) gameplay
4. **Persistent Identity**: Track user history, preferences, and game statistics
5. **Partnership Model**: Equal partnership between two users who play together
6. **Relationship Focus**: Prioritize games and activities that build connection and deepen relationships
7. **Mountain Theme**: Weave love of mountains, exploration, and outdoor activities throughout experiences

### Success Criteria
- Add 5+ additional games/activities within first two months of framework completion
- 100% of game logic reusable through framework patterns
- Authentication flow takes <30 seconds for new users
- Session persistence works seamlessly across devices
- Both sync and async games feel natural and intuitive
- Partners feel more connected after using the platform
- Story Builder becomes a regular creative outlet

---

## User Stories

### Authentication & Onboarding
- **US-1**: As a new user, I want to sign up quickly using Clerk (email, Google, etc.) so I can start playing
- **US-2**: As a returning user, I want to be automatically signed in so I can resume playing immediately
- **US-3**: As a user, I want to invite my partner by sharing a link so we can establish our partnership as equals
- **US-4**: As a user, I want to see my partner's online status so I know if they're available for real-time games
- **US-5**: As a user, I want my partner and I to have equal permissions and capabilities

### Game Selection & Management
- **US-6**: As a user, I want to see all available games in a gallery so I can choose what to play
- **US-7**: As a user, I want to see which games support sync vs async play modes
- **US-8**: As a user, I want to continue in-progress games from where I left off
- **US-9**: As a user, I want to see game history and statistics for all games played
- **US-10**: As a user, I want to easily find relationship-building activities when we want to connect deeply

### Gameplay Experience
- **US-11**: As a user, I want to start a new game session and have my partner automatically invited
- **US-12**: As a user in a real-time game, I want to see my partner's actions immediately
- **US-13**: As a user in an async game, I want to be gently notified when it's my turn (not pushy)
- **US-14**: As a user, I want game state to persist if I close my browser or lose connection
- **US-15**: As a user, I want to switch between games without losing progress
- **US-16**: As a user on mobile, I want the experience to be optimized for my phone
- **US-17**: As a user, I want activities that help me learn more about my partner

### Creative & Connection Features
- **US-18**: As a user, I want to send quick reactions or messages during gameplay
- **US-19**: As a user, I want to see overall statistics for our partnership (games played, stories written, prompts completed)
- **US-20**: As a user, I want to challenge my partner to specific games
- **US-21**: As a user, I want to co-write stories in our Summit Keepers universe
- **US-22**: As a user, I want to explore the Summit Keepers world through interactive activities
- **US-23**: As a user, I want activities that celebrate our shared love of mountains and adventure

---

## Technical Architecture

### Technology Stack

#### Core Framework
- **Frontend**: Next.js 14+ (App Router), TypeScript
- **Styling**: Tailwind CSS, shadcn/ui components
- **Animations**: Framer Motion
- **Authentication**: Clerk
- **Database**: Supabase (PostgreSQL + real-time subscriptions)
- **Hosting**: Vercel

#### Rationale
- Next.js App Router: Modern React patterns, great DX, Vercel deployment
- Clerk: Simple auth, great Next.js integration, handles complexity
- Supabase: PostgreSQL with real-time capabilities, better developer experience, more familiar
- Tailwind + shadcn/ui: Consistent, beautiful UI components
- Mobile-first: Optimized for phone usage as primary device

### Authentication with Clerk

#### Implementation Strategy
```typescript
// Simple, minimal Clerk setup
// No complex roles or permissions needed
// Just authenticated user identity
// Equal partnership model - no hierarchies

interface User {
  clerkId: string;          // From Clerk
  email: string;
  displayName: string;
  avatarUrl?: string;
  createdAt: timestamp;
  lastSeen: timestamp;
}
```

#### Key Features to Use
- **Sign Up/Sign In**: Email, Google, GitHub (configurable, Clerk free tier: 500 MAU)
- **User Profile**: Built-in profile management
- **Session Management**: Automatic token refresh
- **Middleware**: Protect game routes
- **Webhooks**: Sync user data to Supabase

#### What to Avoid
- Custom roles/permissions (not needed)
- Organizations (just two people)
- Complex RBAC (role-based access control)
- Paid features beyond basic auth

### Data Model (Supabase/PostgreSQL)

#### Core Tables

```sql
-- users table
CREATE TABLE users (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  clerk_id TEXT UNIQUE NOT NULL,
  email TEXT NOT NULL,
  display_name TEXT NOT NULL,
  avatar_url TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  last_seen TIMESTAMPTZ DEFAULT NOW(),
  partner_id UUID REFERENCES users(id),
  partnership_status TEXT DEFAULT 'none' CHECK (partnership_status IN ('none', 'invited', 'active')),
  preferences JSONB DEFAULT '{"notifications": true, "theme": "auto"}'
);

-- partnerships table
CREATE TABLE partnerships (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id_1 UUID NOT NULL REFERENCES users(id),
  user_id_2 UUID NOT NULL REFERENCES users(id),
  status TEXT DEFAULT 'pending' CHECK (status IN ('pending', 'active', 'paused')),
  invite_code TEXT UNIQUE,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  stats JSONB DEFAULT '{"gamesPlayed": 0, "totalSessions": 0}',
  CONSTRAINT different_users CHECK (user_id_1 != user_id_2)
);

-- games table (game definitions)
CREATE TABLE games (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  description TEXT,
  icon TEXT,
  play_mode TEXT CHECK (play_mode IN ('sync', 'async', 'both')),
  category TEXT CHECK (category IN ('competitive', 'cooperative', 'creative', 'relationship')),
  min_players INT DEFAULT 2,
  max_players INT DEFAULT 2,
  settings JSONB DEFAULT '{}',
  active BOOLEAN DEFAULT true,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- sessions table (game instances)
CREATE TABLE sessions (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  game_id TEXT NOT NULL REFERENCES games(id),
  partnership_id UUID NOT NULL REFERENCES partnerships(id),
  user_id_1 UUID NOT NULL REFERENCES users(id),
  user_id_2 UUID NOT NULL REFERENCES users(id),
  status TEXT DEFAULT 'active' CHECK (status IN ('active', 'completed', 'abandoned')),
  play_mode TEXT CHECK (play_mode IN ('sync', 'async')),
  game_state JSONB DEFAULT '{}',
  current_turn UUID REFERENCES users(id),
  winner UUID REFERENCES users(id),
  metadata JSONB DEFAULT '{"moves": 0}',
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW(),
  completed_at TIMESTAMPTZ
);

-- session_history table (move log)
CREATE TABLE session_history (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  session_id UUID NOT NULL REFERENCES sessions(id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES users(id),
  action TEXT NOT NULL,
  data JSONB DEFAULT '{}',
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- summit_keepers_content table (for story/world content)
CREATE TABLE summit_keepers_content (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  partnership_id UUID NOT NULL REFERENCES partnerships(id),
  content_type TEXT CHECK (content_type IN ('story', 'adventure_choice', 'trivia', 'location', 'character')),
  title TEXT,
  content TEXT,
  metadata JSONB DEFAULT '{}',
  created_by UUID REFERENCES users(id),
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Enable Row Level Security
ALTER TABLE users ENABLE ROW LEVEL SECURITY;
ALTER TABLE partnerships ENABLE ROW LEVEL SECURITY;
ALTER TABLE sessions ENABLE ROW LEVEL SECURITY;
ALTER TABLE session_history ENABLE ROW LEVEL SECURITY;
ALTER TABLE summit_keepers_content ENABLE ROW LEVEL SECURITY;

-- Real-time subscriptions for live gameplay
ALTER PUBLICATION supabase_realtime ADD TABLE sessions;
ALTER PUBLICATION supabase_realtime ADD TABLE session_history;
```

#### TypeScript Interfaces

```typescript
interface User {
  id: string;
  clerkId: string;
  email: string;
  displayName: string;
  avatarUrl?: string;
  createdAt: string;
  lastSeen: string;
  partnerId?: string;
  partnershipStatus: 'none' | 'invited' | 'active';
  preferences: {
    notifications: boolean;
    theme: 'light' | 'dark' | 'auto';
  };
}

interface Partnership {
  id: string;
  userId1: string;
  userId2: string;
  status: 'pending' | 'active' | 'paused';
  inviteCode?: string;
  createdAt: string;
  stats: {
    gamesPlayed: number;
    totalSessions: number;
  };
}

interface GameDefinition {
  id: string;
  name: string;
  description: string;
  icon: string;
  playMode: 'sync' | 'async' | 'both';
  category: 'competitive' | 'cooperative' | 'creative' | 'relationship';
  minPlayers: number;
  maxPlayers: number;
  settings: Record<string, any>;
  active: boolean;
}

interface GameSession {
  id: string;
  gameId: string;
  partnershipId: string;
  userId1: string;
  userId2: string;
  status: 'active' | 'completed' | 'abandoned';
  playMode: 'sync' | 'async';
  gameState: Record<string, any>;
  currentTurn?: string;
  winner?: string;
  metadata: {
    moves: number;
    duration?: number;
    rounds?: number;
  };
  createdAt: string;
  updatedAt: string;
  completedAt?: string;
}
```

---

## Game Framework Architecture

### Abstract Game Interface

Every game implements a standard interface:

```typescript
interface Game {
  // Metadata
  id: string;
  name: string;
  description: string;
  icon: string;
  playMode: 'sync' | 'async' | 'both';
  
  // Lifecycle methods
  initialize: (settings: GameSettings) => GameState;
  validateMove: (state: GameState, move: GameMove, userId: string) => boolean;
  applyMove: (state: GameState, move: GameMove) => GameState;
  checkEndCondition: (state: GameState) => GameResult | null;
  
  // UI Components
  GameBoard: React.ComponentType<GameBoardProps>;
  GameLobby: React.ComponentType<GameLobbyProps>;
  GameResults: React.ComponentType<GameResultsProps>;
  
  // Configuration
  defaultSettings: GameSettings;
  settingsSchema: JSONSchema; // For dynamic settings UI
}

interface GameState {
  sessionId: string;
  gameId: string;
  status: 'waiting' | 'active' | 'completed';
  players: Record<string, PlayerState>;
  currentTurn?: string;
  // Game-specific data
  [key: string]: any;
}

interface GameMove {
  userId: string;
  timestamp: Timestamp;
  type: string;
  data: any;
}

interface GameResult {
  winner?: string;
  draw?: boolean;
  stats: Record<string, any>;
}
```

### Game Registry

```typescript
// lib/games/registry.ts
import { MemoryMountains } from './memory-mountains';
import { TicTacToe } from './tic-tac-toe';
import { WordLadder } from './word-ladder';
// ... more games

export const GAME_REGISTRY: Record<string, Game> = {
  'memory-mountains': MemoryMountains,
  'tic-tac-toe': TicTacToe,
  'word-ladder': WordLadder,
};

export function getGame(gameId: string): Game {
  return GAME_REGISTRY[gameId];
}

export function listGames(): Game[] {
  return Object.values(GAME_REGISTRY).filter(g => g.active);
}
```

### Shared Game Hooks (Supabase)

```typescript
// hooks/useGameSession.ts
export function useGameSession(sessionId: string) {
  const [session, setSession] = useState<GameSession | null>(null);
  const [loading, setLoading] = useState(true);
  
  // Subscribe to session updates with Supabase realtime
  useEffect(() => {
    const channel = supabase
      .channel(`session:${sessionId}`)
      .on('postgres_changes', 
        { 
          event: '*', 
          schema: 'public', 
          table: 'sessions',
          filter: `id=eq.${sessionId}`
        },
        (payload) => setSession(payload.new as GameSession)
      )
      .subscribe();
    
    return () => {
      supabase.removeChannel(channel);
    };
  }, [sessionId]);
  
  const makeMove = async (move: GameMove) => {
    // Validate, apply, save to Supabase
  };
  
  return { session, loading, makeMove };
}

// hooks/usePartnership.ts
export function usePartnership() {
  const { user } = useUser();
  const [partnership, setPartnership] = useState<Partnership | null>(null);
  const [partner, setPartner] = useState<User | null>(null);
  
  // Load partnership and partner data from Supabase
  useEffect(() => {
    if (!user) return;
    
    // Query partnerships table
    const loadPartnership = async () => {
      const { data } = await supabase
        .from('partnerships')
        .select('*, users!partnerships_user_id_2_fkey(*)')
        .or(`user_id_1.eq.${user.id},user_id_2.eq.${user.id}`)
        .eq('status', 'active')
        .single();
      
      setPartnership(data);
      // Set partner data...
    };
    
    loadPartnership();
  }, [user]);
  
  return { partnership, partner };
}
```

---

## User Interface Design

### Navigation Structure

```
/                           → Landing page (public)
/sign-in                    → Clerk sign in
/sign-up                    → Clerk sign up
/dashboard                  → Main hub (authenticated)
  - Active games
  - Game gallery
  - Partner status
  - Recent activity

/partner/invite             → Send partner invite
/partner/accept/:code       → Accept partner invite

/games                      → Browse all games
/games/:gameId              → Game details
/games/:gameId/play         → Start new session
/sessions/:sessionId        → Active game session
/history                    → Past games & stats
/profile                    → User settings
```

### Dashboard Layout (Main Hub)

```
┌─────────────────────────────────────────────────┐
│ 🏔️ Mountain Games              Partner: [Alex] │
├─────────────────────────────────────────────────┤
│                                                 │
│  Active Games (2)                              │
│  ┌───────────────────┐  ┌───────────────────┐ │
│  │ 🏔️ Memory Flip   │  │ ⭕ Tic Tac Toe   │ │
│  │ Your turn!        │  │ Alex's turn       │ │
│  │ Round 2/3         │  │ 5 moves           │ │
│  └───────────────────┘  └───────────────────┘ │
│                                                 │
│  Start New Game                                │
│  ┌─────┐ ┌─────┐ ┌─────┐ ┌─────┐ ┌─────┐    │
│  │ 🏔️  │ │ ⭕  │ │ 📝  │ │ 🎯  │ │ 🎲  │    │
│  └─────┘ └─────┘ └─────┘ └─────┘ └─────┘    │
│                                                 │
│  Recent Activity                               │
│  • You won Memory Mountains! (2h ago)         │
│  • Alex invited you to Word Ladder (1d ago)   │
│                                                 │
└─────────────────────────────────────────────────┘
```

### Game Session Layout

```
┌─────────────────────────────────────────────────┐
│ ← Back to Dashboard         🏔️ Memory Mountains│
├─────────────────────────────────────────────────┤
│                                                 │
│  Players                    Round 2 of 3        │
│  You (⭐ 4)      Alex (⭐ 3)                    │
│                                                 │
│  ┌───────────────────────────────────────────┐ │
│  │                                           │ │
│  │           [Game Board Area]              │ │
│  │                                           │ │
│  └───────────────────────────────────────────┘ │
│                                                 │
│  💬 Quick Messages:                            │
│  [Nice move!] [Your turn] [One more?]         │
│                                                 │
└─────────────────────────────────────────────────┘
```

---

## Authentication Flow (Clerk Integration)

### Setup Steps
1. Create Clerk account and application
2. Install `@clerk/nextjs`
3. Add middleware to protect routes
4. Create webhook for user sync
5. Implement partnership invitation flow

### Implementation Outline

```typescript
// middleware.ts
import { authMiddleware } from "@clerk/nextjs";

export default authMiddleware({
  publicRoutes: ["/", "/sign-in", "/sign-up"],
});

export const config = {
  matcher: ["/((?!.*\\..*|_next).*)", "/", "/(api|trpc)(.*)"],
};

// app/dashboard/page.tsx
import { currentUser } from "@clerk/nextjs";
import { createClient } from "@supabase/supabase-js";

export default async function DashboardPage() {
  const user = await currentUser();
  if (!user) redirect("/sign-in");
  
  // Load user data from Supabase
  const supabase = createClient(
    process.env.NEXT_PUBLIC_SUPABASE_URL!,
    process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!
  );
  
  const { data: userData } = await supabase
    .from('users')
    .select('*, partnerships(*)')
    .eq('clerk_id', user.id)
    .single();
  
  // Render dashboard with userData
}

// api/webhooks/clerk/route.ts
import { Webhook } from 'svix';
import { createClient } from '@supabase/supabase-js';

export async function POST(req: Request) {
  const payload = await req.json();
  
  // Sync Clerk user to Supabase users table
  if (payload.type === 'user.created') {
    const supabase = createClient(
      process.env.SUPABASE_URL!,
      process.env.SUPABASE_SERVICE_ROLE_KEY! // Service role for admin operations
    );
    
    await supabase.from('users').insert({
      clerk_id: payload.data.id,
      email: payload.data.email_addresses[0].email_address,
      display_name: payload.data.first_name || 'User',
      avatar_url: payload.data.image_url,
    });
  }
  
  return Response.json({ received: true });
}
```

### Partnership Flow

**Scenario 1: First User**
1. User signs up with Clerk
2. Lands on dashboard with "Invite Partner" prompt
3. Clicks invite → generates invite code/link
4. Shares with partner

**Scenario 2: Second User**
1. Partner receives invite link
2. Signs up with Clerk via invite link
3. Partnership automatically created
4. Both users can now play games

**Scenario 3: Existing Users**
1. User A generates invite code
2. User B enters code in their dashboard
3. Partnership request sent
4. User A accepts → partnership active

---

## Key Features: Story Builder & Summit Keepers

> **Note**: These are high-level descriptions for roadmap planning. Detailed specifications will be developed during implementation phases.

### Story Builder

**Overview**: A collaborative story writing activity where partners take turns adding to a shared narrative.

**Key Characteristics**:
- **Mode**: Async (turn-based)
- **Category**: Creative
- **Priority**: Phase 4 (First new game after framework)

**Core Concept**:
Partners collaboratively write stories by taking turns adding 1-3 sentences. Each person builds on what the other has written, creating unique narratives together. Can be used for general creative writing or themed around the Summit Keepers universe.

**Why It Matters**:
- Addresses core relationship-building goal
- Provides creative outlet for partners
- Foundation for Summit Keepers integration
- Validates async gameplay patterns in framework

**Implementation Notes**:
- Rich text editor (TipTap) for writing
- Mobile-optimized writing experience
- Story archive for completed stories
- Optional prompts/themes to spark creativity
- Can toggle "Summit Keepers" mode for themed prompts

**Detailed specifications**: See `docs/specs/story-builder.md` (TBD during Phase 4)

---

### Summit Keepers Integration

**Overview**: A suite of interactive activities based on the co-written Summit Keepers fictional universe.

**Background**: Summit Keepers is a co-written story about mountain guides, climbing culture, and the Alpine Concord. The rich world-building (characters like Rhys and Linnea, locations like Frostbridge, objects like bells and mirrors) provides material for multiple interactive experiences.

**Planned Activities**:

1. **Story Weaver** (Phase 5)
   - Extended version of Story Builder with Summit Keepers prompts
   - Prompts based on characters, locations, and world elements
   - Stories can be archived as part of the universe

2. **Choose Your Path** (Phase 5)
   - Interactive branching adventure
   - Pre-written scenarios with choice points
   - Multiple playthroughs to explore all branches

3. **Alpine Trivia** (Phase 5)
   - Test knowledge of the Summit Keepers world
   - Questions about characters, locations, plot points
   - Can add questions as the universe expands

4. **World Explorer** (Phase 5)
   - Collaborative wiki/map of the Summit Keepers world
   - Document locations, characters, traditions
   - Visual map that grows over time

**Why It Matters**:
- Celebrates shared creative project
- Deepens engagement with co-created universe
- Provides variety of interaction modes (sync and async)
- Unique value proposition (personalized to partners)

**Implementation Notes**:
- Dedicated `summit_keepers_content` table in database
- References existing writing guides in `docs/summit-keepers/`
- Can be extended as the universe evolves
- Activities work independently but share content library

**Detailed specifications**: See `docs/specs/summit-keepers-suite.md` (TBD during Phase 5)

---

## Game Ideas & Examples

### Existing
1. **Memory Mountains** ✅ (Already built)
   - Sync gameplay
   - Card matching with Truth/Dare prompts
   - Mountain-themed cards

---

### Synchronous Games (Real-time)

2. **Typing Race: Mountain Edition**
   - Race to type mountain-themed quotes, trail names, or Summit Keepers passages
   - Live WPM tracking
   - Best of 3 rounds
   - **Category**: Competitive

---

### Asynchronous Games (Turn-based)

3. **Word Ladder**
   - Transform one word to another (e.g., PEAK → HIKE)
   - Change one letter at a time
   - Take turns, no time pressure
   - Mountain vocabulary focus
   - **Category**: Competitive

4. **Story Builder** 🎯 (Priority for MVP)
   - Collaborative story writing
   - Each person adds 1-3 sentences per turn
   - Continue until agreed ending
   - Can be general or Summit Keepers focused
   - **Category**: Creative

5. **Photo Challenge: Mountain Moments**
   - Daily/weekly prompts (e.g., "sunrise view", "adventure gear", "cozy spot")
   - Each person submits a photo
   - Share and react (not competitive)
   - Build a shared photo gallery
   - **Category**: Relationship

6. **Trail Memory Journal**
   - Take turns adding entries about past adventures
   - Prompts like "Best mountain meal", "Scariest weather", "Funniest moment"
   - Build a shared memory book
   - **Category**: Relationship

7. **Peak-to-Peak Questions**
   - Deep conversation prompts specific to relationship building
   - Take turns asking and answering
   - Categories: Dreams, Memories, Gratitude, Future Plans
   - Mountain/adventure themed when possible
   - **Category**: Relationship

8. **Bucket List Builder**
   - Collaboratively build adventure bucket list
   - Add peaks to climb, trails to hike, places to ski
   - Vote on priorities, add details, plan together
   - **Category**: Relationship/Cooperative

---

### Summit Keepers Games (Both Sync & Async)

**The Summit Keepers universe provides rich material for multiple activities:**

9. **Summit Keepers: Story Weaver** 🎯
   - **Mode**: Async (primary), Sync (optional)
   - **Type**: Co-writing prompts based on Summit Keepers world
   - **How it works**:
     - Prompts based on characters (Rhys, Linnea), locations (Alpine Concord), objects (bells, mirrors, rope)
     - Take turns writing 2-3 sentences
     - Can be episodic or free-form
     - Archive completed stories
   - **Category**: Creative
   - **Examples**:
     - "Rhys discovers a bell that won't tune properly. What happens next?"
     - "Linnea finds a threadmark that leads somewhere unexpected..."
     - "The tea ceremony at Frostbridge reveals something important..."

10. **Summit Keepers: Choose Your Path** 🎯
    - **Mode**: Both sync and async
    - **Type**: Interactive choose-your-own-adventure in the Summit Keepers world
    - **How it works**:
      - Pre-written branching story segments
      - Players make choices together (or vote if async)
      - Different paths lead to different story outcomes
      - Can replay to explore all branches
    - **Category**: Cooperative
    - **Example structure**:
      - Starting scenario: "You're investigating missing Threadmarks at Frostbridge..."
      - Choice A: "Trust the local guide" vs Choice B: "Follow the mirror trail alone"
      - Outcomes vary based on choices

11. **Summit Keepers: Alpine Trivia**
    - **Mode**: Sync (live quiz) or Async (take turns)
    - **Type**: Trivia about the Summit Keepers world
    - **How it works**:
      - Questions about characters, locations, plot points, world-building
      - Tests knowledge of your co-created universe
      - Add new questions as the story evolves
      - Keep score or just play for fun
    - **Category**: Competitive
    - **Example questions**:
      - "What does Rhys always do before drinking tea?"
      - "Which peak is home to the Tinker Guild?"
      - "What are the Peak Masters' true motivations?"

12. **Summit Keepers: World Explorer**
    - **Mode**: Async
    - **Type**: Explore and document the Summit Keepers world
    - **How it works**:
      - Add locations, characters, objects to a shared wiki/map
      - Take turns describing new peaks, settlements, or traditions
      - Visual map that grows over time
      - Can reference during Story Weaver sessions
    - **Category**: Creative/Cooperative

---

### Future Game Ideas (Post-MVP)

13. **Alpine Code: Climbing Routes**
    - Puzzle game where you plan climbing routes together
    - Grid-based, mark holds, anchors, belays
    - **Category**: Cooperative

14. **Weather Report**
    - Daily/weekly: Share your actual weather + mood forecast
    - Simple check-in ritual
    - **Category**: Relationship

15. **Expedition Planner**
    - Plan real future trips together
    - Research locations, book dates, create packing lists
    - **Category**: Relationship/Planning

---

## Technical Implementation Plan

### Phase 1: Foundation (Week 1-2)
- [ ] Set up Supabase project and database
- [ ] Set up Clerk authentication
- [ ] Create user data model in Supabase
- [ ] Set up Row Level Security policies
- [ ] Build partnership system (equal partners, invite/accept flow)
- [ ] Create dashboard shell (mobile-first)
- [ ] Implement middleware and route protection
- [ ] Set up Clerk → Supabase webhook for user sync

### Phase 2: Game Framework (Week 2-3)
- [ ] Design abstract game interface
- [ ] Create game registry system
- [ ] Build reusable game hooks (with Supabase realtime)
- [ ] Develop session management
- [ ] Create shared UI components (mobile-optimized)
- [ ] Add game categories (competitive, cooperative, creative, relationship)

### Phase 3: Refactor Memory Mountains (Week 3)
- [ ] Migrate from Firebase to Supabase
- [ ] Extract Memory Mountains into game framework
- [ ] Adapt to new data model
- [ ] Test framework with existing game
- [ ] Document patterns for future games
- [ ] Ensure mobile experience is great

### Phase 4: Story Builder (Week 4) 🎯 Priority
- [ ] Implement Story Builder (async turn-based)
- [ ] Rich text editor for entries
- [ ] Story archive and viewing
- [ ] Optional Summit Keepers prompts
- [ ] Mobile-optimized writing experience
- [ ] Test with real usage

### Phase 5: Summit Keepers Games (Week 5-6)
- [ ] Implement Story Weaver with Summit Keepers prompts
- [ ] Add Summit Keepers content table
- [ ] Build Choose Your Path (simple branching first)
- [ ] Create World Explorer (shared wiki/map)
- [ ] Test co-creative flow

### Phase 6: Relationship Games (Week 7)
- [ ] Peak-to-Peak Questions
- [ ] Photo Challenge: Mountain Moments
- [ ] Trail Memory Journal
- [ ] Test relationship-building effectiveness

### Phase 7: Polish & Launch (Week 8)
- [ ] Add gentle notifications (turn alerts for async games)
- [ ] Implement game history/stats
- [ ] Polish UI/UX across all views (especially mobile)
- [ ] Performance optimization
- [ ] Deploy to production (Vercel)
- [ ] Stay on free tier (Supabase, Clerk)

---

## Non-Functional Requirements

### Performance
- Initial page load (mobile): <2 seconds on 4G
- Real-time move latency: <500ms
- Supabase queries optimized with proper indexes
- Optimistic UI updates for instant feedback
- Images optimized for mobile

### Scalability
- Built for 1 partnership initially (can scale to ~10 partnerships on free tier)
- Supabase free tier: 500 MB database, 2GB bandwidth/month, 500K Edge Function invocations
- Clerk free tier: 500 monthly active users (more than enough)
- Plan to stay on free tier; simple usage patterns

### Security
- All routes protected by Clerk middleware
- Supabase Row Level Security (RLS) enforces partnership checks
- No user can access another partnership's data
- Input validation on all game moves
- Environment variables for all secrets

### Reliability
- Automatic session recovery after disconnect
- Periodic auto-save (every 30s in active games)
- Error boundaries for graceful failures
- Clear error messages for users

### Accessibility
- Keyboard navigation for all games
- ARIA labels on interactive elements
- Color contrast meets WCAG AA standards
- Mobile-first responsive design (optimized for phone, scales up to tablet/desktop)
- Touch-friendly tap targets (minimum 44x44px)

---

## Open Questions & Decisions Needed

### Authentication
- **Q**: Should we allow one user to have multiple partners? ✅
  - **Decision**: No, one partner only. Keep it simple. Equal partnership.

- **Q**: What if someone wants to change partners? ✅
  - **Decision**: Manual process initially. Can add self-service later if needed.

- **Q**: Who is the "primary" user? ✅
  - **Decision**: Neither. Equal partnership with equal permissions.

### Game Features
- **Q**: Should games have chat built in? ✅
  - **Decision**: Start with pre-defined quick reactions/messages. Full chat can come later.

- **Q**: Do we need game replays? ✅
  - **Decision**: Nice to have, but not MVP. Focus on stats/history first.

- **Q**: What type of game should be added first? ✅
  - **Decision**: Story Builder (async) for relationship building and co-creativity.

### Technical
- **Q**: Firebase vs Supabase vs custom backend? ✅
  - **Decision**: Supabase. Better developer experience, more familiar, PostgreSQL, free tier works well.

- **Q**: Mobile app or PWA? ✅
  - **Decision**: Mobile-first responsive web app. PWA features later. Native apps only if needed much later.

- **Q**: Stay on free tier? ✅
  - **Decision**: Yes, optimize for free tier. Simple usage patterns (1-10 partnerships max).

---

## Success Metrics

### User Engagement
- Primary partnership uses platform 3+ times per week
- Story Builder: 2+ collaborative stories written per month
- Session completion rate: >85% of started activities are completed
- Partners report feeling more connected
- Return rate: Active usage for 6+ months

### Technical Health
- Uptime: 99%+ (Vercel + Supabase)
- Average load time (mobile): <2s on 4G
- Real-time latency: <500ms p95
- Error rate: <1% of sessions
- Stays within free tier limits

### Growth
- Month 1: 1 partnership (primary users)
- Month 3: 2-3 partnerships (close friends/family for testing)
- Month 6: 5-10 partnerships (organic growth)
- Focus: Depth over breadth, quality over quantity

---

## Future Considerations (Post-MVP)

### Features
- **Achievements & Badges**: Reward streaks, game variety, skill milestones
- **Custom Games**: Let users create simple game variants
- **Game Scheduling**: Calendar integration for async games
- **Notifications**: Email/SMS/Push when it's your turn
- **Themes**: Different visual themes (mountain, beach, forest, etc.)
- **Seasons/Events**: Special games for holidays

### Technical Enhancements
- **WebRTC**: For video chat during games
- **AI Opponent**: Play against bot when partner unavailable
- **Game Recording**: Replay entire game sessions
- **Analytics Dashboard**: Detailed statistics and insights
- **API**: Allow third-party game integrations

### Business Model
- Free tier: All current features
- Premium tier ($5/month per partnership):
  - Unlimited game history (free tier limited to 30 days)
  - Advanced statistics
  - Priority support
  - Early access to new games
  - Custom themes

---

## Appendix

### Tech Stack Summary
- **Frontend**: Next.js 14+, TypeScript, React
- **Styling**: Tailwind CSS, shadcn/ui, Framer Motion
- **Auth**: Clerk (free tier: 500 MAU)
- **Database**: Supabase (PostgreSQL + realtime)
- **Hosting**: Vercel (free tier)
- **CI/CD**: GitHub → Vercel automatic deploys

### Key Dependencies
```json
{
  "dependencies": {
    "@clerk/nextjs": "^4.27.0",
    "@supabase/supabase-js": "^2.39.0",
    "@supabase/ssr": "^0.1.0",
    "framer-motion": "^10.16.0",
    "next": "^14.0.0",
    "react": "^18.2.0",
    "uuid": "^9.0.0",
    "@tiptap/react": "^2.1.0",
    "@tiptap/starter-kit": "^2.1.0"
  }
}
```

### Supabase Row Level Security (Example)
```sql
-- Users can read their own data
CREATE POLICY "Users can view own profile"
  ON users FOR SELECT
  USING (auth.uid()::text = clerk_id);

-- Partners can access their partnership
CREATE POLICY "Partners can view partnership"
  ON partnerships FOR SELECT
  USING (
    EXISTS (
      SELECT 1 FROM users 
      WHERE (id = user_id_1 OR id = user_id_2) 
      AND clerk_id = auth.uid()::text
    )
  );

-- Partners can access their sessions
CREATE POLICY "Partners can view sessions"
  ON sessions FOR SELECT
  USING (
    EXISTS (
      SELECT 1 FROM users 
      WHERE (id = user_id_1 OR id = user_id_2) 
      AND clerk_id = auth.uid()::text
    )
  );

-- Partners can update sessions (for moves)
CREATE POLICY "Partners can update sessions"
  ON sessions FOR UPDATE
  USING (
    EXISTS (
      SELECT 1 FROM users 
      WHERE (id = user_id_1 OR id = user_id_2) 
      AND clerk_id = auth.uid()::text
    )
  );
```

### Supabase Realtime Setup
```typescript
// Enable realtime for live gameplay
const supabase = createClient(supabaseUrl, supabaseKey, {
  realtime: {
    params: {
      eventsPerSecond: 10
    }
  }
});

// Subscribe to session changes
const channel = supabase
  .channel('session-changes')
  .on(
    'postgres_changes',
    { event: '*', schema: 'public', table: 'sessions' },
    (payload) => handleSessionUpdate(payload)
  )
  .subscribe();
```

---

## Glossary

- **Partnership**: An equal relationship between two users who play games/activities together
- **Session**: A single game/activity instance
- **Sync Game**: Real-time multiplayer requiring both players online simultaneously
- **Async Game**: Turn-based activity where partners can participate at different times
- **Game State**: The current status of all game data (board, scores, turn, etc.)
- **Move**: Any action a player takes that changes game state
- **Summit Keepers**: Co-written fictional universe about mountain guides, climbing culture, and the Alpine Concord
- **Story Builder**: Collaborative writing activity (can be general or Summit Keepers focused)
- **Relationship Game**: Activity focused on connection, learning about each other, building shared experiences
- **Category**: Game classification (competitive, cooperative, creative, relationship)

---

## Document History

- **v1.0** - October 4, 2025 - Initial draft
- **v1.1** - October 4, 2025 - Updated with user feedback
  - Switched from Firebase to Supabase
  - Added relationship-building focus
  - Added Summit Keepers game suite
  - Clarified equal partnership model
  - Added mobile-first priority
  - Expanded game ideas with mountain/adventure themes
  - Added 4 Summit Keepers-specific activities
  - Story Builder prioritized for MVP
- **v1.2** - October 4, 2025 - Added ADRs and consolidated roadmap (Current)
  - Created 7 Architecture Decision Records
  - Added high-level Story Builder overview
  - Added high-level Summit Keepers integration overview
  - Clarified that detailed specs will come during implementation

---

## Related Documents

- [Architecture Decision Records (ADRs)](./docs/adr/README.md) - Key architectural decisions
- [Summit Keepers Writing Guides](./docs/summit-keepers/) - Source material for Summit Keepers games
- Story Builder Specification (TBD - Phase 4)
- Summit Keepers Suite Specification (TBD - Phase 5)

---

**Questions or feedback?** Open an issue or reach out to the team.

