# GitHub Issues Setup Guide

This guide explains how to create GitHub issues from the task breakdown.

## Quick Start (Automated)

### Prerequisites
1. Install GitHub CLI: https://cli.github.com/
2. Authenticate: `gh auth login`

### Run the Script

```bash
# Review what will be created (dry run)
bash scripts/create-github-issues.sh --dry-run

# Create all issues
bash scripts/create-github-issues.sh
```

This will create:
- **7 milestones** (one per phase)
- **15 labels** (phases, priorities, types)
- **43 issues** (all major tasks from TASKS.md)

---

## What Gets Created

### Milestones (7)
1. **Phase 1: Foundation** (Due: Oct 18, 2025)
2. **Phase 2: Game Framework** (Due: Oct 25, 2025)
3. **Phase 3: Memory Mountains** (Due: Nov 1, 2025)
4. **Phase 4: Story Builder** (Due: Nov 8, 2025)
5. **Phase 5: Summit Keepers** (Due: Nov 22, 2025)
6. **Phase 6: Relationship Games** (Due: Nov 29, 2025)
7. **Phase 7: Polish & Launch** (Due: Dec 6, 2025)

### Labels

**Phase Labels:**
- `phase-1-foundation` (blue)
- `phase-2-framework` (blue)
- `phase-3-memory-mountains` (green)
- `phase-4-story-builder` (red)
- `phase-5-summit-keepers` (teal)
- `phase-6-relationship` (pink)
- `phase-7-launch` (gold)

**Priority Labels:**
- `priority-critical` (dark red)
- `priority-high` (red)
- `priority-medium` (orange)
- `priority-low` (yellow)

**Type Labels:**
- `type-foundation` (green)
- `type-game` (purple)
- `type-ui` (yellow)
- `type-security` (red)
- `type-mobile` (blue)
- `type-docs` (blue)
- `type-testing` (light blue)

### Issues (43 total)

Each issue includes:
- Clear title (e.g., "1.1: Project Setup")
- Goal statement
- Subtasks as checkboxes
- Deliverables list
- Effort estimate
- References to ADRs and PRD
- Dependencies (blocks/blocked by)
- Appropriate labels
- Assigned milestone

---

## Manual Setup (Alternative)

If you prefer to create issues manually or customize them:

### 1. Create Labels

Go to your repo → Issues → Labels → New label

Create each label from the list above with appropriate colors.

### 2. Create Milestones

Go to your repo → Issues → Milestones → New milestone

Create each milestone with title, description, and due date.

### 3. Create Issues

Use the issue templates from the script as a guide. Each issue should include:

```markdown
## Goal
[Clear goal statement]

## Subtasks
- [ ] Subtask 1
- [ ] Subtask 2

## Deliverables
- Item 1
- Item 2

## Effort
X hours

## References
- [Link to ADR]
- [Link to PRD section]

## Dependencies
Requires: #issue-number (task name)
```

---

## Using GitHub Issues

### View Issues by Milestone
```bash
gh issue list --milestone "Phase 1: Foundation"
```

### View Issues by Label
```bash
gh issue list --label phase-1-foundation
gh issue list --label priority-critical
```

### View All Open Issues
```bash
gh issue list
```

### Create a Project Board

1. Go to your repo → Projects → New project
2. Choose "Board" layout
3. Add columns: To Do, In Progress, Done
4. Add issues to board

Or use CLI:
```bash
gh project create --title "Mountain Games" --owner YOUR_USERNAME
```

### Close an Issue
```bash
gh issue close ISSUE_NUMBER
```

### Add Comment to Issue
```bash
gh issue comment ISSUE_NUMBER --body "Your comment"
```

---

## Issue Dependencies

The script sets up dependencies through issue references. Here's the dependency chain:

```
Phase 1 (Foundation)
  ├─ 1.1: Project Setup
  ├─ 1.2: Supabase Setup (needs 1.1)
  ├─ 1.3: Clerk Setup (needs 1.1)
  ├─ 1.4: Partnership System (needs 1.2, 1.3)
  ├─ 1.5: Dashboard (needs 1.3, 1.4)
  ├─ 1.6: Navigation (needs 1.5)
  └─ 1.7: Testing (needs all)

Phase 2 (Game Framework) - needs Phase 1 complete
  ├─ 2.1: Game Interfaces
  ├─ 2.2: Game Registry (needs 2.1)
  ├─ 2.3: Session Management (needs 2.1, 2.2)
  ├─ 2.4: UI Components (needs 2.1, 2.3)
  ├─ 2.5: Game Gallery (needs 2.2, 2.4)
  ├─ 2.6: Session Routes (needs 2.3, 2.4)
  └─ 2.7: Documentation (needs all)

Phase 3 (Memory Mountains) - needs Phase 2 complete
  ├─ 3.1: Extract Logic
  ├─ 3.2: UI Components (needs 3.1)
  ├─ 3.3: Migrate to Supabase (needs 3.1, 3.2)
  ├─ 3.4: Testing (needs all)
  └─ 3.5: Documentation (needs all)

Phase 4 (Story Builder) - needs Phase 3 complete
  ├─ 4.1: Design
  ├─ 4.2: Game Logic (needs 4.1)
  ├─ 4.3: Rich Text Editor (needs 4.2)
  ├─ 4.4: UI Components (needs 4.3)
  ├─ 4.5: Summit Keepers Integration (needs 4.4)
  ├─ 4.6: Testing (needs all)
  └─ 4.7: Documentation (needs all)

Phase 5 (Summit Keepers) - needs Phase 4 complete
  ├─ 5.1: Story Weaver
  ├─ 5.2: Choose Your Path
  ├─ 5.3: Alpine Trivia
  ├─ 5.4: World Explorer
  └─ 5.5: Documentation (needs all)

Phase 6 (Relationship Games) - needs Phase 4 complete
  ├─ 6.1: Peak-to-Peak Questions
  ├─ 6.2: Photo Challenge
  ├─ 6.3: Trail Memory Journal
  ├─ 6.4: Bucket List Builder
  └─ 6.5: Documentation (needs all)

Phase 7 (Polish & Launch) - needs all games complete
  ├─ 7.1: Notifications
  ├─ 7.2: History & Stats
  ├─ 7.3: Performance (needs all)
  ├─ 7.4: Usage Monitoring
  ├─ 7.5: Testing (needs 7.1-7.4)
  ├─ 7.6: Deployment (needs 7.5)
  └─ 7.7: Documentation & Launch (needs 7.6)
```

---

## Tips

### Starting Work on an Issue
```bash
# Assign yourself
gh issue edit ISSUE_NUMBER --add-assignee @me

# Add to project board (move to "In Progress")
# Use GitHub web UI or gh project commands
```

### Linking Pull Requests
In your PR description, reference issues:
```markdown
Closes #1
Part of #2
```

### Tracking Progress
- Check off subtasks in the issue as you complete them
- Add comments with updates
- Link related PRs
- Close when all subtasks complete

### Using with Task Trackers
The issue format works well with:
- GitHub Projects (native)
- ZenHub
- Linear (via GitHub sync)
- Jira (via GitHub integration)

---

## Customization

### Adjust Due Dates
Edit the script or manually update milestone due dates based on your actual timeline.

### Add Team Members
If working with others, use `--add-assignee` when creating issues:
```bash
gh issue create ... --assignee username
```

### Add Custom Labels
Create additional labels for:
- `blocked` - Can't proceed due to external blocker
- `needs-review` - Ready for code review
- `good-first-issue` - Good for new contributors

### Connect to Projects
After creating issues, add them to a project:
```bash
gh project item-add PROJECT_NUMBER --owner USERNAME --url ISSUE_URL
```

---

## Troubleshooting

### "gh: command not found"
Install GitHub CLI: https://cli.github.com/

### "gh auth: not logged in"
Run: `gh auth login` and follow prompts

### "403: Resource not accessible"
Make sure you have write access to the repository

### Issues Created in Wrong Repo
Delete them: `gh issue delete ISSUE_NUMBER`
Then run script in correct repo directory

### Want to Start Over
Delete all issues and milestones:
```bash
# List all issues
gh issue list --state all

# Delete each (there's no bulk delete in CLI)
gh issue delete 1,2,3,4,5  # etc.

# Or use web UI: Settings → Danger Zone → Delete repository
# (Just kidding, don't do that!)
```

---

## Next Steps After Creating Issues

1. **Review issues** - Make sure everything looks good
2. **Create project board** - Organize visually
3. **Start Phase 1** - Begin with #1 (Project Setup)
4. **Track progress** - Check off subtasks, close issues
5. **Link PRs** - Reference issues in pull requests
6. **Update estimates** - Adjust as you learn more

**Ready to create your issues?** Run the script and get started! 🚀

