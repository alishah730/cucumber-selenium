#!/bin/bash

# Script to view Cucumber test reports
# Usage: ./view-reports.sh

REPORT_DIR="target/cucumber-reports/cucumber-html-reports"
MAIN_REPORT="$REPORT_DIR/overview-features.html"

echo "========================================="
echo "Cucumber Test Report Viewer"
echo "========================================="
echo ""

# Check if reports exist
if [ ! -f "$MAIN_REPORT" ]; then
    echo "❌ Reports not found!"
    echo ""
    echo "Please generate reports first by running:"
    echo "  mvn clean verify"
    echo ""
    exit 1
fi

echo "✅ Reports found!"
echo ""
echo "Available reports:"
echo "  1. Feature Overview (Main)"
echo "  2. Step Details"
echo "  3. Failures"
echo "  4. Tags"
echo ""

# Detect OS and open report
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    # Check if running in WSL
    if grep -qi microsoft /proc/version; then
        echo "Opening report in Windows browser (WSL detected)..."
        explorer.exe "$MAIN_REPORT"
    else
        echo "Opening report in default browser..."
        xdg-open "$MAIN_REPORT" 2>/dev/null || sensible-browser "$MAIN_REPORT" 2>/dev/null || echo "Please open: $MAIN_REPORT"
    fi
elif [[ "$OSTYPE" == "darwin"* ]]; then
    echo "Opening report in default browser (macOS)..."
    open "$MAIN_REPORT"
elif [[ "$OSTYPE" == "msys" || "$OSTYPE" == "cygwin" ]]; then
    echo "Opening report in default browser (Windows)..."
    start "$MAIN_REPORT"
else
    echo "Please open the following file in your browser:"
    echo "  $MAIN_REPORT"
fi

echo ""
echo "Report location: $REPORT_DIR"
echo ""
