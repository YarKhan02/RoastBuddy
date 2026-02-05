# 🔧 Copilot CLI Setup & Troubleshooting

## Quick Check: Is Copilot Installed?

```bash
# Check if GitHub CLI is installed
which gh

# Check if Copilot extension is installed
gh copilot --version

# Check RoastBuddy's detection
roastbuddy status
```

Look for: `GitHub Copilot    ✅ Available`

---

## Installation (macOS)

### Prerequisites
- GitHub account
- GitHub Copilot subscription (Individual, Business, or Education)
- Homebrew installed

### Steps

```bash
# 1. Install GitHub CLI
brew install gh

# 2. Login to GitHub
gh auth login
# Follow prompts: GitHub.com → HTTPS → Yes → Web browser

# 3. Install Copilot extension
gh extension install github/gh-copilot

# 4. Verify
gh copilot --version
```

### Test with RoastBuddy

```bash
cd ~/your-git-project
roastbuddy status
```

Should show: `GitHub Copilot    ✅ Available`

---

## Troubleshooting

### Issue: "GitHub Copilot ❌ Not available"

**Check 1: Is GitHub CLI installed?**
```bash
which gh
# Should show: /opt/homebrew/bin/gh or similar
```

If not found:
```bash
brew install gh
```

**Check 2: Is Copilot extension installed?**
```bash
gh extension list
# Should show: gh copilot
```

If not listed:
```bash
gh extension install github/gh-copilot
```

**Check 3: Are you logged in?**
```bash
gh auth status
```

If not logged in:
```bash
gh auth login
```

**Check 4: Do you have Copilot subscription?**
- Visit: https://github.com/settings/copilot
- Verify you have an active subscription

---

### Issue: "gh: command not found"

GitHub CLI is not installed.

**Fix:**
```bash
brew install gh
gh auth login
gh extension install github/gh-copilot
```

---

### Issue: Copilot command errors

**Error:** `extension "copilot" not found`

**Fix:**
```bash
gh extension install github/gh-copilot
```

**Error:** `You don't have access to GitHub Copilot`

**Fix:** Subscribe at https://github.com/features/copilot

---

### Issue: RoastBuddy still shows "Not available"

**Solution 1: Restart your terminal**
```bash
# Close terminal and open a new one
# Then test again
roastbuddy status
```

**Solution 2: Verify Copilot works directly**
```bash
# Test Copilot CLI directly
gh copilot suggest "write a hello world in python"

# If this works, RoastBuddy should detect it
```

**Solution 3: Check PATH**
```bash
echo $PATH | grep homebrew
# Should include /opt/homebrew/bin or /usr/local/bin
```

---

## Using Templates Instead

Don't want to use Copilot? No problem!

RoastBuddy works perfectly with built-in templates:

```bash
# Disable Copilot checking
roastbuddy config --set use_copilot never

# Or keep it on "auto" and it will gracefully fall back
roastbuddy config --set use_copilot auto
```

You'll see: `💡 Using built-in roasts`

---

## Comparison

### With Templates (No Copilot)
- ⚡ Instant response
- 😄 40+ funny roasts and praises  
- 🎲 Randomized variety
- 💰 Completely free
- ✅ No subscription needed

### With Copilot CLI
- 🤖 AI-powered custom messages
- 🎯 Tailored to your specific commit
- 💡 More contextual insights
- ⏱️ Slightly slower (~1-2 sec)
- 💵 Requires Copilot subscription ($10/mo or free for students)

Both modes work excellently!

---

## Quick Reference

```bash
# Check Copilot status
gh copilot --version
gh auth status

# Update Copilot extension
gh extension upgrade copilot

# Test RoastBuddy
roastbuddy status

# Configure RoastBuddy
roastbuddy config --show
roastbuddy config --set use_copilot auto
```

---

## Still Need Help?

1. Check GitHub CLI docs: https://cli.github.com/
2. Check Copilot docs: https://docs.github.com/copilot
3. RoastBuddy GitHub issues: (your repo link)

Remember: RoastBuddy is designed to work great with OR without Copilot! 🔥
