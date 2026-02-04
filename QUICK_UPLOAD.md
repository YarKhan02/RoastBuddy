# 🚀 Quick Upload Guide

## You're Here → Package on PyPI in 2 Minutes!

### Step 1: Navigate and Activate
```bash
cd /Users/yarkhan/Tech/Buddy/roastbuddy
source venv/bin/activate
```

### Step 2: Upload
```bash
twine upload dist/*
```

### Step 3: Enter Credentials
```
Username: __token__
Password: [paste your PyPI API token]
```

### Step 4: Success! 🎉
Visit: https://pypi.org/project/roastbuddy/

---

## Test Installation (After Upload)

Open a **new terminal** and run:

```bash
pip install roastbuddy
roastbuddy --version
roastbuddy --help
```

Try it in a project:
```bash
cd ~/my-project
roastbuddy init
git commit -m "test commit"
roastbuddy roast
```

---

## Troubleshooting

**Problem**: `403 Forbidden` error
- **Fix**: Double-check your API token
- **Fix**: Make sure username is `__token__` exactly

**Problem**: `400 Bad Request - File already exists`
- **Fix**: Version 0.1.0 already published
- **Fix**: Update version in pyproject.toml and rebuild

**Problem**: Can't find `dist/` folder
- **Fix**: Run `python -m build` first

---

## What Happens Next?

1. ✅ Upload completes (~10 seconds)
2. ✅ PyPI processes package (~1 minute)
3. ✅ Package page goes live
4. ✅ Anyone can `pip install roastbuddy`
5. 🎉 You're a published package author!

---

## Sharing Your Package

Once published, share it:

- **Twitter/X**: "Just published RoastBuddy 🔥 - a witty CLI tool for git commits! `pip install roastbuddy`"
- **Reddit**: Post to r/Python
- **Dev.to**: Write a launch post
- **LinkedIn**: Announce your new tool

Add badge to README:
```markdown
![PyPI](https://img.shields.io/pypi/v/roastbuddy)
![Downloads](https://img.shields.io/pypi/dm/roastbuddy)
```

---

## Updating Later

To publish version 0.2.0:

1. Update version in `pyproject.toml`: `version = "0.2.0"`
2. Update version in `src/roastbuddy/__init__.py`: `__version__ = "0.2.0"`
3. Rebuild: `rm -rf dist/ && python -m build`
4. Upload: `twine upload dist/*`

---

**Ready? Run those 2 commands and you're live!** 🚀
