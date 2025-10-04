# Mountain Games: Task Breakdown

**Source**: [PRD.md](./PRD.md)  
**Architecture Decisions**: [ADRs](./docs/adr/)  
**Status**: Planning  
**Last Updated**: October 4, 2025

---

## Task Organization

Tasks are organized by implementation phases and reference relevant Architecture Decision Records (ADRs) for context and rationale.

**Legend**:
- 🏗️ Foundation/Setup
- 🎮 Game Development
- 🎨 UI/UX
- 🔐 Security
- 📱 Mobile Optimization
- 📚 Documentation
- 🧪 Testing

---

## Phase 1: Foundation (Week 1-2)

**Goal**: Set up core infrastructure for authentication, database, and partnerships  
**References**: ADR-001 (Supabase), ADR-002 (Clerk), ADR-003 (Partnership Model), ADR-007 (Free Tier)

### Task 1.1: Project Setup 🏗️
**Effort**: 4 hours  
**Priority**: Critical  
**Dependencies**: None

**Subtasks**:
- [ ] 1.1.1: Initialize Next.js 14+ project with TypeScript
  - Use `npx create-next-app@latest` with App Router
  - Configure TypeScript strict mode
  - Set up ESLint and Prettier
  - **Deliverable**: Running Next.js app

- [ ] 1.1.2: Install core dependencies
  - `@clerk/nextjs` for authentication
  - `@supabase/supabase-js` and `@supabase/ssr` for database
  - `tailwindcss` and `shadcn/ui` for styling
  - `framer-motion` for animations
  - **Deliverable**: package.json with all dependencies

- [ ] 1.1.3: Set up project structure
  ```
  /app              → Next.js App Router pages
  /components       → Shared React components
  /lib             → Utility functions, game registry
  /hooks           → Custom React hooks
  /types           → TypeScript type definitions
  /docs            → Documentation (PRD, ADRs, specs)
  ```
  - **Deliverable**: Folder structure created

- [ ] 1.1.4: Configure environment variables template
  - Create `.env.example` with required variables
  - Document all required environment variables
  - **Deliverable**: .env.example file

---

### Task 1.2: Supabase Setup 🏗️
**Effort**: 6 hours  
**Priority**: Critical  
**Dependencies**: 1.1  
**Reference**: ADR-001 (Use Supabase)

**Subtasks**:
- [ ] 1.2.1: Create Supabase project
  - Sign up for Supabase account
  - Create new project (free tier)
  - Save project URL and anon key
  - **Deliverable**: Supabase project created

- [ ] 1.2.2: Create database schema
  - Create `users` table (see PRD data model)
  - Create `partnerships` table
  - Create `games` table
  - Create `sessions` table
  - Create `session_history` table
  - Create `summit_keepers_content` table
  - Add all constraints and indexes
  - **Deliverable**: Database schema migration file

- [ ] 1.2.3: Set up Row Level Security (RLS) policies
  - Enable RLS on all tables
  - Create policy: Users can view own profile
  - Create policy: Partners can view partnership
  - Create policy: Partners can view/update sessions
  - Create policy: Partners can view session history
  - Create policy: Partners can view Summit Keepers content
  - **Deliverable**: RLS policies implemented
  - **Reference**: ADR-001 for security rationale

- [ ] 1.2.4: Configure real-time subscriptions
  - Enable realtime on `sessions` table
  - Enable realtime on `session_history` table
  - Test real-time updates
  - **Deliverable**: Real-time working for sessions

- [ ] 1.2.5: Create Supabase client utilities
  - Create `lib/supabase/client.ts` for client-side
  - Create `lib/supabase/server.ts` for server-side
  - Create TypeScript types from database schema
  - **Deliverable**: Supabase client utilities

---

### Task 1.3: Clerk Authentication Setup 🔐
**Effort**: 6 hours  
**Priority**: Critical  
**Dependencies**: 1.1  
**Reference**: ADR-002 (Use Clerk)

**Subtasks**:
- [ ] 1.3.1: Create Clerk application
  - Sign up for Clerk account (free tier)
  - Create new application
  - Configure sign-in/sign-up options (email, Google, GitHub)
  - Save publishable key and secret key
  - **Deliverable**: Clerk application created

- [ ] 1.3.2: Install and configure Clerk in Next.js
  - Install `@clerk/nextjs`
  - Add Clerk provider to root layout
  - Configure environment variables
  - **Deliverable**: Clerk integrated in app

- [ ] 1.3.3: Create authentication middleware
  - Create `middleware.ts` for route protection
  - Protect authenticated routes (/dashboard, /games, /sessions)
  - Keep public routes (/, /sign-in, /sign-up)
  - **Deliverable**: middleware.ts file
  - **Reference**: PRD Authentication Flow section

- [ ] 1.3.4: Create sign-in and sign-up pages
  - Create `/app/sign-in/[[...sign-in]]/page.tsx`
  - Create `/app/sign-up/[[...sign-up]]/page.tsx`
  - Use Clerk's pre-built components
  - Style with Tailwind to match theme
  - **Deliverable**: Working auth pages

- [ ] 1.3.5: Set up Clerk webhook for user sync
  - Create `/app/api/webhooks/clerk/route.ts`
  - Configure webhook endpoint in Clerk dashboard
  - Implement user sync to Supabase on user.created
  - Handle user updates and deletions
  - Test webhook with Clerk testing tools
  - **Deliverable**: User sync webhook working
  - **Reference**: PRD Authentication Flow code example

---

### Task 1.4: Partnership System 🏗️
**Effort**: 8 hours  
**Priority**: Critical  
**Dependencies**: 1.2, 1.3  
**Reference**: ADR-003 (Equal Partnership Model)

**Subtasks**:
- [ ] 1.4.1: Create partnership invitation system
  - Generate unique invite codes (e.g., "ALPINE-472")
  - Create `/app/partner/invite/page.tsx`
  - Create shareable invite link
  - Store invite code in partnerships table
  - **Deliverable**: Invite generation working

- [ ] 1.4.2: Create partnership acceptance flow
  - Create `/app/partner/accept/[code]/page.tsx`
  - Validate invite code
  - Create pending partnership
  - Handle acceptance/rejection
  - Update user partnership_status
  - **Deliverable**: Invite acceptance working

- [ ] 1.4.3: Create partnership utilities
  - Create `hooks/usePartnership.ts`
  - Load partnership data for current user
  - Load partner user data
  - Handle partnership status checks
  - **Deliverable**: usePartnership hook

- [ ] 1.4.4: Handle edge cases
  - User already has active partnership
  - Invalid invite code
  - Expired invites (optional for MVP)
  - Self-invitation prevention
  - **Deliverable**: Edge cases handled
  - **Reference**: ADR-003 for equal partnership rationale

---

### Task 1.5: Dashboard Shell 🎨📱
**Effort**: 6 hours  
**Priority**: High  
**Dependencies**: 1.3, 1.4  
**Reference**: ADR-004 (Mobile-First Design)

**Subtasks**:
- [ ] 1.5.1: Create dashboard layout
  - Create `/app/dashboard/page.tsx`
  - Mobile-first layout (single column on mobile)
  - Header with app name and partner status
  - Navigation (bottom on mobile, sidebar on desktop)
  - **Deliverable**: Basic dashboard layout
  - **Reference**: PRD Dashboard Layout wireframe

- [ ] 1.5.2: Create "No Partner" state
  - Show when user has no active partnership
  - Prominent "Invite Partner" button
  - Explanation text
  - **Deliverable**: No partner state UI

- [ ] 1.5.3: Create "Active Partnership" state
  - Show partner name and status (online/offline)
  - Active games section (placeholder)
  - Game gallery section (placeholder)
  - Recent activity section (placeholder)
  - **Deliverable**: Active partnership state UI

- [ ] 1.5.4: Mobile optimization
  - Test on actual mobile devices (iOS, Android)
  - Ensure touch targets are 44x44px minimum
  - Test one-handed usage
  - Optimize for 4G load times
  - **Deliverable**: Mobile-optimized dashboard
  - **Reference**: ADR-004 for mobile-first principles

---

### Task 1.6: Basic Navigation & Layout 🎨
**Effort**: 4 hours  
**Priority**: High  
**Dependencies**: 1.5

**Subtasks**:
- [ ] 1.6.1: Create root layout with navigation
  - Header component with logo
  - Navigation menu (mobile-first)
  - Footer component
  - **Deliverable**: Root layout component

- [ ] 1.6.2: Create navigation structure
  - `/` → Landing page
  - `/dashboard` → Main hub (authenticated)
  - `/games` → Game gallery (placeholder)
  - `/profile` → User settings (placeholder)
  - **Deliverable**: Navigation structure

- [ ] 1.6.3: Style with mountain theme
  - Dark theme (slate-950 background)
  - Mountain color palette (emerald accents)
  - Typography hierarchy
  - Consistent spacing
  - **Deliverable**: Themed UI components

---

### Task 1.7: Documentation & Testing 📚🧪
**Effort**: 3 hours  
**Priority**: Medium  
**Dependencies**: 1.1-1.6

**Subtasks**:
- [ ] 1.7.1: Document setup process
  - Create SETUP.md with step-by-step instructions
  - Document environment variables
  - Document Supabase setup
  - Document Clerk setup
  - **Deliverable**: SETUP.md

- [ ] 1.7.2: Test authentication flow
  - Test sign-up → webhook → user created in Supabase
  - Test sign-in
  - Test sign-out
  - Test protected routes
  - **Deliverable**: Auth flow tested

- [ ] 1.7.3: Test partnership flow
  - Test invite generation
  - Test invite acceptance
  - Test partnership creation
  - Test edge cases
  - **Deliverable**: Partnership flow tested

---

## Phase 2: Game Framework (Week 2-3)

**Goal**: Build reusable game framework for all games  
**References**: ADR-005 (Game Framework Architecture)

### Task 2.1: Define Game Interfaces 🏗️
**Effort**: 4 hours  
**Priority**: Critical  
**Dependencies**: Phase 1 complete  
**Reference**: ADR-005 (Game Framework)

**Subtasks**:
- [ ] 2.1.1: Create TypeScript game interfaces
  - Create `types/game.ts`
  - Define `Game` interface
  - Define `GameState` interface
  - Define `GameMove` interface
  - Define `GameResult` interface
  - Define `GameSettings` interface
  - **Deliverable**: Game type definitions
  - **Reference**: PRD Game Framework Architecture section

- [ ] 2.1.2: Create game category types
  - Define category enum: competitive, cooperative, creative, relationship
  - Add category to Game interface
  - **Deliverable**: Category types

- [ ] 2.1.3: Create play mode types
  - Define play mode enum: sync, async, both
  - Add play mode to Game interface
  - **Deliverable**: Play mode types

---

### Task 2.2: Build Game Registry 🎮
**Effort**: 3 hours  
**Priority**: Critical  
**Dependencies**: 2.1

**Subtasks**:
- [ ] 2.2.1: Create game registry structure
  - Create `lib/games/registry.ts`
  - Create GAME_REGISTRY object
  - Implement `getGame(gameId)` function
  - Implement `listGames()` function
  - Implement `listGamesByCategory()` function
  - **Deliverable**: Game registry system

- [ ] 2.2.2: Seed games table in Supabase
  - Create seed data for initial games
  - Insert game definitions into Supabase
  - Include Memory Mountains as first game
  - **Deliverable**: Games seeded in database

---

### Task 2.3: Session Management System 🏗️
**Effort**: 8 hours  
**Priority**: Critical  
**Dependencies**: 2.1, 2.2

**Subtasks**:
- [ ] 2.3.1: Create session management utilities
  - Create `lib/sessions/manager.ts`
  - Implement `createSession()` function
  - Implement `loadSession()` function
  - Implement `updateSession()` function
  - Implement `completeSession()` function
  - **Deliverable**: Session management utilities

- [ ] 2.3.2: Create useGameSession hook
  - Create `hooks/useGameSession.ts`
  - Subscribe to Supabase realtime for session
  - Handle session state updates
  - Implement `makeMove()` function
  - Handle optimistic updates
  - **Deliverable**: useGameSession hook
  - **Reference**: PRD Shared Game Hooks code example

- [ ] 2.3.3: Implement turn management
  - Track whose turn it is
  - Switch turns after moves
  - Validate moves are made by correct player
  - **Deliverable**: Turn management logic

- [ ] 2.3.4: Implement session history logging
  - Log each move to session_history table
  - Include timestamp, user, action, data
  - Enable replay capability (future)
  - **Deliverable**: Move logging

---

### Task 2.4: Shared Game UI Components 🎨📱
**Effort**: 10 hours  
**Priority**: High  
**Dependencies**: 2.1, 2.3  
**Reference**: ADR-004 (Mobile-First)

**Subtasks**:
- [ ] 2.4.1: Create GameWrapper component
  - Wrap all games with consistent layout
  - Header with game name and back button
  - Player indicators
  - Turn indicator
  - Game board area
  - Footer with quick actions
  - **Deliverable**: GameWrapper component

- [ ] 2.4.2: Create GameLobby component
  - Pre-game setup screen
  - Game settings configuration
  - "Start Game" button
  - Player ready indicators
  - **Deliverable**: GameLobby component

- [ ] 2.4.3: Create GameResults component
  - Post-game summary
  - Winner announcement
  - Statistics display
  - "Play Again" and "Back to Dashboard" buttons
  - **Deliverable**: GameResults component

- [ ] 2.4.4: Create TurnIndicator component
  - Show whose turn it is
  - Highlight current player
  - Animate turn changes
  - **Deliverable**: TurnIndicator component

- [ ] 2.4.5: Create LoadingState component
  - Skeleton loading for games
  - Spinner for actions
  - **Deliverable**: LoadingState component

- [ ] 2.4.6: Create ErrorBoundary component
  - Catch game errors gracefully
  - Show user-friendly error messages
  - "Retry" functionality
  - **Deliverable**: ErrorBoundary component

- [ ] 2.4.7: Mobile optimize all components
  - Test on mobile devices
  - Ensure touch-friendly (44x44px targets)
  - Test with slow networks
  - **Deliverable**: Mobile-optimized game UI
  - **Reference**: ADR-004 for mobile requirements

---

### Task 2.5: Game Gallery 🎨
**Effort**: 6 hours  
**Priority**: High  
**Dependencies**: 2.2, 2.4

**Subtasks**:
- [ ] 2.5.1: Create game gallery page
  - Create `/app/games/page.tsx`
  - List all active games from registry
  - Show game icon, name, description
  - Filter by category (tabs or dropdown)
  - Filter by play mode (sync/async)
  - **Deliverable**: Game gallery page

- [ ] 2.5.2: Create GameCard component
  - Card for each game in gallery
  - Show icon, name, category, play mode
  - "Play" button
  - Mobile-optimized layout
  - **Deliverable**: GameCard component

- [ ] 2.5.3: Create game detail page
  - Create `/app/games/[gameId]/page.tsx`
  - Show full game description
  - Show how to play
  - "Start New Game" button
  - Show active sessions for this game
  - **Deliverable**: Game detail page

---

### Task 2.6: Session Routes 🏗️
**Effort**: 4 hours  
**Priority**: High  
**Dependencies**: 2.3, 2.4

**Subtasks**:
- [ ] 2.6.1: Create session page
  - Create `/app/sessions/[sessionId]/page.tsx`
  - Load session from Supabase
  - Get game from registry
  - Render game's GameBoard component
  - Wrap with GameWrapper
  - **Deliverable**: Session page

- [ ] 2.6.2: Create "start new game" flow
  - Create `/app/games/[gameId]/play/page.tsx`
  - Create new session in Supabase
  - Initialize game state
  - Redirect to session page
  - **Deliverable**: Start game flow

---

### Task 2.7: Documentation 📚
**Effort**: 4 hours  
**Priority**: Medium  
**Dependencies**: 2.1-2.6

**Subtasks**:
- [ ] 2.7.1: Create game framework documentation
  - Create `docs/GAME_FRAMEWORK.md`
  - Document Game interface
  - Document how to add a new game
  - Provide examples
  - **Deliverable**: Framework documentation

- [ ] 2.7.2: Create tutorial for adding games
  - Step-by-step guide
  - Code examples
  - Best practices
  - **Deliverable**: Game development tutorial

---

## Phase 3: Refactor Memory Mountains (Week 3)

**Goal**: Migrate existing game to framework and Supabase  
**References**: ADR-001 (Supabase), ADR-005 (Game Framework)

### Task 3.1: Extract Memory Mountains Logic 🎮
**Effort**: 6 hours  
**Priority**: Critical  
**Dependencies**: Phase 2 complete

**Subtasks**:
- [ ] 3.1.1: Create Memory Mountains game module
  - Create `lib/games/memory-mountains/index.ts`
  - Implement Game interface
  - Extract deck creation logic
  - Extract card matching logic
  - Extract scoring logic
  - **Deliverable**: Memory Mountains as Game

- [ ] 3.1.2: Define Memory Mountains game state
  - Define state interface
  - Define move types (card flip, etc.)
  - Define result interface
  - **Deliverable**: Memory Mountains types

- [ ] 3.1.3: Implement lifecycle methods
  - `initialize()`: Create deck, set initial state
  - `validateMove()`: Check if card can be flipped
  - `applyMove()`: Flip card, check for match
  - `checkEndCondition()`: All cards matched?
  - **Deliverable**: Memory Mountains lifecycle

---

### Task 3.2: Create Memory Mountains UI Components 🎨📱
**Effort**: 8 hours  
**Priority**: Critical  
**Dependencies**: 3.1  
**Reference**: ADR-004 (Mobile-First)

**Subtasks**:
- [ ] 3.2.1: Create MemoryMountainsBoard component
  - Grid of cards
  - FlipCard component with animation
  - Handle card clicks
  - Show matched cards as disabled
  - Mobile-optimized grid
  - **Deliverable**: Memory Mountains board

- [ ] 3.2.2: Create MemoryMountainsLobby component
  - Settings: number of pairs (4-10)
  - Settings: best-of (3/5/7)
  - "Start Game" button
  - **Deliverable**: Memory Mountains lobby

- [ ] 3.2.3: Create MemoryMountainsResults component
  - Show winner
  - Show scores
  - Show series progress
  - "Next Round" or "Play Again" buttons
  - **Deliverable**: Memory Mountains results

- [ ] 3.2.4: Integrate Truth/Dare prompts
  - Show prompt composer on match
  - Select truth or dare
  - Submit to feed
  - Display feed in sidebar
  - **Deliverable**: Truth/Dare integration

---

### Task 3.3: Migrate to Supabase 🏗️
**Effort**: 4 hours  
**Priority**: Critical  
**Dependencies**: 3.1, 3.2

**Subtasks**:
- [ ] 3.3.1: Remove Firebase dependencies
  - Remove firebase npm package
  - Remove Firebase initialization code
  - Remove Firestore queries
  - **Deliverable**: Firebase removed

- [ ] 3.3.2: Replace with Supabase
  - Use session management from framework
  - Use Supabase realtime for updates
  - Test real-time synchronization
  - **Deliverable**: Supabase integrated

- [ ] 3.3.3: Register Memory Mountains in registry
  - Add to GAME_REGISTRY
  - Ensure it shows in game gallery
  - **Deliverable**: Memory Mountains registered

---

### Task 3.4: Testing & Polish 🧪🎨
**Effort**: 6 hours  
**Priority**: High  
**Dependencies**: 3.1-3.3

**Subtasks**:
- [ ] 3.4.1: Test gameplay
  - Test solo (open in two browsers)
  - Test card flipping
  - Test matching
  - Test scoring
  - Test series tracking
  - **Deliverable**: Gameplay tested

- [ ] 3.4.2: Test real-time sync
  - Test both players see updates immediately
  - Test with slow network
  - Test disconnection recovery
  - **Deliverable**: Real-time tested

- [ ] 3.4.3: Mobile testing
  - Test on actual iOS device
  - Test on actual Android device
  - Test card size and tap targets
  - Test one-handed play
  - **Deliverable**: Mobile tested
  - **Reference**: ADR-004 mobile requirements

- [ ] 3.4.4: Polish UI
  - Refine animations
  - Improve visual feedback
  - Add loading states
  - Handle edge cases
  - **Deliverable**: Polished UI

---

### Task 3.5: Documentation 📚
**Effort**: 2 hours  
**Priority**: Medium  
**Dependencies**: 3.1-3.4

**Subtasks**:
- [ ] 3.5.1: Document Memory Mountains
  - Update game description
  - Document game rules
  - Document special features (Truth/Dare)
  - **Deliverable**: Memory Mountains docs

- [ ] 3.5.2: Update framework docs with real example
  - Reference Memory Mountains as example
  - Show how it implements Game interface
  - **Deliverable**: Updated framework docs

---

## Phase 4: Story Builder (Week 4)

**Goal**: Build first async creative game  
**References**: ADR-006 (Prioritize Story Builder)

### Task 4.1: Story Builder Design 🎮
**Effort**: 4 hours  
**Priority**: Critical  
**Dependencies**: Phase 3 complete  
**Reference**: ADR-006

**Subtasks**:
- [ ] 4.1.1: Define Story Builder game state
  - Story ID, title
  - Array of story entries
  - Current turn (whose turn to write)
  - Status (active/completed)
  - Optional theme/prompt
  - **Deliverable**: Story Builder types

- [ ] 4.1.2: Define Story Builder moves
  - Add entry (1-3 sentences)
  - Complete story
  - **Deliverable**: Move types

- [ ] 4.1.3: Design story data model
  - Decide: store in game_state or separate table?
  - Consider: future export features
  - **Deliverable**: Data model decision

---

### Task 4.2: Story Builder Game Logic 🎮
**Effort**: 6 hours  
**Priority**: Critical  
**Dependencies**: 4.1

**Subtasks**:
- [ ] 4.2.1: Create Story Builder game module
  - Create `lib/games/story-builder/index.ts`
  - Implement Game interface
  - **Deliverable**: Story Builder module

- [ ] 4.2.2: Implement lifecycle methods
  - `initialize()`: Create empty story
  - `validateMove()`: Check turn, content length
  - `applyMove()`: Add entry, switch turn
  - `checkEndCondition()`: Story marked complete?
  - **Deliverable**: Story Builder lifecycle

- [ ] 4.2.3: Create prompt system
  - Default prompts (general creative)
  - Summit Keepers prompts (optional)
  - Random prompt selection
  - **Deliverable**: Prompt system
  - **Reference**: docs/summit-keepers/ for Summit Keepers prompts

---

### Task 4.3: Rich Text Editor 🎨📱
**Effort**: 8 hours  
**Priority**: Critical  
**Dependencies**: 4.2  
**Reference**: ADR-004 (Mobile-First), ADR-006

**Subtasks**:
- [ ] 4.3.1: Install TipTap dependencies
  - Install @tiptap/react
  - Install @tiptap/starter-kit
  - Install @tiptap/extension-placeholder
  - **Deliverable**: TipTap installed

- [ ] 4.3.2: Create TipTap editor component
  - Create `components/RichTextEditor.tsx`
  - Configure TipTap with basic formatting
  - Add placeholder text
  - Style toolbar
  - **Deliverable**: Rich text editor component

- [ ] 4.3.3: Mobile optimize editor
  - Test on actual mobile devices
  - Optimize toolbar for mobile
  - Ensure keyboard doesn't break layout
  - Test typing experience
  - **Deliverable**: Mobile-optimized editor
  - **Reference**: ADR-004, ADR-006 mobile writing challenges

- [ ] 4.3.4: Add character/sentence counter
  - Count sentences (roughly)
  - Show counter below editor
  - Visual indicator for 1-3 sentences
  - **Deliverable**: Counter feature

---

### Task 4.4: Story Builder UI Components 🎨📱
**Effort**: 10 hours  
**Priority**: Critical  
**Dependencies**: 4.3  
**Reference**: ADR-004 (Mobile-First)

**Subtasks**:
- [ ] 4.4.1: Create StoryBuilderBoard component
  - Show story title
  - Show all previous entries (read-only)
  - Show current entry being written
  - Rich text editor for new entry
  - "Submit" button
  - **Deliverable**: Story Builder board

- [ ] 4.4.2: Create StoryBuilderLobby component
  - Enter story title
  - Optional: choose theme (general or Summit Keepers)
  - Optional: select prompt
  - "Start Story" button
  - **Deliverable**: Story Builder lobby

- [ ] 4.4.3: Create StoryBuilderResults component
  - Show completed story
  - "Export" button (future)
  - "Start New Story" button
  - **Deliverable**: Story Builder results

- [ ] 4.4.4: Create story entry display
  - Show author name
  - Show timestamp
  - Show entry text with formatting
  - Alternate styling for different authors
  - **Deliverable**: Story entry component

- [ ] 4.4.5: Create story archive view
  - Create `/app/stories/page.tsx`
  - List all completed stories
  - Click to view full story
  - Filter by theme
  - **Deliverable**: Story archive

- [ ] 4.4.6: Mobile optimization
  - Test on iOS and Android
  - Optimize layout for small screens
  - Test typing experience
  - Ensure read-only stories are easy to read
  - **Deliverable**: Mobile-optimized Story Builder
  - **Reference**: ADR-006 mobile writing focus

---

### Task 4.5: Summit Keepers Integration 🎮
**Effort**: 4 hours  
**Priority**: Medium  
**Dependencies**: 4.4

**Subtasks**:
- [ ] 4.5.1: Create Summit Keepers prompt library
  - Extract prompts from docs/summit-keepers/
  - Character-based prompts (Rhys, Linnea)
  - Location-based prompts (Frostbridge, etc.)
  - Object-based prompts (bells, mirrors, rope)
  - **Deliverable**: Prompt library

- [ ] 4.5.2: Add Summit Keepers toggle
  - Toggle in lobby: "Summit Keepers theme"
  - If enabled, use Summit Keepers prompts
  - If enabled, mark story as Summit Keepers in metadata
  - **Deliverable**: Summit Keepers mode

- [ ] 4.5.3: Store Summit Keepers stories
  - Save to summit_keepers_content table
  - Include metadata (characters, locations mentioned)
  - **Deliverable**: Summit Keepers storage

---

### Task 4.6: Testing & Polish 🧪🎨
**Effort**: 6 hours  
**Priority**: High  
**Dependencies**: 4.1-4.5

**Subtasks**:
- [ ] 4.6.1: Test writing flow
  - Test creating story
  - Test writing entries
  - Test turn switching
  - Test completing story
  - **Deliverable**: Writing flow tested

- [ ] 4.6.2: Test edge cases
  - Empty entry submission
  - Very long entries
  - Network disconnection during write
  - Concurrent edits (shouldn't happen with turns)
  - **Deliverable**: Edge cases handled

- [ ] 4.6.3: Mobile testing
  - Test on actual devices
  - Test keyboard experience
  - Test reading long stories on mobile
  - Test one-handed writing (if possible)
  - **Deliverable**: Mobile tested
  - **Reference**: ADR-006 mobile writing challenges

- [ ] 4.6.4: Polish UI
  - Refine entry animations
  - Improve visual hierarchy
  - Add loading states
  - Improve error messages
  - **Deliverable**: Polished Story Builder

---

### Task 4.7: Documentation 📚
**Effort**: 3 hours  
**Priority**: Medium  
**Dependencies**: 4.1-4.6

**Subtasks**:
- [ ] 4.7.1: Create Story Builder specification
  - Create `docs/specs/story-builder.md`
  - Document game rules
  - Document features
  - Document Summit Keepers integration
  - **Deliverable**: Story Builder spec

- [ ] 4.7.2: Document TipTap integration
  - Document editor setup
  - Document mobile optimizations
  - **Deliverable**: Editor docs

---

## Phase 5: Summit Keepers Games (Week 5-6)

**Goal**: Build Summit Keepers-specific activities  
**References**: PRD Summit Keepers Integration, docs/summit-keepers/

### Task 5.1: Summit Keepers: Story Weaver 🎮
**Effort**: 8 hours  
**Priority**: High  
**Dependencies**: Phase 4 complete

**Subtasks**:
- [ ] 5.1.1: Extend Story Builder for Story Weaver
  - Create `lib/games/summit-keepers-story-weaver/index.ts`
  - Inherit from Story Builder
  - Add Summit Keepers-specific prompts
  - Add episodic structure option
  - **Deliverable**: Story Weaver game

- [ ] 5.1.2: Create enhanced prompt system
  - Episode-based prompts
  - Character arcs
  - Location details
  - Plot progression
  - **Deliverable**: Enhanced prompts
  - **Reference**: docs/summit-keepers/summit-keeper-episode-structure-v1.md

- [ ] 5.1.3: Add metadata tracking
  - Track characters mentioned
  - Track locations visited
  - Track objects used
  - **Deliverable**: Metadata system

- [ ] 5.1.4: Test and polish
  - Test with real Summit Keepers content
  - Verify prompts make sense
  - Mobile test
  - **Deliverable**: Tested Story Weaver

---

### Task 5.2: Summit Keepers: Choose Your Path 🎮
**Effort**: 12 hours  
**Priority**: High  
**Dependencies**: Phase 4 complete

**Subtasks**:
- [ ] 5.2.1: Design branching story structure
  - Define scene nodes
  - Define choice points
  - Define outcomes
  - Create data structure
  - **Deliverable**: Story structure design

- [ ] 5.2.2: Create story content
  - Write first adventure (3-5 scenes)
  - Create 2 choices per scene
  - Write multiple endings
  - Use Summit Keepers universe
  - **Deliverable**: Story content
  - **Reference**: docs/summit-keepers/ for world details

- [ ] 5.2.3: Build Choose Your Path game
  - Create `lib/games/summit-keepers-cyoa/index.ts`
  - Implement Game interface
  - Track path taken
  - Handle choice selection
  - Handle both sync and async modes
  - **Deliverable**: CYOA game logic

- [ ] 5.2.4: Create CYOA UI components
  - Scene display
  - Choice buttons
  - Progress indicator
  - Outcome display
  - Mobile-optimized layout
  - **Deliverable**: CYOA UI

- [ ] 5.2.5: Test and polish
  - Play through all paths
  - Test sync mode
  - Test async mode
  - Mobile test
  - **Deliverable**: Tested CYOA

---

### Task 5.3: Summit Keepers: Alpine Trivia 🎮
**Effort**: 8 hours  
**Priority**: Medium  
**Dependencies**: Phase 4 complete

**Subtasks**:
- [ ] 5.3.1: Create trivia question bank
  - Extract trivia from Summit Keepers docs
  - Create 30-50 initial questions
  - Multiple choice format
  - Difficulty levels
  - **Deliverable**: Question bank
  - **Reference**: docs/summit-keepers/ for content

- [ ] 5.3.2: Build Alpine Trivia game
  - Create `lib/games/summit-keepers-trivia/index.ts`
  - Implement Game interface
  - Track scores
  - Support both sync and async
  - **Deliverable**: Trivia game logic

- [ ] 5.3.3: Create Trivia UI components
  - Question display
  - Answer buttons
  - Score display
  - Timer (for sync mode)
  - Mobile-optimized
  - **Deliverable**: Trivia UI

- [ ] 5.3.4: Test and polish
  - Test questions
  - Test sync quiz mode
  - Test async turn-based mode
  - Mobile test
  - **Deliverable**: Tested Trivia

---

### Task 5.4: Summit Keepers: World Explorer 🎮
**Effort**: 10 hours  
**Priority**: Medium  
**Dependencies**: Phase 4 complete

**Subtasks**:
- [ ] 5.4.1: Design wiki/map structure
  - Locations collection
  - Characters collection
  - Objects collection
  - Connections/relationships
  - **Deliverable**: World Explorer data model

- [ ] 5.4.2: Seed initial content
  - Add key locations from docs
  - Add main characters
  - Add important objects
  - **Deliverable**: Seeded content
  - **Reference**: docs/summit-keepers/ for world details

- [ ] 5.4.3: Build World Explorer game
  - Create `lib/games/summit-keepers-explorer/index.ts`
  - Add new entries
  - Edit entries (collaborative)
  - View entries
  - Search entries
  - **Deliverable**: World Explorer logic

- [ ] 5.4.4: Create World Explorer UI
  - Wiki-style entry display
  - Entry editor
  - Search interface
  - Category filters
  - Simple visual map (optional)
  - Mobile-optimized
  - **Deliverable**: World Explorer UI

- [ ] 5.4.5: Test and polish
  - Test adding entries
  - Test editing
  - Test search
  - Mobile test
  - **Deliverable**: Tested World Explorer

---

### Task 5.5: Documentation 📚
**Effort**: 4 hours  
**Priority**: Medium  
**Dependencies**: 5.1-5.4

**Subtasks**:
- [ ] 5.5.1: Create Summit Keepers suite spec
  - Create `docs/specs/summit-keepers-suite.md`
  - Document all 4 activities
  - Document content guidelines
  - **Deliverable**: Suite specification

- [ ] 5.5.2: Update PRD
  - Mark Phase 5 complete
  - Update status of Summit Keepers games
  - **Deliverable**: Updated PRD

---

## Phase 6: Relationship Games (Week 7)

**Goal**: Build relationship-building activities  
**References**: PRD Relationship Games

### Task 6.1: Peak-to-Peak Questions 🎮
**Effort**: 6 hours  
**Priority**: High  
**Dependencies**: Phase 4 complete

**Subtasks**:
- [ ] 6.1.1: Create question bank
  - Deep conversation prompts
  - Categories: Dreams, Memories, Gratitude, Future Plans
  - Mountain/adventure themed when possible
  - 50-100 initial questions
  - **Deliverable**: Question bank

- [ ] 6.1.2: Build Peak-to-Peak game
  - Create `lib/games/peak-to-peak-questions/index.ts`
  - Turn-based question/answer flow
  - Save answers
  - **Deliverable**: Game logic

- [ ] 6.1.3: Create UI components
  - Question display
  - Answer input (rich text)
  - Question history view
  - **Deliverable**: UI components

- [ ] 6.1.4: Test and polish
  - Test question flow
  - Test answer saving
  - Mobile test
  - **Deliverable**: Tested game

---

### Task 6.2: Photo Challenge: Mountain Moments 🎮📱
**Effort**: 8 hours  
**Priority**: High  
**Dependencies**: Phase 4 complete  
**Reference**: ADR-007 (Free Tier - image optimization)

**Subtasks**:
- [ ] 6.2.1: Design photo upload system
  - Client-side image compression
  - Supabase Storage integration
  - Optimize for free tier bandwidth
  - **Deliverable**: Upload system design
  - **Reference**: ADR-007 for image optimization strategies

- [ ] 6.2.2: Create prompt library
  - Daily/weekly photo prompts
  - Mountain/adventure themed
  - Seasonal variations
  - **Deliverable**: Prompt library

- [ ] 6.2.3: Build Photo Challenge game
  - Create `lib/games/photo-challenge/index.ts`
  - Photo upload/storage
  - Turn-based prompt response
  - Gallery view
  - **Deliverable**: Game logic

- [ ] 6.2.4: Create UI components
  - Prompt display
  - Photo upload interface (mobile-optimized)
  - Photo viewer
  - Reaction system
  - Gallery grid
  - **Deliverable**: UI components

- [ ] 6.2.5: Optimize images
  - Implement compression (browser-image-compression)
  - Convert to WebP
  - Max 0.5MB per image
  - **Deliverable**: Image optimization
  - **Reference**: ADR-007 free tier optimization

- [ ] 6.2.6: Test and polish
  - Test upload on mobile
  - Test various image sizes
  - Test bandwidth usage
  - Mobile test
  - **Deliverable**: Tested Photo Challenge

---

### Task 6.3: Trail Memory Journal 🎮
**Effort**: 6 hours  
**Priority**: Medium  
**Dependencies**: Phase 4 complete

**Subtasks**:
- [ ] 6.3.1: Create prompt library
  - Adventure memory prompts
  - Categories: Best, Scariest, Funniest, Most Beautiful
  - **Deliverable**: Prompt library

- [ ] 6.3.2: Build Trail Memory game
  - Create `lib/games/trail-memory-journal/index.ts`
  - Turn-based memory sharing
  - Rich text entries
  - **Deliverable**: Game logic

- [ ] 6.3.3: Create UI components
  - Prompt display
  - Memory entry form
  - Memory book view
  - **Deliverable**: UI components

- [ ] 6.3.4: Test and polish
  - Test memory flow
  - Mobile test
  - **Deliverable**: Tested game

---

### Task 6.4: Bucket List Builder 🎮
**Effort**: 6 hours  
**Priority**: Medium  
**Dependencies**: Phase 4 complete

**Subtasks**:
- [ ] 6.4.1: Design bucket list structure
  - Adventure items
  - Priority levels
  - Details (location, when, what)
  - Status (planned, completed)
  - **Deliverable**: Data model

- [ ] 6.4.2: Build Bucket List game
  - Create `lib/games/bucket-list-builder/index.ts`
  - Add items
  - Edit items collaboratively
  - Mark complete
  - Vote on priorities
  - **Deliverable**: Game logic

- [ ] 6.4.3: Create UI components
  - Bucket list view
  - Add item form
  - Item details
  - Priority voting
  - Completed items
  - **Deliverable**: UI components

- [ ] 6.4.4: Test and polish
  - Test adding items
  - Test editing
  - Test voting
  - Mobile test
  - **Deliverable**: Tested Bucket List

---

### Task 6.5: Documentation 📚
**Effort**: 2 hours  
**Priority**: Low  
**Dependencies**: 6.1-6.4

**Subtasks**:
- [ ] 6.5.1: Document relationship games
  - Update PRD with completion status
  - Document each game
  - **Deliverable**: Updated docs

---

## Phase 7: Polish & Launch (Week 8)

**Goal**: Prepare for production launch  
**References**: ADR-007 (Free Tier), PRD Non-Functional Requirements

### Task 7.1: Notifications System 📱
**Effort**: 8 hours  
**Priority**: High  
**Dependencies**: All games complete

**Subtasks**:
- [ ] 7.1.1: Design notification system
  - Email notifications for async turns
  - In-app notifications
  - Notification preferences
  - **Deliverable**: Notification design

- [ ] 7.1.2: Implement email notifications
  - Use Supabase Edge Functions or Resend
  - Trigger on turn change
  - Gentle, not pushy (per US-13)
  - **Deliverable**: Email notifications

- [ ] 7.1.3: Implement in-app notifications
  - Badge count for "Your turn" games
  - Dashboard notifications
  - **Deliverable**: In-app notifications

- [ ] 7.1.4: Add notification preferences
  - User can enable/disable email
  - User can set frequency
  - **Deliverable**: Preferences UI

---

### Task 7.2: Game History & Stats 📊
**Effort**: 6 hours  
**Priority**: High  
**Dependencies**: All games complete

**Subtasks**:
- [ ] 7.2.1: Create history page
  - Create `/app/history/page.tsx`
  - List all completed sessions
  - Filter by game
  - Sort by date
  - **Deliverable**: History page

- [ ] 7.2.2: Create partnership stats
  - Total games played
  - Total stories written
  - Favorite game
  - Win/loss record (for competitive)
  - **Deliverable**: Stats display

- [ ] 7.2.3: Add to dashboard
  - Show quick stats on dashboard
  - Link to full history
  - **Deliverable**: Dashboard stats

---

### Task 7.3: Performance Optimization 🚀
**Effort**: 8 hours  
**Priority**: Critical  
**Dependencies**: All games complete  
**Reference**: ADR-004 (Mobile-First), ADR-007 (Free Tier)

**Subtasks**:
- [ ] 7.3.1: Optimize images
  - Compress all static images
  - Use WebP format
  - Add lazy loading
  - **Deliverable**: Optimized images
  - **Reference**: ADR-007 bandwidth optimization

- [ ] 7.3.2: Optimize JavaScript bundle
  - Code splitting by route
  - Dynamic imports for games
  - Tree shaking
  - **Deliverable**: Smaller bundles

- [ ] 7.3.3: Add database indexes
  - Index frequently queried fields
  - Optimize slow queries
  - **Deliverable**: Database indexes

- [ ] 7.3.4: Test performance
  - Lighthouse audit (mobile)
  - Test on 4G network
  - Test initial load time <2s
  - **Deliverable**: Performance report
  - **Reference**: ADR-004 performance targets

---

### Task 7.4: Usage Monitoring 📊
**Effort**: 4 hours  
**Priority**: High  
**Dependencies**: Deployment  
**Reference**: ADR-007 (Free Tier)

**Subtasks**:
- [ ] 7.4.1: Create admin dashboard
  - Create `/app/admin/page.tsx` (protected)
  - Show Supabase DB size
  - Show bandwidth usage
  - Show active users
  - **Deliverable**: Admin dashboard

- [ ] 7.4.2: Set up usage alerts
  - Alert at 75% of DB limit
  - Alert at 75% of bandwidth limit
  - Email or dashboard notification
  - **Deliverable**: Usage alerts
  - **Reference**: ADR-007 monitoring requirements

---

### Task 7.5: Final Testing 🧪
**Effort**: 10 hours  
**Priority**: Critical  
**Dependencies**: 7.1-7.4

**Subtasks**:
- [ ] 7.5.1: End-to-end testing
  - Test complete user journey
  - Sign up → partner → play games → complete
  - Test on staging environment
  - **Deliverable**: E2E tests passed

- [ ] 7.5.2: Cross-browser testing
  - Test on Chrome, Safari, Firefox
  - Test on iOS Safari
  - Test on Android Chrome
  - **Deliverable**: Browser compatibility confirmed

- [ ] 7.5.3: Mobile device testing
  - Test on actual iPhone
  - Test on actual Android phone
  - Test various screen sizes
  - Test offline behavior
  - **Deliverable**: Mobile tested
  - **Reference**: ADR-004 mobile requirements

- [ ] 7.5.4: Load testing
  - Test with multiple concurrent sessions
  - Test real-time synchronization under load
  - Ensure stays within free tier
  - **Deliverable**: Load test results

- [ ] 7.5.5: Security review
  - Review RLS policies
  - Test unauthorized access attempts
  - Review Clerk configuration
  - Check environment variables
  - **Deliverable**: Security checklist complete

---

### Task 7.6: Production Deployment 🚀
**Effort**: 6 hours  
**Priority**: Critical  
**Dependencies**: 7.5

**Subtasks**:
- [ ] 7.6.1: Configure production environment
  - Set up production Supabase project
  - Set up production Clerk app
  - Configure Vercel project
  - **Deliverable**: Production environment

- [ ] 7.6.2: Set production environment variables
  - All Supabase keys
  - All Clerk keys
  - Webhook secrets
  - **Deliverable**: Environment configured

- [ ] 7.6.3: Run production migrations
  - Run database migrations
  - Seed initial game definitions
  - **Deliverable**: Production database ready

- [ ] 7.6.4: Deploy to Vercel
  - Connect GitHub repo to Vercel
  - Configure deployment settings
  - Deploy to production
  - **Deliverable**: Production deployment

- [ ] 7.6.5: Verify production
  - Test production URL
  - Test authentication
  - Test game functionality
  - Monitor errors
  - **Deliverable**: Production verified

---

### Task 7.7: Documentation & Launch 📚🎉
**Effort**: 4 hours  
**Priority**: High  
**Dependencies**: 7.6

**Subtasks**:
- [ ] 7.7.1: Update README
  - Project description
  - Features list
  - Setup instructions
  - Deployment guide
  - **Deliverable**: Complete README

- [ ] 7.7.2: Create user guide
  - How to sign up
  - How to invite partner
  - How to play games
  - Tips for Story Builder
  - **Deliverable**: User guide

- [ ] 7.7.3: Final PRD update
  - Mark all phases complete
  - Update status to "Launched"
  - Add launch date
  - **Deliverable**: Final PRD

- [ ] 7.7.4: Soft launch
  - Invite primary users
  - Invite 1-2 test partnerships
  - Gather feedback
  - **Deliverable**: Soft launch complete

---

## Summary

**Total Estimated Effort**: ~260 hours (approximately 8 weeks at 32 hours/week)

**Phase Breakdown**:
- Phase 1: Foundation - 36 hours
- Phase 2: Game Framework - 39 hours
- Phase 3: Memory Mountains - 26 hours
- Phase 4: Story Builder - 45 hours
- Phase 5: Summit Keepers - 42 hours
- Phase 6: Relationship Games - 26 hours
- Phase 7: Polish & Launch - 46 hours

**Critical Path**:
1. Phase 1 (Foundation) is blocking for everything
2. Phase 2 (Framework) is blocking for all games
3. Phases 3-6 (Games) can partially overlap once framework is stable
4. Phase 7 (Polish & Launch) requires all games complete

**Key Dependencies**:
- Supabase setup blocks database-dependent work
- Clerk setup blocks authentication-dependent work
- Game framework blocks all game development
- Each game is mostly independent once framework is done

**References**:
- All tasks reference relevant ADRs for architectural context
- Mobile-first principle applied throughout (ADR-004)
- Free tier constraints considered in all decisions (ADR-007)
- Partnership model guides all user-facing features (ADR-003)

---

## Next Steps

1. Review and refine task breakdown
2. Prioritize Phase 1 tasks
3. Begin Phase 1 implementation
4. Regularly update task status
5. Adjust timeline based on actual progress

**Ready to begin Phase 1!**

