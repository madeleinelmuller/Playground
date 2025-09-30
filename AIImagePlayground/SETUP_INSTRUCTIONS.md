# AI Image Playground - Setup Instructions

## ✅ Pre-Setup Checklist

Your source code is complete and ready! All files have been created in the correct structure:

```
✓ 18 Swift source files
✓ 1 Info.plist configuration
✓ 1 Assets catalog
✓ All imports and dependencies verified
```

## 🚀 Step-by-Step Xcode Setup

### 1. Create New Xcode Project (5 minutes)

1. **Open Xcode** (version 15.0 or later)

2. **File → New → Project**

3. **Choose template**: 
   - Platform: **macOS**
   - Template: **App**
   - Click **Next**

4. **Configure project**:
   - **Product Name**: `AIImagePlayground`
   - **Team**: Select your team (or "None")
   - **Organization Identifier**: `com.yourname` or your preference
   - **Bundle Identifier**: (will auto-generate)
   - **Interface**: **SwiftUI**
   - **Language**: **Swift**
   - **Use Core Data**: ❌ (unchecked)
   - **Include Tests**: ✅ (optional)
   - Click **Next**

5. **Save location**:
   - Navigate to `/Users/maddie/Desktop/Playground/`
   - **IMPORTANT**: Name it `AIImagePlayground` (same as existing folder)
   - Xcode will ask: "A folder with the same name already exists. Would you like to merge?"
   - Click **Merge**
   - Click **Create**

### 2. Configure Project Files (2 minutes)

1. **In the Project Navigator** (left sidebar):
   - You should now see the `AIImagePlayground` folder
   - All your source files should be visible

2. **If files are missing**:
   - Delete the default `ContentView.swift` and `AIImagePlaygroundApp.swift`
   - Right-click on `AIImagePlayground` folder → **Add Files to "AIImagePlayground"...**
   - Navigate to the `AIImagePlayground` folder
   - Select ALL folders (Models, Services, Views, ViewModels, Utilities)
   - **IMPORTANT**: Uncheck "Copy items if needed"
   - Select "Create groups"
   - Ensure the AIImagePlayground target is checked
   - Click **Add**

### 3. Configure Build Settings (3 minutes)

#### A. General Settings

1. Click on the **project** in Project Navigator (top blue icon)
2. Select the **AIImagePlayground target**
3. Go to **General** tab:
   - **Minimum Deployments**: Set to **macOS 13.0**
   - **Supported Destinations**: macOS only

#### B. Signing & Capabilities

1. Go to **Signing & Capabilities** tab
2. **Enable Automatic Signing** (or configure manual signing)
3. Click **+ Capability** button:

   **Add: App Sandbox**
   - Under "Network":
     - ✅ **Outgoing Connections (Client)**
     - ✅ **Incoming Connections (Server)**
   - Under "File Access":
     - ✅ **User Selected File** → **Read/Write**

   **Add: Hardened Runtime**
   - (No additional configuration needed)

#### C. Build Settings

1. Go to **Build Settings** tab
2. Search for **"Swift Language Version"**
   - Set to **Swift 5** (should be default)
3. Search for **"macOS Deployment Target"**
   - Ensure it's **13.0** or later

### 4. Verify File Structure (1 minute)

In Xcode's Project Navigator, you should see:

```
AIImagePlayground (folder)
├── AIImagePlaygroundApp.swift
├── Assets.xcassets
│   └── AppIcon
├── Models
│   ├── GenerationRequest.swift
│   ├── ImageModel.swift
│   └── ModelConfiguration.swift
├── Services
│   ├── APIService.swift
│   ├── CoreMLModelManager.swift
│   └── ImageGenerationService.swift
├── Utilities
│   ├── Extensions.swift
│   └── MetalAccelerator.swift
├── ViewModels
│   ├── APIViewModel.swift
│   └── PlaygroundViewModel.swift
├── Views
│   ├── APIView.swift
│   ├── ContentView.swift
│   ├── GeneratedImageView.swift
│   ├── ModelSelectorView.swift
│   ├── PlaygroundView.swift
│   └── SettingsView.swift
└── Info.plist
```

### 5. Build and Run! (1 minute)

1. Select **My Mac** as the run destination (top left, next to the play button)
2. Click the **Play button** (▶️) or press **⌘+R**
3. Wait for the build to complete
4. **The app should launch!** 🎉

## 🎯 Expected Result

When the app launches, you should see:

- **Sidebar on the left** with:
  - "AI Image Playground" header
  - "Playground" and "API Server" tabs
  - "Models" section (empty initially)
  - "Import Model" button at the bottom

- **Main content area** showing:
  - Playground view with prompt input
  - Parameter controls (Steps, Guidance Scale, Strength, Seed)
  - Generate button
  - Empty canvas for generated images

## 🐛 Troubleshooting

### Build Errors

**Error: "Cannot find type 'X' in scope"**
- Solution: Make sure all files are added to the Xcode project
- Check that all files have the correct target membership

**Error: "Module 'X' not found"**
- Solution: All required frameworks are part of macOS SDK
- Ensure deployment target is macOS 13.0+

**Error: Signing issues**
- Solution: Go to Signing & Capabilities → Enable "Automatically manage signing"

### Runtime Issues

**App crashes on launch**
- Check Console for error messages (Window → Console)
- Verify Info.plist is included in the project

**Can't import models**
- Ensure App Sandbox is configured with file access permissions
- Check that Hardened Runtime is enabled

### Files Not Showing in Xcode

1. Close Xcode
2. Delete `DerivedData` folder:
   ```bash
   rm -rf ~/Library/Developer/Xcode/DerivedData/AIImagePlayground-*
   ```
3. Re-open the project

## ✨ Next Steps

Once the app is running successfully:

1. **Import a CoreML Model**:
   - Click "Import Model" or press ⌘+I
   - Select a `.mlmodelc` or `.mlpackage` file
   - The model will appear in the sidebar

2. **Generate Your First Image**:
   - Select the model
   - Enter a prompt
   - Click "Generate" or press ⌘+G

3. **Try the API Server**:
   - Switch to "API Server" tab
   - Click "Start Server"
   - Use the provided cURL examples

## 📝 Quick Reference

### Keyboard Shortcuts
- **⌘+G**: Generate image
- **⌘+I**: Import model
- **⌘+,**: Open settings
- **⌘+Q**: Quit app

### File Locations
- **Models**: `~/Library/Application Support/AIImagePlayground/Models/`
- **Preferences**: UserDefaults (automatic)

### Supported Model Formats
- `.mlmodel` (uncompiled)
- `.mlmodelc` (compiled)
- `.mlpackage` (bundled)

## 🎉 Success!

If you see the app running with no errors, congratulations! Your AI Image Playground is ready to use.

**Enjoy creating amazing AI-generated images!** ✨

---

Need help? Check the main README.md for detailed usage instructions and troubleshooting tips.
