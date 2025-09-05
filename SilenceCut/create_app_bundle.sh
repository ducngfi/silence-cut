#!/bin/bash

# SilenceCut App Bundle Creation Script
# This script creates a proper macOS .app bundle from the Swift build output

set -e

echo "🚀 Creating SilenceCut.app bundle..."

# Build in release mode
echo "📦 Building release version..."
swift build -c release

# Define paths
BUNDLE_DIR="SilenceCut.app"
CONTENTS_DIR="$BUNDLE_DIR/Contents"
MACOS_DIR="$CONTENTS_DIR/MacOS"
RESOURCES_DIR="$CONTENTS_DIR/Resources"
BUILD_DIR=".build/release"

# Clean up any existing bundle
rm -rf "$BUNDLE_DIR"

# Create app bundle structure
echo "📁 Creating app bundle structure..."
mkdir -p "$CONTENTS_DIR"
mkdir -p "$MACOS_DIR"
mkdir -p "$RESOURCES_DIR"

# Copy the executable
echo "📋 Copying executable..."
cp "$BUILD_DIR/SilenceCut" "$MACOS_DIR/"

# Copy Info.plist
echo "📄 Copying Info.plist..."
cp "Info.plist" "$CONTENTS_DIR/"

# Copy entitlements (for reference, not used in unsigned app)
if [ -f "SilenceCut.entitlements" ]; then
    echo "📋 Copying entitlements file..."
    cp "SilenceCut.entitlements" "$CONTENTS_DIR/"
fi

# Create PkgInfo file
echo "📝 Creating PkgInfo..."
echo -n "APPL????" > "$CONTENTS_DIR/PkgInfo"

# Copy any resources if they exist
if [ -d "Sources/SilenceCut/Resources" ]; then
    echo "🎨 Copying resources..."
    cp -r "Sources/SilenceCut/Resources/"* "$RESOURCES_DIR/" 2>/dev/null || true
fi

# Make the executable actually executable
chmod +x "$MACOS_DIR/SilenceCut"

# Create a simple app icon (placeholder)
echo "🎨 Creating app icon placeholder..."
cat > "$RESOURCES_DIR/AppIcon.icns.info" << EOF
# To add a proper app icon:
# 1. Create an AppIcon.icns file with your icon
# 2. Place it in this Resources directory
# 3. Remove this .info file
EOF

# Set bundle attributes
echo "⚙️ Setting bundle attributes..."
# Set the bundle bit
/usr/bin/SetFile -a B "$BUNDLE_DIR" 2>/dev/null || true

echo "✅ SilenceCut.app bundle created successfully!"
echo ""
echo "📂 Bundle location: $(pwd)/$BUNDLE_DIR"
echo "💡 You can now:"
echo "   • Double-click to launch: open $BUNDLE_DIR"
echo "   • Copy to Applications: cp -r $BUNDLE_DIR /Applications/"
echo "   • Install for current user: cp -r $BUNDLE_DIR ~/Applications/"
echo ""
echo "🧪 Testing the app bundle..."
open "$BUNDLE_DIR"