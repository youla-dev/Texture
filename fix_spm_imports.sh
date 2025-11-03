#!/bin/bash

# Script to fix SPM imports in Texture fork
# Based on PR #1928: https://github.com/TextureGroup/Texture/pull/1928
# Replaces <AsyncDisplayKit/Header.h> imports with local imports

SOURCE_DIR="Source"

echo "Fixing SPM imports in Texture..."
echo "Replacing <AsyncDisplayKit/Header.h> with local imports..."

# Find all files with AsyncDisplayKit imports
find "$SOURCE_DIR" -type f \( -name "*.h" -o -name "*.m" -o -name "*.mm" \) | while read file; do
    # Replace imports with AsyncDisplayKit prefix
    # Pattern: #import <AsyncDisplayKit/Header.h> -> #import "Header.h"
    # Pattern: #include <AsyncDisplayKit/Header.h> -> #include "Header.h"
    
    # First, handle files in subdirectories (Base/, Details/, Layout/, Private/, etc.)
    if [[ "$file" == *"/Base/"* ]] || [[ "$file" == *"/Details/"* ]] || [[ "$file" == *"/Layout/"* ]] || [[ "$file" == *"/Private/"* ]]; then
        # For files in subdirectories, use relative paths or just filename
        sed -i '' 's|#import <AsyncDisplayKit/\([^>]*\)>|#import "\1"|g' "$file"
        sed -i '' 's|#include <AsyncDisplayKit/\([^>]*\)>|#include "\1"|g' "$file"
    else
        # For files in root Source directory
        sed -i '' 's|#import <AsyncDisplayKit/\([^>]*\)>|#import "\1"|g' "$file"
        sed -i '' 's|#include <AsyncDisplayKit/\([^>]*\)>|#include "\1"|g' "$file"
    fi
done

echo "Done! Fixed imports for SPM compatibility."
echo "Note: You may need to manually adjust some imports that reference files in subdirectories."

