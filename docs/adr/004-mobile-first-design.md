# ADR-004: Mobile-First Design Approach

**Status**: Accepted  
**Date**: 2025-10-04  
**Deciders**: Product team

## Context

The platform will be used by long-distance partners who want to stay connected through games and activities. We need to decide on the primary target device and design approach.

### User Context

- Primary users are long-distance partners
- Likely to use the platform throughout the day
- Quick check-ins for async games (e.g., "Is it my turn?")
- Longer sessions for sync games
- Want to be able to play from anywhere

### Device Usage Patterns

- **Mobile**: Throughout the day, on-the-go, casual check-ins, photo uploads
- **Desktop**: Longer sessions, more focused gameplay, easier typing
- **Tablet**: Occasional use, somewhere between mobile and desktop

### Considered Approaches

1. **Desktop-first design**
   - Design for desktop, scale down to mobile
   - ❌ Mobile feels like afterthought
   - ❌ May not use mobile space efficiently
   - ❌ Touch targets might be too small

2. **Mobile-first design**
   - Design for mobile, scale up to desktop
   - ✅ Ensures mobile experience is great
   - ✅ Touch-friendly by default
   - ✅ Scales up naturally
   - ✅ Matches actual usage patterns

3. **Responsive/adaptive design** (no clear priority)
   - Design for all devices equally
   - ❌ Can lead to compromises on all platforms
   - ❌ More complex decision-making

## Decision

We will adopt a **mobile-first design approach** where:

1. **Mobile is the primary target**: Design and build for mobile phone first
2. **Progressive enhancement**: Scale up to tablet and desktop
3. **Touch-first interactions**: All interactions optimized for touch
4. **Mobile performance**: Optimize load times and bandwidth for mobile networks
5. **One-handed use**: Consider one-handed usage when possible

### Design Principles

#### Layout
- Single column layouts on mobile
- Progressive multi-column on larger screens
- Cards and panels stack vertically on mobile
- Bottom navigation for mobile (thumbs can reach)

#### Typography
- Minimum 16px font size (prevents zoom on iOS)
- Adequate line height for readability on small screens
- Clear hierarchy even at small sizes

#### Touch Targets
- Minimum 44x44px tap targets (WCAG/Apple guidelines)
- Adequate spacing between interactive elements
- Swipe gestures where appropriate

#### Performance
- Images optimized for mobile (webp, appropriate sizes)
- Lazy loading for off-screen content
- Minimize initial bundle size
- Fast initial load on 4G (<2 seconds)

#### Progressive Enhancement

**Mobile (320-768px)**
- Single column layouts
- Bottom navigation
- Simplified game boards
- Stack all UI elements vertically
- Hide non-essential information

**Tablet (769-1024px)**
- Two-column layouts where appropriate
- Side navigation appears
- Game boards get more space
- More information visible

**Desktop (1025px+)**
- Multi-column layouts
- Sidebar navigation
- Game boards optimized for screen size
- Maximum information density

## Consequences

### Positive

- **Better mobile experience**: Primary target device gets best experience
- **Touch-friendly by default**: All interactions work well with fingers
- **Constraints breed creativity**: Mobile limitations lead to focused, simple designs
- **Future-proof**: Mobile usage continues to grow
- **Performance focus**: Mobile-first encourages performance optimization
- **Accessibility wins**: Touch-friendly often means keyboard-friendly

### Negative

- **Desktop may feel sparse**: Design optimized for small screens can feel empty on large screens
- **More Tailwind classes**: Need to write more responsive classes (sm:, md:, lg:, xl:)
- **Testing complexity**: Need to test on multiple screen sizes
- **Desktop power users**: Desktop might not feel as "powerful"

### Risks

- **Desktop experience suffers**: Could feel like we're not using desktop screen space well
  - *Mitigation*: Progressive enhancement ensures desktop still feels complete
  - *Approach*: Add desktop-specific enhancements where valuable
  
- **Typing-heavy activities**: Story Builder and text input might be harder on mobile
  - *Mitigation*: Ensure good mobile keyboard experience, rich text editor
  - *Approach*: Test extensively on mobile devices

- **Complex game boards**: Some games might be hard to play on small screens
  - *Mitigation*: Design game boards specifically for mobile constraints
  - *Approach*: Test each game on actual mobile devices

## Implementation Notes

### Tailwind Breakpoints (Default)

```css
sm: 640px   /* Tablets (portrait) */
md: 768px   /* Tablets (landscape) */
lg: 1024px  /* Laptops */
xl: 1280px  /* Desktops */
2xl: 1536px /* Large desktops */
```

### Example Mobile-First Component

```tsx
// Mobile: Stack vertically, bottom navigation
// Desktop: Side-by-side, sidebar navigation

<div className="flex flex-col lg:flex-row">
  {/* Main content - full width on mobile */}
  <main className="flex-1 p-4">
    {children}
  </main>
  
  {/* Sidebar - bottom on mobile, side on desktop */}
  <aside className="lg:w-80 p-4 border-t lg:border-t-0 lg:border-l">
    {sidebar}
  </aside>
</div>
```

### Performance Targets

- **Mobile (4G)**
  - Initial load: <2 seconds
  - Time to Interactive: <3 seconds
  - First Contentful Paint: <1 second

- **Mobile (3G)**
  - Initial load: <5 seconds
  - Acceptable for occasional slow connections

### Testing Requirements

- Test on actual iOS and Android devices
- Use Chrome DevTools mobile emulation during development
- Test on slow network connections (throttle to 4G)
- Test one-handed usage patterns

## References

- [Mobile-First CSS: Is It Time for a Rethink?](https://alistapart.com/article/mobile-first-css-is-it-time-for-a-rethink/)
- [Touch Target Guidelines (WCAG)](https://www.w3.org/WAI/WCAG21/Understanding/target-size.html)
- [Apple Human Interface Guidelines - Touch Targets](https://developer.apple.com/design/human-interface-guidelines/components/menus-and-actions/buttons)
- [PRD: Mobile-First Priority](../../PRD.md#core-framework)


