#!/bin/bash

# Mountain Games - GitHub Issues Creation Script
# 
# This script creates GitHub issues for all tasks in TASKS.md
# Prerequisites:
#   1. Install GitHub CLI: https://cli.github.com/
#   2. Authenticate: gh auth login
#   3. Run from project root: bash scripts/create-github-issues.sh
#
# Usage:
#   bash scripts/create-github-issues.sh [--dry-run]
#
# Options:
#   --dry-run: Print issues without creating them

set -e

# Use full path to gh to avoid conflicts with other commands
GH_CMD="/opt/homebrew/bin/gh"

# Check if gh is installed
if [ ! -f "$GH_CMD" ]; then
  echo "❌ GitHub CLI not found at $GH_CMD"
  echo "Install with: brew install gh"
  exit 1
fi

DRY_RUN=false
if [ "$1" = "--dry-run" ]; then
  DRY_RUN=true
  echo "🔍 DRY RUN MODE - No issues will be created"
  echo ""
fi

# Color codes for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to create milestone if it doesn't exist
create_milestone() {
  local title="$1"
  local description="$2"
  local due_date="$3"
  
  if [ "$DRY_RUN" = true ]; then
    echo -e "${BLUE}Would create milestone:${NC} $title"
    return
  fi
  
  # Check if milestone exists
  if $GH_CMD api repos/:owner/:repo/milestones --jq ".[] | select(.title==\"$title\") | .number" > /dev/null 2>&1; then
    echo -e "${GREEN}Milestone exists:${NC} $title"
  else
    echo -e "${BLUE}Creating milestone:${NC} $title"
    $GH_CMD api repos/:owner/:repo/milestones -f title="$title" -f description="$description" -f due_on="$due_date"
  fi
}

# Function to get milestone number
get_milestone_number() {
  local title="$1"
  if [ "$DRY_RUN" = true ]; then
    echo "1"
    return
  fi
  $GH_CMD api repos/:owner/:repo/milestones --jq ".[] | select(.title==\"$title\") | .number"
}

# Function to create label if it doesn't exist
create_label() {
  local name="$1"
  local color="$2"
  local description="$3"
  
  if [ "$DRY_RUN" = true ]; then
    echo -e "${BLUE}Would create label:${NC} $name"
    return
  fi
  
  # Check if label exists
  if $GH_CMD label list --json name --jq ".[] | select(.name==\"$name\") | .name" | grep -q "$name"; then
    echo -e "${GREEN}Label exists:${NC} $name"
  else
    echo -e "${BLUE}Creating label:${NC} $name"
    $GH_CMD label create "$name" --color "$color" --description "$description"
  fi
}

# Function to create issue
create_issue() {
  local title="$1"
  local body="$2"
  local labels="$3"
  local milestone="$4"
  
  if [ "$DRY_RUN" = true ]; then
    echo -e "${YELLOW}Would create issue:${NC} $title"
    echo -e "  Labels: $labels"
    echo -e "  Milestone: $milestone"
    echo ""
    return
  fi
  
  local milestone_arg=""
  if [ -n "$milestone" ]; then
    local milestone_num=$(get_milestone_number "$milestone")
    if [ -n "$milestone_num" ]; then
      milestone_arg="--milestone $milestone_num"
    fi
  fi
  
  echo -e "${GREEN}Creating issue:${NC} $title"
  $GH_CMD issue create --title "$title" --body "$body" --label "$labels" $milestone_arg
}

echo "🏔️  Mountain Games - GitHub Issues Setup"
echo "========================================"
echo ""

# Create labels
echo "📋 Creating labels..."
create_label "phase-1-foundation" "0052CC" "Phase 1: Foundation tasks"
create_label "phase-2-framework" "1D76DB" "Phase 2: Game Framework tasks"
create_label "phase-3-memory-mountains" "2E8B57" "Phase 3: Memory Mountains refactor"
create_label "phase-4-story-builder" "FF6B6B" "Phase 4: Story Builder"
create_label "phase-5-summit-keepers" "4ECDC4" "Phase 5: Summit Keepers games"
create_label "phase-6-relationship" "FF69B4" "Phase 6: Relationship games"
create_label "phase-7-launch" "FFD700" "Phase 7: Polish & Launch"

create_label "priority-critical" "D73A4A" "Critical priority - blocking other work"
create_label "priority-high" "FF6B6B" "High priority"
create_label "priority-medium" "FFA500" "Medium priority"
create_label "priority-low" "FBCA04" "Low priority"

create_label "type-foundation" "0E8A16" "Foundation/setup work"
create_label "type-game" "5319E7" "Game development"
create_label "type-ui" "FBCA04" "UI/UX work"
create_label "type-security" "D73A4A" "Security-related"
create_label "type-mobile" "1D76DB" "Mobile optimization"
create_label "type-docs" "0075CA" "Documentation"
create_label "type-testing" "BFD4F2" "Testing work"

echo ""

# Create milestones
echo "🎯 Creating milestones..."
create_milestone "Phase 1: Foundation" "Set up core infrastructure (Supabase, Clerk, Partnerships)" "2025-10-18T00:00:00Z"
create_milestone "Phase 2: Game Framework" "Build reusable game framework" "2025-10-25T00:00:00Z"
create_milestone "Phase 3: Memory Mountains" "Refactor existing game to framework" "2025-11-01T00:00:00Z"
create_milestone "Phase 4: Story Builder" "Build Story Builder (priority game)" "2025-11-08T00:00:00Z"
create_milestone "Phase 5: Summit Keepers" "Build Summit Keepers game suite" "2025-11-22T00:00:00Z"
create_milestone "Phase 6: Relationship Games" "Build relationship-focused games" "2025-11-29T00:00:00Z"
create_milestone "Phase 7: Polish & Launch" "Final polish and production launch" "2025-12-06T00:00:00Z"

echo ""
echo "✅ Labels and milestones ready!"
echo ""
echo "📝 Creating issues..."
echo ""

# ============================================================================
# PHASE 1: FOUNDATION
# ============================================================================

create_issue "1.1: Project Setup" \
"## Goal
Initialize Next.js project with all core dependencies and folder structure.

## Subtasks
- [ ] Initialize Next.js 14+ with TypeScript and App Router
- [ ] Install dependencies (@clerk/nextjs, @supabase/supabase-js, @supabase/ssr, tailwindcss, shadcn/ui, framer-motion)
- [ ] Set up project structure (app/, components/, lib/, hooks/, types/, docs/)
- [ ] Create .env.example with required variables

## Deliverables
- Running Next.js app with TypeScript
- All dependencies installed
- Project structure created
- Environment variables documented

## Effort
4 hours

## References
- [PRD.md](../PRD.md) - Tech Stack
- [ADR-001](../docs/adr/001-use-supabase.md) - Supabase
- [ADR-002](../docs/adr/002-use-clerk-auth.md) - Clerk" \
"phase-1-foundation,priority-critical,type-foundation" \
"Phase 1: Foundation"

create_issue "1.2: Supabase Setup" \
"## Goal
Set up Supabase project, create database schema, and configure Row Level Security.

## Subtasks
- [ ] Create Supabase project (free tier)
- [ ] Create all database tables (users, partnerships, games, sessions, session_history, summit_keepers_content)
- [ ] Add constraints, indexes, and foreign keys
- [ ] Set up Row Level Security policies
- [ ] Configure real-time subscriptions for sessions
- [ ] Create Supabase client utilities (client.ts, server.ts)

## Deliverables
- Supabase project created
- Database schema migration file
- RLS policies implemented
- Real-time working
- Supabase client utilities

## Effort
6 hours

## References
- [PRD.md](../PRD.md) - Data Model
- [ADR-001](../docs/adr/001-use-supabase.md) - Use Supabase
- [ADR-007](../docs/adr/007-stay-on-free-tier.md) - Free Tier

## Dependencies
Requires: #1 (1.1: Project Setup)" \
"phase-1-foundation,priority-critical,type-foundation,type-security" \
"Phase 1: Foundation"

create_issue "1.3: Clerk Authentication Setup" \
"## Goal
Integrate Clerk for user authentication with sign-in/sign-up pages and webhook for user sync.

## Subtasks
- [ ] Create Clerk application (free tier)
- [ ] Configure sign-in options (email, Google, GitHub)
- [ ] Install and configure @clerk/nextjs
- [ ] Create authentication middleware
- [ ] Create sign-in and sign-up pages
- [ ] Set up Clerk → Supabase webhook for user sync
- [ ] Test webhook with Clerk testing tools

## Deliverables
- Clerk application created
- Middleware protecting authenticated routes
- Sign-in/sign-up pages working
- User sync webhook operational

## Effort
6 hours

## References
- [PRD.md](../PRD.md) - Authentication Flow
- [ADR-002](../docs/adr/002-use-clerk-auth.md) - Use Clerk
- [ADR-007](../docs/adr/007-stay-on-free-tier.md) - Free Tier

## Dependencies
Requires: #1 (1.1: Project Setup)" \
"phase-1-foundation,priority-critical,type-foundation,type-security" \
"Phase 1: Foundation"

create_issue "1.4: Partnership System" \
"## Goal
Build equal partnership system with invitation generation and acceptance flow.

## Subtasks
- [ ] Generate unique invite codes (e.g., 'ALPINE-472')
- [ ] Create /partner/invite page for generating invites
- [ ] Create /partner/accept/[code] page for accepting invites
- [ ] Create usePartnership hook
- [ ] Handle edge cases (already has partner, invalid code, self-invitation)

## Deliverables
- Invite generation working
- Invite acceptance working
- usePartnership hook
- Edge cases handled

## Effort
8 hours

## References
- [PRD.md](../PRD.md) - Partnership Flow
- [ADR-003](../docs/adr/003-equal-partnership-model.md) - Equal Partnership

## Dependencies
Requires: #2 (1.2: Supabase Setup), #3 (1.3: Clerk Setup)" \
"phase-1-foundation,priority-critical,type-foundation" \
"Phase 1: Foundation"

create_issue "1.5: Dashboard Shell" \
"## Goal
Create mobile-first dashboard with partner status and game sections.

## Subtasks
- [ ] Create /dashboard page with mobile-first layout
- [ ] Create 'No Partner' state with invite button
- [ ] Create 'Active Partnership' state
- [ ] Add sections for active games, game gallery, recent activity (placeholders)
- [ ] Mobile optimize (test on actual devices)
- [ ] Ensure touch targets are 44x44px minimum

## Deliverables
- Basic dashboard layout
- No partner state UI
- Active partnership state UI
- Mobile-optimized dashboard

## Effort
6 hours

## References
- [PRD.md](../PRD.md) - Dashboard Layout
- [ADR-004](../docs/adr/004-mobile-first-design.md) - Mobile-First Design

## Dependencies
Requires: #3 (1.3: Clerk Setup), #4 (1.4: Partnership System)" \
"phase-1-foundation,priority-high,type-ui,type-mobile" \
"Phase 1: Foundation"

create_issue "1.6: Basic Navigation & Layout" \
"## Goal
Create root layout, navigation structure, and mountain theme styling.

## Subtasks
- [ ] Create root layout with header and navigation
- [ ] Set up navigation structure (/, /dashboard, /games, /profile)
- [ ] Apply mountain theme (dark slate, emerald accents)
- [ ] Create footer component
- [ ] Ensure mobile-first responsive design

## Deliverables
- Root layout component
- Navigation structure
- Themed UI components

## Effort
4 hours

## References
- [ADR-004](../docs/adr/004-mobile-first-design.md) - Mobile-First Design

## Dependencies
Requires: #5 (1.5: Dashboard Shell)" \
"phase-1-foundation,priority-high,type-ui,type-mobile" \
"Phase 1: Foundation"

create_issue "1.7: Documentation & Testing for Phase 1" \
"## Goal
Document setup process and test authentication and partnership flows.

## Subtasks
- [ ] Create SETUP.md with step-by-step instructions
- [ ] Document environment variables
- [ ] Test authentication flow (sign-up, webhook, sign-in, sign-out)
- [ ] Test partnership flow (invite, accept, edge cases)
- [ ] Test protected routes

## Deliverables
- SETUP.md complete
- Auth flow tested
- Partnership flow tested

## Effort
3 hours

## References
- [TASKS.md](../TASKS.md)

## Dependencies
Requires: #1-6 (All Phase 1 tasks)" \
"phase-1-foundation,priority-medium,type-docs,type-testing" \
"Phase 1: Foundation"

# ============================================================================
# PHASE 2: GAME FRAMEWORK
# ============================================================================

create_issue "2.1: Define Game Interfaces" \
"## Goal
Create TypeScript interfaces for the game framework.

## Subtasks
- [ ] Create types/game.ts with Game, GameState, GameMove, GameResult interfaces
- [ ] Define game category enum (competitive, cooperative, creative, relationship)
- [ ] Define play mode enum (sync, async, both)

## Deliverables
- Game type definitions
- Category types
- Play mode types

## Effort
4 hours

## References
- [PRD.md](../PRD.md) - Game Framework Architecture
- [ADR-005](../docs/adr/005-game-framework-architecture.md) - Game Framework

## Dependencies
Requires: Phase 1 complete" \
"phase-2-framework,priority-critical,type-foundation" \
"Phase 2: Game Framework"

create_issue "2.2: Build Game Registry" \
"## Goal
Create game registry system for managing all games.

## Subtasks
- [ ] Create lib/games/registry.ts
- [ ] Implement getGame(gameId) function
- [ ] Implement listGames() function
- [ ] Implement listGamesByCategory() function
- [ ] Seed games table in Supabase

## Deliverables
- Game registry system
- Games seeded in database

## Effort
3 hours

## References
- [PRD.md](../PRD.md) - Game Registry
- [ADR-005](../docs/adr/005-game-framework-architecture.md) - Game Framework

## Dependencies
Requires: #8 (2.1: Define Game Interfaces)" \
"phase-2-framework,priority-critical,type-foundation,type-game" \
"Phase 2: Game Framework"

create_issue "2.3: Session Management System" \
"## Goal
Build session management with real-time sync and turn management.

## Subtasks
- [ ] Create lib/sessions/manager.ts with CRUD functions
- [ ] Create hooks/useGameSession.ts with Supabase realtime
- [ ] Implement turn management logic
- [ ] Implement session history logging to session_history table

## Deliverables
- Session management utilities
- useGameSession hook
- Turn management logic
- Move logging

## Effort
8 hours

## References
- [PRD.md](../PRD.md) - Shared Game Hooks
- [ADR-001](../docs/adr/001-use-supabase.md) - Supabase Real-time

## Dependencies
Requires: #8 (2.1), #9 (2.2)" \
"phase-2-framework,priority-critical,type-foundation,type-game" \
"Phase 2: Game Framework"

create_issue "2.4: Shared Game UI Components" \
"## Goal
Create reusable UI components for all games (mobile-first).

## Subtasks
- [ ] Create GameWrapper component
- [ ] Create GameLobby component
- [ ] Create GameResults component
- [ ] Create TurnIndicator component
- [ ] Create LoadingState component
- [ ] Create ErrorBoundary component
- [ ] Mobile optimize all components (test on devices)

## Deliverables
- All game UI components
- Mobile-optimized components

## Effort
10 hours

## References
- [PRD.md](../PRD.md) - Game Session Layout
- [ADR-004](../docs/adr/004-mobile-first-design.md) - Mobile-First Design

## Dependencies
Requires: #8 (2.1), #10 (2.3)" \
"phase-2-framework,priority-high,type-ui,type-mobile" \
"Phase 2: Game Framework"

create_issue "2.5: Game Gallery" \
"## Goal
Create game gallery page with filters and game cards.

## Subtasks
- [ ] Create /games page
- [ ] Create GameCard component
- [ ] Add category filter (tabs/dropdown)
- [ ] Add play mode filter (sync/async)
- [ ] Create /games/[gameId] detail page
- [ ] Mobile optimize

## Deliverables
- Game gallery page
- GameCard component
- Game detail page

## Effort
6 hours

## References
- [PRD.md](../PRD.md) - Dashboard Layout

## Dependencies
Requires: #9 (2.2), #11 (2.4)" \
"phase-2-framework,priority-high,type-ui,type-mobile" \
"Phase 2: Game Framework"

create_issue "2.6: Session Routes" \
"## Goal
Create session page and start game flow.

## Subtasks
- [ ] Create /sessions/[sessionId] page
- [ ] Load session and render game's GameBoard component
- [ ] Create /games/[gameId]/play page for starting new games
- [ ] Implement game initialization flow

## Deliverables
- Session page
- Start game flow

## Effort
4 hours

## References
- [PRD.md](../PRD.md) - Navigation Structure

## Dependencies
Requires: #10 (2.3), #11 (2.4)" \
"phase-2-framework,priority-high,type-foundation" \
"Phase 2: Game Framework"

create_issue "2.7: Game Framework Documentation" \
"## Goal
Document game framework for future game development.

## Subtasks
- [ ] Create docs/GAME_FRAMEWORK.md
- [ ] Document Game interface
- [ ] Create tutorial for adding new games
- [ ] Provide code examples

## Deliverables
- Framework documentation
- Game development tutorial

## Effort
4 hours

## Dependencies
Requires: #8-13 (All Phase 2 tasks)" \
"phase-2-framework,priority-medium,type-docs" \
"Phase 2: Game Framework"

# ============================================================================
# PHASE 3: MEMORY MOUNTAINS
# ============================================================================

create_issue "3.1: Extract Memory Mountains Logic" \
"## Goal
Extract Memory Mountains game logic into game framework structure.

## Subtasks
- [ ] Create lib/games/memory-mountains/index.ts
- [ ] Implement Game interface
- [ ] Define game state and move types
- [ ] Implement lifecycle methods (initialize, validateMove, applyMove, checkEndCondition)

## Deliverables
- Memory Mountains as Game
- Memory Mountains types
- Lifecycle methods

## Effort
6 hours

## References
- [ADR-005](../docs/adr/005-game-framework-architecture.md) - Game Framework

## Dependencies
Requires: Phase 2 complete" \
"phase-3-memory-mountains,priority-critical,type-game" \
"Phase 3: Memory Mountains"

create_issue "3.2: Create Memory Mountains UI Components" \
"## Goal
Build UI components for Memory Mountains (mobile-first).

## Subtasks
- [ ] Create MemoryMountainsBoard component (grid, FlipCard animation)
- [ ] Create MemoryMountainsLobby component
- [ ] Create MemoryMountainsResults component
- [ ] Integrate Truth/Dare prompts with feed
- [ ] Mobile optimize (test on devices)

## Deliverables
- Memory Mountains board
- Lobby and results components
- Truth/Dare integration
- Mobile-optimized UI

## Effort
8 hours

## References
- [ADR-004](../docs/adr/004-mobile-first-design.md) - Mobile-First Design

## Dependencies
Requires: #15 (3.1)" \
"phase-3-memory-mountains,priority-critical,type-ui,type-mobile" \
"Phase 3: Memory Mountains"

create_issue "3.3: Migrate to Supabase" \
"## Goal
Remove Firebase and migrate Memory Mountains to Supabase.

## Subtasks
- [ ] Remove Firebase dependencies and code
- [ ] Replace with Supabase using session management from framework
- [ ] Test real-time synchronization
- [ ] Register Memory Mountains in game registry

## Deliverables
- Firebase removed
- Supabase integrated
- Memory Mountains registered

## Effort
4 hours

## References
- [ADR-001](../docs/adr/001-use-supabase.md) - Use Supabase

## Dependencies
Requires: #15 (3.1), #16 (3.2)" \
"phase-3-memory-mountains,priority-critical,type-foundation" \
"Phase 3: Memory Mountains"

create_issue "3.4: Testing & Polish Memory Mountains" \
"## Goal
Test gameplay, real-time sync, and mobile experience.

## Subtasks
- [ ] Test gameplay (card flipping, matching, scoring, series)
- [ ] Test real-time sync (two browsers)
- [ ] Test with slow network
- [ ] Mobile test on iOS and Android
- [ ] Polish UI and animations

## Deliverables
- Gameplay tested
- Real-time tested
- Mobile tested
- Polished UI

## Effort
6 hours

## References
- [ADR-004](../docs/adr/004-mobile-first-design.md) - Mobile Requirements

## Dependencies
Requires: #15-17 (All Phase 3 tasks)" \
"phase-3-memory-mountains,priority-high,type-testing,type-mobile" \
"Phase 3: Memory Mountains"

create_issue "3.5: Memory Mountains Documentation" \
"## Goal
Document Memory Mountains as example game.

## Subtasks
- [ ] Document game rules and features
- [ ] Update framework docs with Memory Mountains as example
- [ ] Document Truth/Dare special features

## Deliverables
- Memory Mountains docs
- Updated framework docs

## Effort
2 hours

## Dependencies
Requires: #15-18 (All Phase 3 tasks)" \
"phase-3-memory-mountains,priority-medium,type-docs" \
"Phase 3: Memory Mountains"

# ============================================================================
# PHASE 4: STORY BUILDER
# ============================================================================

create_issue "4.1: Story Builder Design" \
"## Goal
Define Story Builder game state, moves, and data model.

## Subtasks
- [ ] Define Story Builder game state (story entries, turn, status, theme)
- [ ] Define move types (add entry, complete story)
- [ ] Decide data model (in game_state or separate table)

## Deliverables
- Story Builder types
- Move types
- Data model decision

## Effort
4 hours

## References
- [PRD.md](../PRD.md) - Story Builder
- [ADR-006](../docs/adr/006-prioritize-story-builder.md) - Prioritize Story Builder

## Dependencies
Requires: Phase 3 complete" \
"phase-4-story-builder,priority-critical,type-game" \
"Phase 4: Story Builder"

create_issue "4.2: Story Builder Game Logic" \
"## Goal
Implement Story Builder game module with lifecycle methods.

## Subtasks
- [ ] Create lib/games/story-builder/index.ts
- [ ] Implement Game interface
- [ ] Implement lifecycle methods
- [ ] Create prompt system (general creative + Summit Keepers prompts)

## Deliverables
- Story Builder module
- Lifecycle methods
- Prompt system

## Effort
6 hours

## References
- [docs/summit-keepers/](../docs/summit-keepers/) - For Summit Keepers prompts
- [ADR-006](../docs/adr/006-prioritize-story-builder.md)

## Dependencies
Requires: #20 (4.1)" \
"phase-4-story-builder,priority-critical,type-game" \
"Phase 4: Story Builder"

create_issue "4.3: Rich Text Editor (TipTap)" \
"## Goal
Integrate TipTap rich text editor (mobile-optimized).

## Subtasks
- [ ] Install TipTap dependencies
- [ ] Create RichTextEditor component
- [ ] Mobile optimize editor and toolbar
- [ ] Test typing experience on mobile devices
- [ ] Add sentence counter (1-3 sentences visual indicator)

## Deliverables
- Rich text editor component
- Mobile-optimized editor
- Counter feature

## Effort
8 hours

## References
- [ADR-004](../docs/adr/004-mobile-first-design.md) - Mobile-First
- [ADR-006](../docs/adr/006-prioritize-story-builder.md) - Mobile writing challenges

## Dependencies
Requires: #21 (4.2)" \
"phase-4-story-builder,priority-critical,type-ui,type-mobile" \
"Phase 4: Story Builder"

create_issue "4.4: Story Builder UI Components" \
"## Goal
Build Story Builder UI components (mobile-first).

## Subtasks
- [ ] Create StoryBuilderBoard component
- [ ] Create StoryBuilderLobby component
- [ ] Create StoryBuilderResults component
- [ ] Create story entry display component
- [ ] Create /stories archive page
- [ ] Mobile optimize all components

## Deliverables
- All Story Builder UI components
- Story archive page
- Mobile-optimized UI

## Effort
10 hours

## References
- [ADR-004](../docs/adr/004-mobile-first-design.md) - Mobile-First
- [ADR-006](../docs/adr/006-prioritize-story-builder.md)

## Dependencies
Requires: #22 (4.3: Rich Text Editor)" \
"phase-4-story-builder,priority-critical,type-ui,type-mobile" \
"Phase 4: Story Builder"

create_issue "4.5: Summit Keepers Integration" \
"## Goal
Add Summit Keepers themed prompts and content storage.

## Subtasks
- [ ] Extract prompts from docs/summit-keepers/
- [ ] Create character, location, and object-based prompts
- [ ] Add Summit Keepers toggle in lobby
- [ ] Store Summit Keepers stories in summit_keepers_content table

## Deliverables
- Prompt library
- Summit Keepers mode
- Summit Keepers storage

## Effort
4 hours

## References
- [docs/summit-keepers/](../docs/summit-keepers/)

## Dependencies
Requires: #23 (4.4)" \
"phase-4-story-builder,priority-medium,type-game" \
"Phase 4: Story Builder"

create_issue "4.6: Testing & Polish Story Builder" \
"## Goal
Test writing flow and mobile experience.

## Subtasks
- [ ] Test creating and writing stories
- [ ] Test turn switching
- [ ] Test edge cases (empty entry, long entries, network issues)
- [ ] Mobile test on iOS and Android
- [ ] Polish UI and animations

## Deliverables
- Writing flow tested
- Edge cases handled
- Mobile tested
- Polished UI

## Effort
6 hours

## References
- [ADR-006](../docs/adr/006-prioritize-story-builder.md) - Mobile writing challenges

## Dependencies
Requires: #20-24 (All Phase 4 tasks)" \
"phase-4-story-builder,priority-high,type-testing,type-mobile" \
"Phase 4: Story Builder"

create_issue "4.7: Story Builder Documentation" \
"## Goal
Create Story Builder specification and editor documentation.

## Subtasks
- [ ] Create docs/specs/story-builder.md
- [ ] Document game rules and features
- [ ] Document Summit Keepers integration
- [ ] Document TipTap editor setup

## Deliverables
- Story Builder spec
- Editor docs

## Effort
3 hours

## Dependencies
Requires: #20-25 (All Phase 4 tasks)" \
"phase-4-story-builder,priority-medium,type-docs" \
"Phase 4: Story Builder"

# ============================================================================
# PHASE 5: SUMMIT KEEPERS GAMES
# ============================================================================

create_issue "5.1: Summit Keepers Story Weaver" \
"## Goal
Extend Story Builder for Summit Keepers-specific prompts.

## Subtasks
- [ ] Create lib/games/summit-keepers-story-weaver/index.ts
- [ ] Inherit from Story Builder
- [ ] Create enhanced prompt system (episode-based, character arcs)
- [ ] Add metadata tracking (characters, locations, objects mentioned)
- [ ] Test and polish

## Deliverables
- Story Weaver game
- Enhanced prompts
- Metadata system
- Tested Story Weaver

## Effort
8 hours

## References
- [docs/summit-keepers/summit-keeper-episode-structure-v1.md](../docs/summit-keepers/summit-keeper-episode-structure-v1.md)

## Dependencies
Requires: Phase 4 complete" \
"phase-5-summit-keepers,priority-high,type-game" \
"Phase 5: Summit Keepers"

create_issue "5.2: Summit Keepers Choose Your Path" \
"## Goal
Build interactive branching adventure in Summit Keepers universe.

## Subtasks
- [ ] Design branching story structure (scene nodes, choices, outcomes)
- [ ] Write first adventure (3-5 scenes with choices)
- [ ] Create lib/games/summit-keepers-cyoa/index.ts
- [ ] Build CYOA UI components (mobile-optimized)
- [ ] Test sync and async modes
- [ ] Test all story paths

## Deliverables
- Story structure design
- Story content
- CYOA game logic
- CYOA UI
- Tested CYOA

## Effort
12 hours

## References
- [docs/summit-keepers/](../docs/summit-keepers/) - For world details

## Dependencies
Requires: Phase 4 complete" \
"phase-5-summit-keepers,priority-high,type-game,type-ui" \
"Phase 5: Summit Keepers"

create_issue "5.3: Summit Keepers Alpine Trivia" \
"## Goal
Build trivia game about Summit Keepers universe.

## Subtasks
- [ ] Extract trivia from Summit Keepers docs
- [ ] Create 30-50 questions (multiple choice, difficulty levels)
- [ ] Create lib/games/summit-keepers-trivia/index.ts
- [ ] Build Trivia UI components (mobile-optimized)
- [ ] Support sync (live quiz) and async (turn-based) modes
- [ ] Test and polish

## Deliverables
- Question bank
- Trivia game logic
- Trivia UI
- Tested Trivia

## Effort
8 hours

## References
- [docs/summit-keepers/](../docs/summit-keepers/) - For content

## Dependencies
Requires: Phase 4 complete" \
"phase-5-summit-keepers,priority-medium,type-game" \
"Phase 5: Summit Keepers"

create_issue "5.4: Summit Keepers World Explorer" \
"## Goal
Build collaborative wiki/map for Summit Keepers world.

## Subtasks
- [ ] Design wiki/map structure (locations, characters, objects collections)
- [ ] Seed initial content from docs
- [ ] Create lib/games/summit-keepers-explorer/index.ts
- [ ] Build World Explorer UI (wiki-style, mobile-optimized)
- [ ] Add search and category filters
- [ ] Test and polish

## Deliverables
- World Explorer data model
- Seeded content
- World Explorer logic
- World Explorer UI
- Tested World Explorer

## Effort
10 hours

## References
- [docs/summit-keepers/](../docs/summit-keepers/) - For world details

## Dependencies
Requires: Phase 4 complete" \
"phase-5-summit-keepers,priority-medium,type-game,type-ui" \
"Phase 5: Summit Keepers"

create_issue "5.5: Summit Keepers Suite Documentation" \
"## Goal
Document all Summit Keepers activities.

## Subtasks
- [ ] Create docs/specs/summit-keepers-suite.md
- [ ] Document all 4 activities
- [ ] Document content guidelines
- [ ] Update PRD with completion status

## Deliverables
- Suite specification
- Updated PRD

## Effort
4 hours

## Dependencies
Requires: #27-30 (All Phase 5 tasks)" \
"phase-5-summit-keepers,priority-medium,type-docs" \
"Phase 5: Summit Keepers"

# ============================================================================
# PHASE 6: RELATIONSHIP GAMES
# ============================================================================

create_issue "6.1: Peak-to-Peak Questions" \
"## Goal
Build deep conversation prompt game.

## Subtasks
- [ ] Create question bank (50-100 questions in categories)
- [ ] Create lib/games/peak-to-peak-questions/index.ts
- [ ] Build UI components (question display, answer input, history)
- [ ] Test and polish

## Deliverables
- Question bank
- Game logic
- UI components
- Tested game

## Effort
6 hours

## Dependencies
Requires: Phase 4 complete" \
"phase-6-relationship,priority-high,type-game" \
"Phase 6: Relationship Games"

create_issue "6.2: Photo Challenge Mountain Moments" \
"## Goal
Build photo sharing activity (mobile-optimized, bandwidth-conscious).

## Subtasks
- [ ] Design photo upload system with compression
- [ ] Create prompt library (daily/weekly photo prompts)
- [ ] Create lib/games/photo-challenge/index.ts
- [ ] Build UI components (upload, viewer, gallery - mobile-optimized)
- [ ] Implement image compression (browser-image-compression, WebP, max 0.5MB)
- [ ] Test upload on mobile and bandwidth usage

## Deliverables
- Upload system
- Prompt library
- Game logic
- UI components
- Image optimization
- Tested Photo Challenge

## Effort
8 hours

## References
- [ADR-007](../docs/adr/007-stay-on-free-tier.md) - Image optimization

## Dependencies
Requires: Phase 4 complete" \
"phase-6-relationship,priority-high,type-game,type-mobile" \
"Phase 6: Relationship Games"

create_issue "6.3: Trail Memory Journal" \
"## Goal
Build adventure memory sharing activity.

## Subtasks
- [ ] Create prompt library (Best, Scariest, Funniest memories)
- [ ] Create lib/games/trail-memory-journal/index.ts
- [ ] Build UI components (prompt, entry form, memory book view)
- [ ] Test and polish

## Deliverables
- Prompt library
- Game logic
- UI components
- Tested game

## Effort
6 hours

## Dependencies
Requires: Phase 4 complete" \
"phase-6-relationship,priority-medium,type-game" \
"Phase 6: Relationship Games"

create_issue "6.4: Bucket List Builder" \
"## Goal
Build collaborative adventure bucket list.

## Subtasks
- [ ] Design bucket list structure (items, priorities, status)
- [ ] Create lib/games/bucket-list-builder/index.ts
- [ ] Build UI components (list view, add form, voting, completed items)
- [ ] Test and polish

## Deliverables
- Data model
- Game logic
- UI components
- Tested Bucket List

## Effort
6 hours

## Dependencies
Requires: Phase 4 complete" \
"phase-6-relationship,priority-medium,type-game" \
"Phase 6: Relationship Games"

create_issue "6.5: Relationship Games Documentation" \
"## Goal
Document relationship games.

## Subtasks
- [ ] Update PRD with completion status
- [ ] Document each game

## Deliverables
- Updated docs

## Effort
2 hours

## Dependencies
Requires: #32-35 (All Phase 6 tasks)" \
"phase-6-relationship,priority-low,type-docs" \
"Phase 6: Relationship Games"

# ============================================================================
# PHASE 7: POLISH & LAUNCH
# ============================================================================

create_issue "7.1: Notifications System" \
"## Goal
Implement gentle notifications for async game turns.

## Subtasks
- [ ] Design notification system
- [ ] Implement email notifications (Supabase Edge Functions or Resend)
- [ ] Implement in-app notifications (badge counts)
- [ ] Add notification preferences UI

## Deliverables
- Notification design
- Email notifications
- In-app notifications
- Preferences UI

## Effort
8 hours

## References
- PRD User Story US-13: Gentle notifications

## Dependencies
Requires: All games complete" \
"phase-7-launch,priority-high,type-foundation" \
"Phase 7: Polish & Launch"

create_issue "7.2: Game History & Stats" \
"## Goal
Build game history and partnership statistics.

## Subtasks
- [ ] Create /history page (list all completed sessions)
- [ ] Build partnership stats (games played, stories written, wins)
- [ ] Add quick stats to dashboard

## Deliverables
- History page
- Stats display
- Dashboard stats

## Effort
6 hours

## Dependencies
Requires: All games complete" \
"phase-7-launch,priority-high,type-ui" \
"Phase 7: Polish & Launch"

create_issue "7.3: Performance Optimization" \
"## Goal
Optimize for mobile performance and free tier bandwidth.

## Subtasks
- [ ] Optimize all images (compress, WebP, lazy loading)
- [ ] Optimize JavaScript bundle (code splitting, dynamic imports)
- [ ] Add database indexes for slow queries
- [ ] Run Lighthouse audit (mobile)
- [ ] Test on 4G network
- [ ] Verify load time <2s

## Deliverables
- Optimized images
- Smaller bundles
- Database indexes
- Performance report

## Effort
8 hours

## References
- [ADR-004](../docs/adr/004-mobile-first-design.md) - Performance targets
- [ADR-007](../docs/adr/007-stay-on-free-tier.md) - Bandwidth optimization

## Dependencies
Requires: All games complete" \
"phase-7-launch,priority-critical,type-mobile" \
"Phase 7: Polish & Launch"

create_issue "7.4: Usage Monitoring" \
"## Goal
Create admin dashboard for monitoring free tier usage.

## Subtasks
- [ ] Create /admin page (protected)
- [ ] Show Supabase DB size, bandwidth usage, active users
- [ ] Set up usage alerts (75% thresholds)

## Deliverables
- Admin dashboard
- Usage alerts

## Effort
4 hours

## References
- [ADR-007](../docs/adr/007-stay-on-free-tier.md) - Monitoring requirements

## Dependencies
Requires: Deployment" \
"phase-7-launch,priority-high,type-foundation" \
"Phase 7: Polish & Launch"

create_issue "7.5: Final Testing" \
"## Goal
Comprehensive testing before production launch.

## Subtasks
- [ ] End-to-end testing (complete user journey)
- [ ] Cross-browser testing (Chrome, Safari, Firefox)
- [ ] Mobile device testing (actual iPhone and Android)
- [ ] Load testing (concurrent sessions, real-time sync)
- [ ] Security review (RLS policies, unauthorized access attempts)

## Deliverables
- E2E tests passed
- Browser compatibility confirmed
- Mobile tested
- Load test results
- Security checklist complete

## Effort
10 hours

## References
- [ADR-004](../docs/adr/004-mobile-first-design.md) - Mobile requirements

## Dependencies
Requires: #37-40 (Phase 7 tasks 1-4)" \
"phase-7-launch,priority-critical,type-testing,type-security,type-mobile" \
"Phase 7: Polish & Launch"

create_issue "7.6: Production Deployment" \
"## Goal
Deploy to production on Vercel.

## Subtasks
- [ ] Configure production environment (Supabase, Clerk, Vercel)
- [ ] Set production environment variables
- [ ] Run production database migrations
- [ ] Deploy to Vercel
- [ ] Verify production deployment

## Deliverables
- Production environment
- Environment configured
- Production database ready
- Production deployment
- Production verified

## Effort
6 hours

## Dependencies
Requires: #41 (7.5: Final Testing)" \
"phase-7-launch,priority-critical,type-foundation" \
"Phase 7: Polish & Launch"

create_issue "7.7: Documentation & Launch" \
"## Goal
Final documentation and soft launch.

## Subtasks
- [ ] Update README with features, setup, deployment
- [ ] Create user guide (sign up, invite partner, play games, tips)
- [ ] Final PRD update (mark complete, add launch date)
- [ ] Soft launch (invite primary users and test partnerships)

## Deliverables
- Complete README
- User guide
- Final PRD
- Soft launch complete

## Effort
4 hours

## Dependencies
Requires: #42 (7.6: Production Deployment)" \
"phase-7-launch,priority-high,type-docs" \
"Phase 7: Polish & Launch"

echo ""
echo "✅ All issues created!"
echo ""
echo "🎯 Next steps:"
echo "   1. View issues: $GH_CMD issue list"
echo "   2. View by milestone: $GH_CMD issue list --milestone 'Phase 1: Foundation'"
echo "   3. View by label: $GH_CMD issue list --label phase-1-foundation"
echo "   4. Open project board: $GH_CMD project create --title 'Mountain Games'"
echo ""
echo "🏔️  Happy building!"

