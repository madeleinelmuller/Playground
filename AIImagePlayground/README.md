# AI Image Playground

A production-ready macOS application for running custom AI image models with full Apple Silicon optimization. Built with SwiftUI, CoreML, and Metal.

![Platform](https://img.shields.io/badge/platform-macOS%2013.0%2B-blue)
![Swift](https://img.shields.io/badge/Swift-5.9-orange)
![License](https://img.shields.io/badge/license-MIT-green)

## ✨ Features

### 🎨 Playground Mode
- **Interactive Image Generation** - Easy-to-use interface for creating images
- **Real-time Parameter Adjustment** - Fine-tune generation settings on the fly
- **Image-to-Image Support** - Use input images for guided generation
- **Zoom & Pan** - Inspect generated images with smooth controls
- **Quick Export** - Save or copy images with one click

### 🌐 API Server Mode
- **Built-in REST API** - Expose models via HTTP endpoints
- **Standard JSON API** - Easy integration with external applications
- **Optional Authentication** - Secure your API with API keys
- **Ready-to-use Examples** - cURL examples included

### ⚡ Apple Silicon Optimization
- **CoreML Integration** - Native model inference
- **Metal Acceleration** - GPU-accelerated computation
- **Neural Engine** - Leverage Apple's dedicated AI hardware
- **Low Precision Mode** - Faster generation with minimal quality loss
- **Efficient Memory Management** - Optimized for performance

### 🎯 User Experience
- **Modern SwiftUI Interface** - Beautiful, native macOS design
- **Dark Mode Support** - Automatically adapts to system appearance
- **Keyboard Shortcuts** - Boost your productivity
- **Persistent Settings** - Your preferences are saved automatically

## 📋 Requirements

- **macOS 13.0 (Ventura) or later**
- **Xcode 15.0 or later**
- **Apple Silicon Mac (M1/M2/M3)** - Recommended for best performance
- **CoreML models (.mlmodelc or .mlpackage format)**

## 🚀 Quick Start

### 1. Create Xcode Project

1. Open **Xcode**
2. Go to **File → New → Project**
3. Select **macOS → App**
4. Configure your project:
   - **Product Name**: `AIImagePlayground`
   - **Interface**: `SwiftUI`
   - **Language**: `Swift`
   - **Minimum macOS**: `13.0`
5. Save to your desired location

### 2. Add Source Files

Copy all the files from the `AIImagePlayground` folder into your Xcode project:

```
AIImagePlayground/
├── AIImagePlaygroundApp.swift        (Main app entry point)
├── Info.plist
├── Assets.xcassets/
├── Models/
│   ├── ImageModel.swift
│   ├── GenerationRequest.swift
│   └── ModelConfiguration.swift
├── Services/
│   ├── CoreMLModelManager.swift
│   ├── ImageGenerationService.swift
│   └── APIService.swift
├── Views/
│   ├── ContentView.swift
│   ├── PlaygroundView.swift
│   ├── APIView.swift
│   ├── ModelSelectorView.swift
│   ├── GeneratedImageView.swift
│   └── SettingsView.swift
├── ViewModels/
│   ├── PlaygroundViewModel.swift
│   └── APIViewModel.swift
└── Utilities/
    ├── MetalAccelerator.swift
    └── Extensions.swift
```

**Drag and drop** these files into your Xcode project navigator, making sure to:
- ✅ Check "Copy items if needed"
- ✅ Select "Create groups"
- ✅ Add to the AIImagePlayground target

### 3. Configure Build Settings

In your Xcode project settings:

1. Select your target → **Signing & Capabilities**
2. Choose your development team
3. Click **+ Capability** and add:
   - **App Sandbox**
     - Enable: ✅ Outgoing Connections (Client)
     - Enable: ✅ Incoming Connections (Server)
     - Enable: ✅ User Selected File (Read/Write)
   - **Hardened Runtime**
     - Enable: ✅ Allow Unsigned Executable Memory (for CoreML)

4. Go to **Build Settings** and set:
   - **Deployment Target**: macOS 13.0
   - **Swift Language Version**: Swift 5

### 4. Build and Run

Press **⌘R** or click the **Play** button to build and run the app!

## 📖 Usage Guide

### Importing Your First Model

1. Launch the app
2. Click **Import Model** in the sidebar (or press `⌘I`)
3. Select a CoreML model file (`.mlmodelc` or `.mlpackage`)
4. The model will be copied to your app's storage and appear in the models list

### Generating Images

1. **Select a Model** - Click on a model in the sidebar
2. **Enter a Prompt** - Describe what you want to generate
3. **(Optional) Add Input Image** - For image-to-image generation
4. **Adjust Parameters**:
   - **Steps**: More steps = higher quality (slower)
   - **Guidance Scale**: How closely to follow the prompt
   - **Strength**: How much to transform the input image
   - **Seed**: For reproducible results
5. Click **Generate** or press `⌘G`
6. **View & Export** - Zoom, pan, save, or copy your image

### Using the API Server

1. Switch to **API Server** tab
2. Configure:
   - **Port**: Default is 8080
   - **Authentication**: Optional API key protection
3. Click **Start Server**
4. Use the provided cURL examples or integrate with your own apps

#### API Endpoints

- **POST /generate** - Generate an image
  ```bash
  curl -X POST http://localhost:8080/generate \
    -H "Content-Type: application/json" \
    -d '{
      "prompt": "A beautiful sunset",
      "steps": 20,
      "guidance_scale": 7.5,
      "seed": 42
    }'
  ```

- **GET /models** - List available models
- **GET /health** - Health check

### Settings

Access via **AIImagePlayground → Settings** or `⌘,`

- **Performance Tab**:
  - Choose compute units (All/Neural Engine+CPU/GPU+CPU/CPU Only)
  - Enable/disable low precision GPU mode
  
- **General Tab**:
  - Set default generation parameters
  - View app version info

## 🎨 Keyboard Shortcuts

- `⌘I` - Import Model
- `⌘G` - Generate Image
- `⌘,` - Open Settings
- `⌘S` - Save Image
- `⌘C` - Copy Image

## 🏗️ Architecture

### Models
Data structures representing images, requests, and configurations

### Services
- **CoreMLModelManager**: Model loading and caching
- **ImageGenerationService**: Image generation pipeline
- **APIService**: HTTP server for API mode

### Views
SwiftUI views for the user interface

### ViewModels
Observable objects managing view state and business logic

### Utilities
- **MetalAccelerator**: Metal performance shaders integration
- **Extensions**: Helper methods for image processing

## 🔧 Technical Details

### Apple Silicon Optimizations

1. **CoreML with Metal**
   - Models run directly on GPU/Neural Engine
   - Zero-copy memory operations where possible
   - Automatic compute unit selection

2. **Low Precision Accumulation**
   - FP16 operations on GPU for 2x speed boost
   - Minimal quality impact

3. **Metal Performance Shaders**
   - Hardware-accelerated image processing
   - Efficient pixel buffer operations

4. **Async/Await**
   - Modern Swift concurrency
   - Smooth UI during generation

### Performance Tips

- **Use .mlmodelc format** - Pre-compiled models load faster
- **Enable "All" compute units** - Let CoreML choose the best hardware
- **Use consistent image sizes** - Reduces reallocation overhead
- **Cache models** - Models are automatically cached after first load

## 🐛 Troubleshooting

### Model Won't Load
- Ensure the model is in `.mlmodelc` or `.mlpackage` format
- Check that the model is compatible with your macOS version
- Verify the model has valid input/output specifications

### Generation Fails
- Check that your prompt isn't empty (for text-to-image models)
- Ensure input image is provided (for image-to-image models)
- Try reducing the number of steps or image size

### Slow Performance
- Enable low precision mode in Settings
- Close other heavy applications
- Ensure your Mac isn't thermal throttling

## 📦 Distribution

To distribute your app:

1. **Archive** your app: Product → Archive
2. **Export** with Developer ID: Distribute App → Developer ID
3. **Notarize** with Apple (required for distribution)
4. Share the resulting `.app` bundle

## 🤝 Contributing

This is a complete, ready-to-use application. Feel free to:
- Add support for more model types
- Implement batch processing
- Add more API endpoints
- Enhance the UI with additional features

## 📄 License

MIT License - Feel free to use this code in your projects!

## 🙏 Acknowledgments

- Built with SwiftUI and CoreML
- Optimized for Apple Silicon
- Designed for macOS 13.0+

---

**Ready to generate amazing images!** 🎨✨

For questions or issues, please consult the code comments or Apple's CoreML documentation.
