#!/bin/bash
# Upload RoastBuddy to PyPI

set -e

echo "🔥 Publishing RoastBuddy to PyPI"
echo "================================="
echo ""

# Check we're in the right directory
if [ ! -f "pyproject.toml" ]; then
    echo "❌ Error: Must run from roastbuddy directory"
    exit 1
fi

# Check dist exists
if [ ! -d "dist" ]; then
    echo "❌ Error: dist/ directory not found. Run 'python -m build' first"
    exit 1
fi

# Check files exist
if [ ! -f "dist/roastbuddy-0.1.0-py3-none-any.whl" ]; then
    echo "❌ Error: Wheel file not found. Run 'python -m build' first"
    exit 1
fi

echo "✅ Package files found:"
ls -lh dist/
echo ""

echo "📝 You will need:"
echo "   Username: __token__"
echo "   Password: <your PyPI API token>"
echo ""

read -p "Ready to upload? (y/n) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Upload cancelled."
    exit 0
fi

echo ""
echo "🚀 Uploading to PyPI..."
echo ""

# Upload
twine upload dist/*

echo ""
echo "🎉 SUCCESS!"
echo ""
echo "Your package is now live at:"
echo "👉 https://pypi.org/project/roastbuddy/"
echo ""
echo "Anyone can now install it with:"
echo "   pip install roastbuddy"
echo ""
echo "Test it yourself:"
echo "   pip install --upgrade roastbuddy"
echo "   roastbuddy --version"
echo ""
