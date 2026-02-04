#!/bin/bash
# Quick script to build and test RoastBuddy package locally

set -e

echo "🔥 Building RoastBuddy Package"
echo "=============================="
echo ""

# Clean old builds
echo "1️⃣  Cleaning old builds..."
rm -rf dist/ build/ *.egg-info src/*.egg-info
echo "   ✅ Cleaned"
echo ""

# Build package
echo "2️⃣  Building package..."
python -m build
echo "   ✅ Built successfully"
echo ""

# Show what was created
echo "3️⃣  Created packages:"
ls -lh dist/
echo ""

# Test installation
echo "4️⃣  Testing installation..."
echo "   Creating test environment..."
rm -rf test-env
python3 -m venv test-env
source test-env/bin/activate

echo "   Installing package..."
pip install --quiet dist/roastbuddy-*.whl

echo "   Testing roastbuddy command..."
roastbuddy --version
roastbuddy --help | head -5

deactivate
rm -rf test-env

echo "   ✅ Installation test passed"
echo ""

echo "✅ Package is ready!"
echo ""
echo "📦 Distribution files:"
echo "   • dist/roastbuddy-0.1.0-py3-none-any.whl  (installable wheel)"
echo "   • dist/roastbuddy-0.1.0.tar.gz            (source distribution)"
echo ""
echo "📤 Next steps to publish:"
echo "   1. Get PyPI token: https://pypi.org/manage/account/token/"
echo "   2. Test on TestPyPI: twine upload --repository testpypi dist/*"
echo "   3. Publish to PyPI: twine upload dist/*"
echo ""
echo "🚀 Then anyone can: pip install roastbuddy"
