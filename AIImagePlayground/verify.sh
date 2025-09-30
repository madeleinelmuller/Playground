#!/bin/bash

# AI Image Playground - Verification Script

echo "🔍 AI Image Playground - Code Verification"
echo "=========================================="
echo ""

cd "$(dirname "$0")"

echo "📁 Counting Files..."
SWIFT_FILES=$(find AIImagePlayground -name "*.swift" 2>/dev/null | wc -l | tr -d ' ')
PLIST_FILES=$(find AIImagePlayground -name "*.plist" 2>/dev/null | wc -l | tr -d ' ')
JSON_FILES=$(find AIImagePlayground -name "Contents.json" 2>/dev/null | wc -l | tr -d ' ')

echo "   Swift files: $SWIFT_FILES (expected: 17)"
echo "   Plist files: $PLIST_FILES (expected: 1)"
echo "   JSON files: $JSON_FILES (expected: 2)"
echo ""

echo "✅ File Structure:"
echo "   AIImagePlaygroundApp.swift: $([ -f 'AIImagePlayground/AIImagePlaygroundApp.swift' ] && echo '✅' || echo '❌')"
echo "   Info.plist: $([ -f 'AIImagePlayground/Info.plist' ] && echo '✅' || echo '❌')"
echo ""

echo "✅ Models (3 files):"
echo "   ImageModel.swift: $([ -f 'AIImagePlayground/Models/ImageModel.swift' ] && echo '✅' || echo '❌')"
echo "   GenerationRequest.swift: $([ -f 'AIImagePlayground/Models/GenerationRequest.swift' ] && echo '✅' || echo '❌')"
echo "   ModelConfiguration.swift: $([ -f 'AIImagePlayground/Models/ModelConfiguration.swift' ] && echo '✅' || echo '❌')"
echo ""

echo "✅ Services (3 files):"
echo "   CoreMLModelManager.swift: $([ -f 'AIImagePlayground/Services/CoreMLModelManager.swift' ] && echo '✅' || echo '❌')"
echo "   ImageGenerationService.swift: $([ -f 'AIImagePlayground/Services/ImageGenerationService.swift' ] && echo '✅' || echo '❌')"
echo "   APIService.swift: $([ -f 'AIImagePlayground/Services/APIService.swift' ] && echo '✅' || echo '❌')"
echo ""

echo "✅ Views (6 files):"
echo "   ContentView.swift: $([ -f 'AIImagePlayground/Views/ContentView.swift' ] && echo '✅' || echo '❌')"
echo "   PlaygroundView.swift: $([ -f 'AIImagePlayground/Views/PlaygroundView.swift' ] && echo '✅' || echo '❌')"
echo "   APIView.swift: $([ -f 'AIImagePlayground/Views/APIView.swift' ] && echo '✅' || echo '❌')"
echo "   ModelSelectorView.swift: $([ -f 'AIImagePlayground/Views/ModelSelectorView.swift' ] && echo '✅' || echo '❌')"
echo "   GeneratedImageView.swift: $([ -f 'AIImagePlayground/Views/GeneratedImageView.swift' ] && echo '✅' || echo '❌')"
echo "   SettingsView.swift: $([ -f 'AIImagePlayground/Views/SettingsView.swift' ] && echo '✅' || echo '❌')"
echo ""

echo "✅ ViewModels (2 files):"
echo "   PlaygroundViewModel.swift: $([ -f 'AIImagePlayground/ViewModels/PlaygroundViewModel.swift' ] && echo '✅' || echo '❌')"
echo "   APIViewModel.swift: $([ -f 'AIImagePlayground/ViewModels/APIViewModel.swift' ] && echo '✅' || echo '❌')"
echo ""

echo "✅ Utilities (2 files):"
echo "   MetalAccelerator.swift: $([ -f 'AIImagePlayground/Utilities/MetalAccelerator.swift' ] && echo '✅' || echo '❌')"
echo "   Extensions.swift: $([ -f 'AIImagePlayground/Utilities/Extensions.swift' ] && echo '✅' || echo '❌')"
echo ""

echo "=========================================="
if [ "$SWIFT_FILES" -eq 17 ]; then
    echo "✅ SUCCESS: All files are present!"
    echo ""
    echo "📖 Next Steps:"
    echo "   1. Open Xcode"
    echo "   2. Create new macOS App project named 'AIImagePlayground'"
    echo "   3. Save it in this directory (merge with existing)"
    echo "   4. Build and run (⌘+R)"
    echo ""
    echo "📚 For detailed instructions, see: SETUP_INSTRUCTIONS.md"
else
    echo "❌ WARNING: File count mismatch!"
    echo "   Expected 17 Swift files, found $SWIFT_FILES"
fi
echo ""
