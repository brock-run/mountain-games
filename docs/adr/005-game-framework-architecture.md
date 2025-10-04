# ADR-005: Game Framework Architecture

**Status**: Accepted  
**Date**: 2025-10-04  
**Deciders**: Product team

## Context

We're building a platform that will host multiple two-person games. Currently, we have Memory Mountains tightly coupled to its specific game logic. As we add Story Builder, Summit Keepers activities, and other games, we need a framework that:

1. Makes adding new games easy and fast
2. Ensures consistency across all games (session management, turns, state)
3. Reduces code duplication
4. Handles both sync and async gameplay patterns
5. Supports different game categories (competitive, cooperative, creative, relationship)

### Current State

Memory Mountains has all game logic embedded directly:
- Room creation/joining
- Turn management
- Card flipping logic
- Scoring
- Series tracking (best-of)
- Truth/Dare prompts

Adding a new game requires rewriting all this infrastructure.

### Requirements

- Abstract game interface that all games implement
- Reusable session management
- Consistent turn handling
- Game state persistence
- Real-time synchronization for sync games
- Category classification
- Easy to add new games

## Decision

We will create a **Game Framework** with the following architecture:

### 1. Abstract Game Interface

Every game implements a standard interface:

```typescript
interface Game {
  // Metadata
  id: string;
  name: string;
  description: string;
  icon: string;
  playMode: 'sync' | 'async' | 'both';
  category: 'competitive' | 'cooperative' | 'creative' | 'relationship';
  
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
  settingsSchema: JSONSchema;
}
```

### 2. Game Registry

Central registry that all games register with:

```typescript
// lib/games/registry.ts
export const GAME_REGISTRY: Record<string, Game> = {
  'memory-mountains': MemoryMountains,
  'story-builder': StoryBuilder,
  'summit-keepers-story-weaver': StoryWeaver,
  // ... more games
};

export function getGame(gameId: string): Game {
  return GAME_REGISTRY[gameId];
}

export function listGames(): Game[] {
  return Object.values(GAME_REGISTRY).filter(g => g.active);
}
```

### 3. Shared Session Management

Framework handles:
- Creating sessions from game definitions
- Loading/saving session state to Supabase
- Turn management (whose turn is it?)
- Real-time synchronization
- Session completion
- History logging

```typescript
// hooks/useGameSession.ts
export function useGameSession(sessionId: string) {
  const [session, setSession] = useState<GameSession | null>(null);
  const [loading, setLoading] = useState(true);
  
  // Subscribe to Supabase realtime
  useEffect(() => {
    const channel = supabase
      .channel(`session:${sessionId}`)
      .on('postgres_changes', { ... })
      .subscribe();
    return () => supabase.removeChannel(channel);
  }, [sessionId]);
  
  const makeMove = async (move: GameMove) => {
    const game = getGame(session.gameId);
    
    // Validate
    if (!game.validateMove(session.gameState, move, userId)) {
      throw new Error('Invalid move');
    }
    
    // Apply
    const newState = game.applyMove(session.gameState, move);
    
    // Check end condition
    const result = game.checkEndCondition(newState);
    
    // Save to Supabase
    await updateSession(sessionId, newState, result);
  };
  
  return { session, loading, makeMove };
}
```

### 4. Shared UI Components

Framework provides:
- Game wrapper (navigation, status, players)
- Turn indicator
- Loading states
- Error boundaries
- Results screen
- History viewer

### 5. Game Categories

All games are classified:
- **Competitive**: One winner (Memory Mountains, Word Ladder)
- **Cooperative**: Win together (Choose Your Path, World Explorer)
- **Creative**: Open-ended creation (Story Builder, Story Weaver)
- **Relationship**: Connection-focused (Peak-to-Peak Questions, Photo Challenge)

Categories help users find the right activity for their mood.

## Consequences

### Positive

- **Faster game development**: New games plug into existing framework
- **Consistency**: All games behave predictably
- **Code reuse**: Session management, turns, state written once
- **Type safety**: TypeScript interfaces ensure games implement correctly
- **Easy testing**: Can test framework and games independently
- **Clear patterns**: Developers know exactly how to add a game

### Negative

- **Initial complexity**: Framework takes time to build upfront
- **Learning curve**: New developers need to understand framework
- **Constraints**: Games must fit framework patterns
- **Over-engineering risk**: Framework might be too complex for simple needs
- **Refactoring required**: Memory Mountains must be refactored to fit framework

### Risks

- **Framework is too rigid**: Some games might not fit the pattern
  - *Mitigation*: Keep framework flexible, allow games to override behavior
  - *Approach*: Start with Memory Mountains and Story Builder to validate patterns
  
- **Performance overhead**: Framework abstraction might slow things down
  - *Mitigation*: Keep framework lightweight, optimize hot paths
  - *Approach*: Profile and measure actual performance
  
- **Framework becomes bloated**: Accumulates features over time
  - *Mitigation*: Keep framework focused on common needs only
  - *Approach*: Game-specific features live in game code, not framework

## Implementation Plan

### Phase 1: Define Interfaces (Week 2)
- Create TypeScript interfaces
- Define game lifecycle methods
- Create game registry structure

### Phase 2: Build Core Framework (Week 2-3)
- Session management hooks
- Turn handling logic
- State persistence
- Real-time subscriptions
- Shared UI components

### Phase 3: Refactor Memory Mountains (Week 3)
- Extract into game interface
- Validate framework works
- Document patterns
- Create developer guide

### Phase 4: Add Story Builder (Week 4)
- Implement using framework
- Test async patterns
- Refine framework based on learnings

### Phase 5: Continuous Improvement
- Add more games
- Refine framework
- Extract common patterns

## Example: Memory Mountains in Framework

```typescript
// lib/games/memory-mountains/index.ts
export const MemoryMountains: Game = {
  id: 'memory-mountains',
  name: 'Memory Mountains',
  description: 'Match mountain-themed pairs',
  icon: '🏔️',
  playMode: 'sync',
  category: 'competitive',
  
  initialize: (settings) => ({
    deck: makeDeck(settings.pairs),
    faceUp: [],
    matchedIds: [],
    scores: {},
  }),
  
  validateMove: (state, move, userId) => {
    // Check if it's the user's turn, card not already matched, etc.
    return true;
  },
  
  applyMove: (state, move) => {
    // Update state based on move
    return newState;
  },
  
  checkEndCondition: (state) => {
    if (allMatched) {
      return { winner: highestScorer };
    }
    return null;
  },
  
  GameBoard: MemoryMountainsBoard,
  GameLobby: MemoryMountainsLobby,
  GameResults: MemoryMountainsResults,
  
  defaultSettings: { pairs: 8, bestOf: 3 },
  settingsSchema: { /* JSON schema */ },
};
```

## References

- [Game Programming Patterns](https://gameprogrammingpatterns.com/)
- [Component-Based Game Engine Design](https://www.gamedev.net/tutorials/programming/general-and-gameplay-programming/understanding-component-entity-systems-r3013/)
- [PRD: Game Framework Architecture](../../PRD.md#game-framework-architecture)


