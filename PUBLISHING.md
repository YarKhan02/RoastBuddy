# 📦 Publishing RoastBuddy to PyPI

Complete guide to making RoastBuddy installable via `pip install roastbuddy`

## Prerequisites

1. **Python 3.8+** installed
2. **PyPI Account** - Register at https://pypi.org/account/register/
3. **TestPyPI Account** (optional, for testing) - https://test.pypi.org/account/register/
4. **Latest pip, build, and twine**:
   ```bash
   pip install --upgrade pip build twine
   ```

## Current Package Structure ✅

Good news! Your package is **already properly structured** for PyPI:

```
roastbuddy/
├── pyproject.toml       ✅ Package metadata and dependencies
├── README.md            ✅ Package description
├── LICENSE              ✅ MIT License
├── src/
│   └── roastbuddy/      ✅ Source code in src layout
│       ├── __init__.py  ✅ Version info
│       ├── cli.py       ✅ Entry point defined
│       └── ...
├── tests/               ✅ Test suite
└── requirements.txt     ✅ Dependencies listed
```

## Step-by-Step Publishing Process

### Step 1: Verify Package Metadata

Check `pyproject.toml` has all required fields:

```toml
[project]
name = "roastbuddy"                    # ✅ Must be unique on PyPI
version = "0.1.0"                      # ✅ Semantic versioning
description = "..."                    # ✅ Short description
readme = "README.md"                   # ✅ Long description
requires-python = ">=3.8"              # ✅ Python version
license = {text = "MIT"}               # ✅ License
authors = [{name = "Your Name"}]       # ⚠️ Update this!

[project.scripts]
roastbuddy = "roastbuddy.cli:main"    # ✅ CLI entry point
```

### Step 2: Update Package Information

Edit `pyproject.toml` with your details:

```bash
# Update these fields:
[project]
authors = [
    {name = "Your Name", email = "you@example.com"}
]

[project.urls]
Homepage = "https://github.com/YOURUSERNAME/roastbuddy"
Repository = "https://github.com/YOURUSERNAME/roastbuddy"
Issues = "https://github.com/YOURUSERNAME/roastbuddy/issues"
```

### Step 3: Clean Previous Builds

```bash
cd /Users/yarkhan/Tech/Buddy/roastbuddy

# Remove old build artifacts
rm -rf dist/ build/ *.egg-info src/*.egg-info
```

### Step 4: Build the Package

```bash
# Build source distribution and wheel
python -m build

# This creates:
# dist/roastbuddy-0.1.0.tar.gz        (source distribution)
# dist/roastbuddy-0.1.0-py3-none-any.whl  (wheel)
```

### Step 5: Test Package Locally

Before publishing, test the package:

```bash
# Install from local build
pip install dist/roastbuddy-0.1.0-py3-none-any.whl

# Test it works
roastbuddy --version
roastbuddy --help

# Uninstall after testing
pip uninstall roastbuddy
```

### Step 6: Test on TestPyPI (Recommended)

Test uploading to TestPyPI first (a staging environment):

```bash
# Upload to TestPyPI
python -m twine upload --repository testpypi dist/*

# You'll be prompted for:
# Username: __token__
# Password: your-testpypi-token (get from https://test.pypi.org/manage/account/token/)

# Install from TestPyPI to verify
pip install --index-url https://test.pypi.org/simple/ roastbuddy

# Test it
roastbuddy --version
```

### Step 7: Publish to PyPI

Once everything works on TestPyPI:

```bash
# Upload to real PyPI
python -m twine upload dist/*

# You'll be prompted for:
# Username: __token__
# Password: your-pypi-token (get from https://pypi.org/manage/account/token/)
```

### Step 8: Verify Publication

```bash
# Wait a minute for PyPI to process

# Install from PyPI
pip install roastbuddy

# Test it works!
roastbuddy --version
roastbuddy --help
```

## Getting PyPI API Tokens

### For PyPI (Production):

1. Go to https://pypi.org/manage/account/token/
2. Click "Add API token"
3. Give it a name: "roastbuddy-upload"
4. Scope: Select "Entire account" (or specific project after first upload)
5. Copy the token (starts with `pypi-...`)
6. Save it securely!

### For TestPyPI (Testing):

1. Go to https://test.pypi.org/manage/account/token/
2. Follow same steps as above

## Store Credentials Securely

Create `~/.pypirc` to avoid entering tokens every time:

```ini
[distutils]
index-servers =
    pypi
    testpypi

[pypi]
username = __token__
password = pypi-YOUR-PRODUCTION-TOKEN-HERE

[testpypi]
repository = https://test.pypi.org/legacy/
username = __token__
password = pypi-YOUR-TEST-TOKEN-HERE
```

```bash
# Secure the file
chmod 600 ~/.pypirc
```

Then upload with:
```bash
twine upload dist/*  # Automatically uses pypi credentials
twine upload --repository testpypi dist/*  # For TestPyPI
```

## Automating with GitHub Actions (Optional)

Create `.github/workflows/publish.yml`:

```yaml
name: Publish to PyPI

on:
  release:
    types: [published]

jobs:
  publish:
    runs-on: ubuntu-latest
    steps:
    - uses: actions/checkout@v3
    
    - name: Set up Python
      uses: actions/setup-python@v4
      with:
        python-version: '3.x'
    
    - name: Install dependencies
      run: |
        python -m pip install --upgrade pip
        pip install build twine
    
    - name: Build package
      run: python -m build
    
    - name: Publish to PyPI
      env:
        TWINE_USERNAME: __token__
        TWINE_PASSWORD: ${{ secrets.PYPI_API_TOKEN }}
      run: twine upload dist/*
```

Add your PyPI token to GitHub Secrets:
1. Go to your repo → Settings → Secrets → Actions
2. Add new secret: `PYPI_API_TOKEN`
3. Paste your PyPI token

## Updating to New Versions

When you want to release a new version:

```bash
# 1. Update version in pyproject.toml
[project]
version = "0.2.0"  # Increment version

# 2. Update version in src/roastbuddy/__init__.py
__version__ = "0.2.0"

# 3. Create a git tag
git tag -a v0.2.0 -m "Release version 0.2.0"
git push origin v0.2.0

# 4. Rebuild and upload
rm -rf dist/
python -m build
twine upload dist/*
```

## Version Numbering (Semantic Versioning)

- **0.1.0** - Initial release (what we have now)
- **0.1.1** - Bug fix
- **0.2.0** - New features (minor update)
- **1.0.0** - Major release (stable, ready for production)

## Checklist Before Publishing

- [ ] All tests pass: `pytest`
- [ ] README.md is comprehensive
- [ ] LICENSE file included
- [ ] Version updated in `pyproject.toml` and `__init__.py`
- [ ] Dependencies listed correctly
- [ ] Entry points work: `roastbuddy --help`
- [ ] Package name "roastbuddy" is available on PyPI
- [ ] Author information updated
- [ ] GitHub repo URL updated (if using GitHub)
- [ ] Test on TestPyPI first
- [ ] Git repository is clean and committed

## Quick Reference Commands

```bash
# Clean build
rm -rf dist/ build/ *.egg-info

# Build package
python -m build

# Upload to TestPyPI (test first!)
twine upload --repository testpypi dist/*

# Upload to PyPI (production)
twine upload dist/*

# Install from PyPI
pip install roastbuddy

# Install from TestPyPI
pip install --index-url https://test.pypi.org/simple/ roastbuddy
```

## Troubleshooting

### Error: Package name already exists
- Choose a different name in `pyproject.toml`
- Check availability: https://pypi.org/project/roastbuddy/

### Error: Invalid credentials
- Regenerate API token
- Check `~/.pypirc` format
- Use username: `__token__` (exactly like that)

### Error: File already exists
- You can't re-upload the same version
- Increment version number and rebuild

### Error: Build fails
```bash
# Check for syntax errors
python -m py_compile src/roastbuddy/*.py

# Reinstall build tools
pip install --upgrade build setuptools wheel
```

## After Publishing

1. **Update README badge**:
   ```markdown
   ![PyPI](https://img.shields.io/pypi/v/roastbuddy)
   ```

2. **Announce it**:
   - Twitter/X
   - Reddit r/Python
   - Dev.to
   - Hacker News

3. **Monitor**:
   - PyPI stats: https://pypistats.org/packages/roastbuddy
   - GitHub issues
   - User feedback

## Complete First-Time Publishing Script

```bash
#!/bin/bash
# publish.sh - Complete first-time publishing script

set -e  # Exit on error

echo "🔥 Publishing RoastBuddy to PyPI"
echo "================================"

# 1. Clean
echo "Cleaning old builds..."
rm -rf dist/ build/ *.egg-info src/*.egg-info

# 2. Run tests
echo "Running tests..."
pytest

# 3. Build
echo "Building package..."
python -m build

# 4. Test on TestPyPI
echo "Uploading to TestPyPI..."
twine upload --repository testpypi dist/*

echo ""
echo "✅ Test installation: pip install --index-url https://test.pypi.org/simple/ roastbuddy"
echo ""
read -p "Test passed? Upload to PyPI? (y/n) " -n 1 -r
echo

if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "Uploading to PyPI..."
    twine upload dist/*
    echo ""
    echo "🎉 Published! Install with: pip install roastbuddy"
else
    echo "Upload cancelled."
fi
```

Make it executable: `chmod +x publish.sh`

---

**You're now ready to publish RoastBuddy to PyPI! 🚀**

Once published, anyone can install it with:
```bash
pip install roastbuddy
```
