# 🔥 RoastBuddy - How It Works

## Installation & Setup

### Step 1: Install RoastBuddy

```bash
# Option A: Install from PyPI (once published)
pip install roastbuddy

# Option B: Install from source (current method)
git clone https://github.com/yourusername/roastbuddy.git
cd roastbuddy
pip install -e .
```

### Step 2: Initialize in Your Project

Navigate to any git repository and initialize:

```bash
cd ~/my-awesome-project
roastbuddy init
```

This creates:
- `~/.roastbuddy/config.yaml` - Your settings
- `~/.roastbuddy/roastbuddy.db` - Your history database
- `.roastbuddy` marker file in your repo

## Daily Workflow

### Scenario 1: After Making a Commit

```bash
# You're working on a feature
git add src/feature.py
git commit -m "add new feature"

# Get instant feedback!
roastbuddy roast
```

**Output:**
```
🔥 Your Roast

🙄 'add new feature' - Ah yes, very descriptive! Which feature? 
For what? Why? Give future you some context! 📝

Commit: a1b2c3d - add new feature
```

### Scenario 2: After a Great Commit

```bash
# You write a good commit
git commit -m "Implement user authentication with JWT tokens, refresh logic, and session management"

# Get some well-deserved praise
roastbuddy praise
```

**Output:**
```
✨ Your Praise

✨ Beautiful commit! Clear message, focused changes, and just 
the right size. You're a git wizard! 🧙‍♂️

Commit: d4e5f6g - Implement user authentication with...
```

### Scenario 3: Check Your Progress

```bash
# At any time, check your stats
roastbuddy status
```

**Output:**
```
📊 Repository Status

Last Commit:
d4e5f6g - Implement user authentication with JWT...
Files: 3 | Lines: +145 -12

Statistics (last 10 commits):
Total Commits      10
Clean Commits      7 (70%)
Avg Files/Commit   3.2
Avg Lines/Commit   87
GitHub Copilot     ✅ Available
```

## How It Works Behind the Scenes

### 1. Commit Analysis

When you run `roastbuddy roast` or `roastbuddy praise`:

```
Your Commit
    ↓
Git Analysis
    ├─ Message Quality (Is it descriptive?)
    ├─ Commit Size (Lines added/deleted)
    ├─ Files Changed (Focused or scattered?)
    ├─ Patterns (Tests? Docs? Refactor?)
    └─ Historical Context
    ↓
Quality Score Calculation
    ↓
Check Copilot Availability
    ├─ YES → AI-generated roast/praise
    └─ NO → Template-based response
    ↓
Display + Save to History
```

### 2. Template Selection Logic

**For Roasts:**
```python
# RoastBuddy evaluates:
if message.length < 10 or "wip" in message:
    → "Poor Message" roast
elif lines_changed > 500:
    → "Massive Commit" roast
elif lines_changed < 5:
    → "Tiny Commit" roast
elif files_changed > 15:
    → "Many Files" roast
elif is_clean and reasonable_size:
    → "Good Commit" gentle roast
```

**For Praise:**
```python
# RoastBuddy looks for:
if "test" in message or "spec" in message:
    → "Test Included" praise
elif "refactor" in message:
    → "Refactor" praise
elif "fix" in message or "bug" in message:
    → "Bug Fix" praise
elif is_clean and small_scope:
    → "Clean Commit" praise
```

### 3. GitHub Copilot Integration

```
User runs: roastbuddy roast
    ↓
Check config: use_copilot setting
    ↓
Is Copilot CLI installed?
    ├─ YES and enabled:
    │   ├─ Build context prompt with commit data
    │   ├─ Call: gh copilot suggest
    │   ├─ Parse AI response
    │   └─ Display dynamic roast
    │
    └─ NO or disabled:
        ├─ Select template category
        ├─ Pick random template
        └─ Display template roast
```

## Real-World Usage Examples

### Example 1: Solo Developer

```bash
# Morning - Start coding
cd ~/project
roastbuddy status  # Check where you left off

# After first commit
git commit -m "wip"
roastbuddy roast   # Get called out for lazy message

# After fixing it
git commit --amend -m "Add email validation to user registration form"
roastbuddy praise  # Get praised for improvement

# End of day
roastbuddy history # Review your day's activity
```

### Example 2: Team Lead

```bash
# Review team's commit quality
cd ~/team-project
roastbuddy status  # See overall commit quality trends

# After code review
git commit -m "Refactor payment service to use dependency injection pattern"
roastbuddy praise  # Celebrate good practices

# Share achievements
roastbuddy share --format linkedin  # (Coming soon)
```

### Example 3: Learning Developer

```bash
# After every commit, get feedback
git commit -m "updated file"
roastbuddy roast   # Learn what's wrong

# Apply the lesson
git commit -m "Refactor authentication middleware to handle token expiration"
roastbuddy praise  # See what good looks like

# Track improvement
roastbuddy streak  # (Coming soon) See your progress
```

## Configuration Options

```bash
# Customize behavior
roastbuddy config --set roast_intensity spicy   # More aggressive roasts
roastbuddy config --set use_copilot always      # Force AI usage
roastbuddy config --set auto_roast_on_commit true  # Auto-roast (coming soon)
```

## Integration with Your Workflow

### Option 1: Manual (Current)
```bash
# You decide when to get feedback
git commit -m "message"
roastbuddy roast  # Manual trigger
```

### Option 2: Git Hook (Coming Soon)
```bash
# Auto-roast after every commit
git commit -m "message"
# RoastBuddy automatically shows roast/praise
```

### Option 3: Alias for Quick Access
```bash
# Add to ~/.bashrc or ~/.zshrc
alias gr="roastbuddy roast"
alias gp="roastbuddy praise"
alias gs="roastbuddy status"

# Then just:
git commit -m "message"
gr  # Quick roast!
```

## Data Storage

All data stays local on your machine:

```
~/.roastbuddy/
├── config.yaml         # Your preferences
└── roastbuddy.db      # SQLite database
    ├── commits        # Analyzed commits
    ├── interactions   # Roast/praise history
    ├── streaks        # Streak data (coming soon)
    └── achievements   # Milestones (coming soon)
```

**No data leaves your machine!** (except optional Copilot API calls)

## Requirements to Run

1. **Python 3.8+** - Language runtime
2. **Git repository** - Must be in a git repo
3. **Optional: GitHub Copilot CLI** - For AI-powered roasts
   - Install: `gh extension install github/gh-copilot`
   - Without it, uses built-in templates

## Performance

- **Fast execution**: <1 second for most commands
- **Lightweight**: ~2MB installed
- **No network calls**: Except optional Copilot
- **Minimal storage**: Database grows slowly (~1KB per commit)

## Cross-Platform Support

Works on:
- ✅ macOS
- ✅ Linux
- ✅ Windows (with Python and Git installed)

## Summary

**RoastBuddy runs as a CLI tool that:**
1. Analyzes your git commits
2. Generates witty feedback (roasts or praise)
3. Tracks your progress over time
4. Works completely offline (with templates)
5. Optionally uses AI (with Copilot)
6. Stores everything locally
7. Takes <1 second to run

**You use it by simply typing commands after your commits!**

```bash
git commit -m "your message"
roastbuddy roast      # Get feedback instantly!
```

It's like having a witty code reviewer looking over your shoulder! 🔥
