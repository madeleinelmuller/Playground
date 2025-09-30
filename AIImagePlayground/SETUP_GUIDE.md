# Complete Setup Guide - AI Image Playground

Follow these step-by-step instructions to create a working Xcode project from the provided source files.

## 📁 File Structure Overview

You have all the source files organized in this structure:
```
AIImagePlayground/
├── README.md (this documentation)
├── SETUP_GUIDE.md (setup instructions)
└── AIImagePlayground/
    ├── AIImagePlaygroundApp.swift
    ├── Info.plist
    ├── Assets.xcassets/
    ├── Models/
    ├── Services/
    ├── Views/
    ├── ViewModels/
    └── Utilities/
```

## 🎯 Step-by-Step Setup

### Step 1: Create New Xcode Project

1. **Launch Xcode** (make sure you have Xcode 15.0 or later)

2. **Create New Project**:
   - Click **File → New → Project** (or press `⌘⇧N`)
   - In the template chooser, select **macOS** at the top
   - Choose **App** template
   - Click **Next**

3. **Configure Project**:
   - **Product Name**: `AIImagePlayground`
   - **Team**: Select your Apple Developer team (or Personal Team)
   - **Organization Identifier**: `com.yourname` (or your preferred identifier)
   - **Bundle Identifier**: Will auto-generate as `com.yourname.AIImagePlayground`
   - **Interface**: Select **SwiftUI**
   - **Language**: Select **Swift**
   - **Storage**: Leave unchecked (we don't need Core Data)
   - **Include Tests**: Optional (not required for this project)
   - Click **Next**

4. **Save Project**:
   - Choose where to save (Desktop is fine for testing)
   - **Create Git repository**: Optional
   - Click **Create**

### Step 2: Remove Default Files

Xcode creates some default files we don't need:

1. In the **Project Navigator** (left sidebar), locate these files:
   - `ContentView.swift` (created by default)
   - `AIImagePlaygroundApp.swift` (default version)

2. **Select both files** and press **Delete** (or right-click → Delete)

3. In the dialog, choose **Move to Trash**

### Step 3: Add Source Files to Xcode

Now we'll add all the source files from the `AIImagePlayground` folder:

#### Method A: Drag & Drop (Recommended)

1. **Open Finder** and navigate to where you saved the source files

2. **Drag the entire `AIImagePlayground` folder** from Finder into Xcode's Project Navigator
   - Drop it onto your project name (at the top)

3. **In the dialog that appears**:
   - ✅ Check **"Copy items if needed"**
   - ✅ Select **"Create groups"** (not folder references)
   - ✅ Make sure **AIImagePlayground** target is checked
   - Click **Finish**

#### Method B: Add Files Manually (Alternative)

1. Right-click on your project name in the navigator
2. Choose **Add Files to "AIImagePlayground"...**
3. Navigate to your source files folder
4. Select the `AIImagePlayground` folder
5. Configure as above and click **Add**

### Step 4: Verify File Structure

Your Project Navigator should now look like this:

```
▼ AIImagePlayground
  ▼ AIImagePlayground
      AIImagePlaygroundApp.swift
      Info.plist
    ▼ Assets.xcassets
        AppIcon
        Contents.json
    ▼ Models
        ImageModel.swift
        GenerationRequest.swift
        ModelConfiguration.swift
    ▼ Services
        CoreMLModelManager.swift
        ImageGenerationService.swift
        APIService.swift
    ▼ Views
        ContentView.swift
        PlaygroundView.swift
        APIView.swift
        ModelSelectorView.swift
        GeneratedImageView.swift
        SettingsView.swift
    ▼ ViewModels
        PlaygroundViewModel.swift
        APIViewModel.swift
    ▼ Utilities
        MetalAccelerator.swift
        Extensions.swift
```

### Step 5: Configure Info.plist

1. Click on **Info.plist** in the Project Navigator

2. Xcode should show the property list editor

3. **Verify these keys exist** (they should be there from our Info.plist file):
   - `LSMinimumSystemVersion`: 13.0
   - `LSSupportsOpeningDocumentsInPlace`: YES
   - `UIFileSharingEnabled`: YES

### Step 6: Configure Build Settings

#### A. Set Deployment Target

1. Click on your **project name** at the top of the Project Navigator
2. Select the **AIImagePlayground target** (under TARGETS)
3. Go to the **General** tab
4. Under **Minimum Deployments**, set:
   - **macOS**: `13.0`

#### B. Configure Signing

1. Still in the **General** tab
2. Under **Signing & Capabilities**:
   - **Team**: Select your development team
   - **Signing Certificate**: Development (or "Sign to Run Locally")

#### C. Add Required Capabilities

1. Click the **+ Capability** button

2. Add **App Sandbox**:
   - In the list that appears, double-click **App Sandbox**
   - This adds the sandbox capability

3. **Configure App Sandbox**:
   - Under **Network**:
     - ✅ Check **Outgoing Connections (Client)**
     - ✅ Check **Incoming Connections (Server)**
   - Under **File Access**:
     - ✅ Check **User Selected File** → Read/Write

4. Add **Hardened Runtime**:
   - Click **+ Capability** again
   - Double-click **Hardened Runtime**
   - Under **Runtime Exceptions**:
     - ✅ Check **Allow Unsigned Executable Memory** (needed for CoreML)

### Step 7: Build the Project

1. **Select a destination**:
   - At the top of Xcode, next to the Play/Stop buttons
   - Click the destination dropdown
   - Select **My Mac** or **My Mac (Designed for iPad)**

2. **Build the project**:
   - Press `⌘B` or click **Product → Build**
   - Wait for the build to complete (should take 10-30 seconds)

3. **Check for errors**:
   - If there are no errors, you'll see "Build Succeeded" ✅
   - If there are errors, check the **Issue Navigator** (⌘4) for details

### Step 8: Run the Application

1. **Run the app**:
   - Press `⌘R` or click the **Play button** (▶️)
   - The app should launch in a new window

2. **You should see**:
   - A sidebar on the left with "AI Image Playground" header
   - "Playground" and "API Server" tabs
   - An "Import Model" button at the bottom
   - Main content area showing "No Models" message

**Congratulations! Your app is now running!** 🎉

## 🧪 Testing the Application

### Without a CoreML Model

Even without importing a model, you can:
- ✅ Navigate between Playground and API Server tabs
- ✅ Open Settings (⌘,) and adjust preferences
- ✅ See the UI and verify it's responsive

### With a CoreML Model

To fully test image generation:

1. **Get a CoreML Model**:
   - Download a pre-trained model from Apple's CoreML Model Gallery
   - Or convert your own model to CoreML format
   - Must be `.mlmodelc` or `.mlpackage` format

2. **Import the Model**:
   - Click **Import Model** or press `⌘I`
   - Select your model file
   - Wait for it to load (may take a few seconds)

3. **Generate an Image**:
   - Enter a prompt in the text field
   - Adjust parameters (steps, guidance scale, etc.)
   - Click **Generate** or press `⌘G`
   - View the generated image in the right panel

4. **Test API Mode**:
   - Switch to **API Server** tab
   - Click **Start Server**
   - Use the provided cURL examples to test

## 🐛 Common Issues & Solutions

### Issue: "Build Failed" with Swift errors

**Solution**: Make sure you:
- Deleted the default `ContentView.swift` and `AIImagePlaygroundApp.swift` files
- Added all source files to the target
- Set the deployment target to macOS 13.0+

### Issue: "Code signing failed"

**Solution**:
- Go to Signing & Capabilities
- Select a valid development team
- Or choose "Sign to Run Locally" if you don't have a paid developer account

### Issue: App crashes on launch

**Solution**:
- Check the Console in Xcode for error messages
- Verify all files were added correctly
- Try cleaning the build folder: `⌘⇧K` then rebuild

### Issue: Can't import models / File picker doesn't open

**Solution**:
- Make sure App Sandbox is enabled
- Check that "User Selected File" permissions are enabled
- Under File Access, enable Read/Write access

### Issue: Models won't load or generation fails

**Solution**:
- Ensure your model is in `.mlmodelc` or `.mlpackage` format
- Check that the model is compatible with your macOS version
- Verify "Allow Unsigned Executable Memory" is enabled in Hardened Runtime

## 📝 Next Steps

Once your app is running:

1. **Customize the App**:
   - Change the app icon in `Assets.xcassets/AppIcon.appiconset`
   - Modify colors and styles in the View files
   - Add your own features

2. **Prepare for Distribution**:
   - Archive your app: `Product → Archive`
   - Export for distribution
   - Notarize with Apple (for sharing outside App Store)

3. **Test with Real Models**:
   - Try different CoreML models
   - Test various generation parameters
   - Benchmark performance on your Mac

## 🎓 Learning Resources

- **SwiftUI**: [Apple's SwiftUI Tutorials](https://developer.apple.com/tutorials/swiftui)
- **CoreML**: [Core ML Documentation](https://developer.apple.com/documentation/coreml)
- **Metal**: [Metal Programming Guide](https://developer.apple.com/metal/)

## ✅ Verification Checklist

Before considering setup complete, verify:

- [ ] Project builds without errors
- [ ] App launches successfully
- [ ] Can navigate between Playground and API Server tabs
- [ ] Settings window opens (⌘,)
- [ ] Import Model button works (opens file picker)
- [ ] All UI elements are visible and styled correctly
- [ ] No console errors or warnings

---

**You're all set!** If you encounter any issues not covered here, check the code comments in the source files or consult Apple's documentation. Happy coding! 🚀
