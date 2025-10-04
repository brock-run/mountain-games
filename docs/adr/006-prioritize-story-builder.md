# ADR-006: Prioritize Story Builder as First New Game

**Status**: Accepted  
**Date**: 2025-10-04  
**Deciders**: Product team

## Context

After building the game framework (Phase 2-3), we need to decide which game to build first to validate the framework and provide value to users. We have several options:

### Candidate Games

1. **Story Builder** (async, creative)
   - Collaborative story writing
   - Turn-based, each person adds 1-3 sentences
   - Can be general purpose or Summit Keepers themed

2. **Word Ladder** (async, competitive)
   - Transform one word to another
   - Simple rules, straightforward implementation

3. **Typing Race** (sync, competitive)
   - Real-time competitive typing
   - Good for testing sync gameplay

4. **Peak-to-Peak Questions** (async, relationship)
   - Deep conversation prompts
   - Very simple implementation

### User Priorities

Primary users are long-distance partners who want:
- Meaningful connection
- Creative collaboration
- Async activities (different schedules)
- Depth over quick wins

User explicitly requested: **"async turn-based story builder activity"**

## Decision

We will prioritize **Story Builder** as the first new game to build (Phase 4).

### Why Story Builder?

1. **User request**: Explicitly requested by primary users
2. **Relationship focus**: Builds connection through creativity
3. **Async-first**: Works with different schedules
4. **Framework validation**: Tests async patterns thoroughly
5. **Foundation for Summit Keepers**: General Story Builder → Summit Keepers Story Weaver
6. **High engagement**: People can spend meaningful time on each turn
7. **Unique value**: Not something easily found elsewhere

### Story Builder Features (MVP)

```typescript
interface StoryBuilderState {
  storyId: string;
  title: string;
  entries: StoryEntry[];
  currentTurn: string;
  status: 'active' | 'completed';
  theme?: string; // Optional Summit Keepers theme
}

interface StoryEntry {
  id: string;
  userId: string;
  text: string; // 1-3 sentences
  createdAt: string;
}
```

**Core features:**
- Rich text editor (TipTap)
- Turn-based writing (1-3 sentences per turn)
- Story archive (view completed stories)
- Optional prompts/themes
- Mobile-optimized writing experience
- Export stories (future)

**Summit Keepers integration:**
- Optional "Summit Keepers" toggle
- Provides prompts from the universe
- References characters, locations, objects
- Stories can be added to content library

## Consequences

### Positive

- **High user value**: Addresses core relationship-building goal
- **Async pattern validation**: Tests framework with async gameplay
- **Creative outlet**: Provides unique, meaningful activity
- **Foundation building**: General version enables Summit Keepers version
- **Engagement driver**: Stories take time, encouraging regular visits
- **Content generation**: Creates valuable content (stories) over time

### Negative

- **Complex editor**: Rich text editor adds dependency and complexity
- **Mobile challenge**: Writing on mobile is harder than simple tap interactions
- **Not a quick win**: Takes more time than simpler games (Word Ladder)
- **Subjective success**: Harder to measure success than competitive games

### Risks

- **Mobile writing experience**: Could be frustrating on phones
  - *Mitigation*: Test extensively on mobile devices
  - *Approach*: Use TipTap with mobile-optimized toolbar
  - *Fallback*: Plain textarea if rich text is too complex
  
- **Writer's block**: Users might struggle with what to write
  - *Mitigation*: Provide optional prompts
  - *Approach*: Start with Summit Keepers prompts, expand from there
  
- **Unfinished stories**: Stories might get abandoned
  - *Mitigation*: Acceptable for MVP, tracks engagement
  - *Approach*: Add "complete story" button for intentional endings

## Implementation Approach

### Phase 4: Story Builder (Week 4)

**Week 4 Tasks:**
- [ ] Design Story Builder data model
- [ ] Implement game interface (initialize, validateMove, etc.)
- [ ] Build rich text editor with TipTap
- [ ] Create mobile-optimized writing UI
- [ ] Implement turn-based flow
- [ ] Build story archive view
- [ ] Add optional prompts
- [ ] Test on actual mobile devices
- [ ] Summit Keepers integration (optional theme)

### Technical Stack

```json
{
  "dependencies": {
    "@tiptap/react": "^2.1.0",
    "@tiptap/starter-kit": "^2.1.0",
    "@tiptap/extension-placeholder": "^2.1.0"
  }
}
```

### User Flow

```
1. User A creates new story
   - Optional: Choose "Summit Keepers" theme
   - Optional: Select prompt or write freely
   - Write opening (1-3 sentences)
   - Submit → Turn passes to User B

2. User B gets notification "Your turn!"
   - Opens story, reads previous entries
   - Writes next part (1-3 sentences)
   - Submit → Turn passes to User A

3. Continue until story complete
   - Either user can mark story complete
   - Story moves to archive
   - Can start new story anytime

4. View archive
   - Read all completed stories
   - See in-progress stories
   - Export (future)
```

### Success Metrics

- Stories started per week
- Average entries per story
- Story completion rate
- Time spent writing per turn
- User reports feeling more connected

## Alternative Considered

**Word Ladder** was a close second because:
- Simpler implementation
- Quick validation of framework
- Lower risk

However, Story Builder was chosen because:
- Explicit user request
- Better alignment with relationship-building goals
- More unique value proposition
- Sets foundation for Summit Keepers activities

## Next Steps After Story Builder

1. Summit Keepers: Story Weaver (extends Story Builder)
2. Peak-to-Peak Questions (simpler relationship game)
3. Word Ladder (competitive async)
4. Summit Keepers: Choose Your Path

## References

- [TipTap Documentation](https://tiptap.dev/)
- [Writing Mobile-Friendly Forms](https://www.smashingmagazine.com/2018/08/best-practices-for-mobile-form-design/)
- [PRD: Story Builder](../../PRD.md#asynchronous-games-turn-based)
- [PRD: Phase 4](../../PRD.md#phase-4-story-builder-week-4-)


