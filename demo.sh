#!/bin/bash

# RoastBuddy Demo Script
# This script demonstrates RoastBuddy's features

echo "🔥 RoastBuddy Demo 🔥"
echo "====================="
echo ""

echo "1. Showing version..."
roastbuddy --version
echo ""

echo "2. Checking status..."
roastbuddy status
echo ""

echo "3. Getting a roast..."
roastbuddy roast
echo ""

echo "4. Getting some praise..."
roastbuddy praise
echo ""

echo "5. Viewing history..."
roastbuddy history
echo ""

echo "6. Checking configuration..."
roastbuddy config --show
echo ""

echo "🎉 Demo complete! Try it yourself:"
echo "  roastbuddy roast   - Get roasted!"
echo "  roastbuddy praise  - Get praised!"
echo "  roastbuddy status  - Check your stats"
