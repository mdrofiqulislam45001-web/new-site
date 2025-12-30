#!/bin/bash
echo "GitHub Remote URL Fix Script"
echo ""
echo "Step 1: আপনার GitHub username খুঁজে বের করুন"
echo "   - https://github.com এ login করুন"
echo "   - Right top corner-এ profile picture-এ click করুন"
echo "   - Username দেখবেন"
echo ""
read -p "আপনার GitHub username দিন: " username
echo ""
echo "Step 2: Remote URL update করা হচ্ছে..."
git remote remove origin
git remote add origin "https://github.com/$username/master-traders.git"
echo ""
echo "✅ Remote URL updated!"
echo ""
echo "Step 3: Verify করুন:"
git remote -v
echo ""
echo "Step 4: এখন push করুন:"
echo "   git push -u origin main"
