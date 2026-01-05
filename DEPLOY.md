# Deploy WATEROLOGIES Presentation

## Quick Start (Requires Node.js)

### Step 1: Install Node.js (if not installed)
1. Download Node.js from: https://nodejs.org/
2. Install the LTS version (recommended)
3. Restart your terminal/PowerShell after installation

### Step 2: Install Dependencies
Open PowerShell in this folder and run:
```powershell
npm install
```

### Step 3: Start Development Server
```powershell
npm run dev
```

The presentation will open at `http://localhost:5173` (or another port if 5173 is busy)

## Navigation
- **Arrow Keys**: Navigate between slides
- **Space Bar**: Next slide
- **Mouse**: Click navigation buttons at the bottom
- **Click Dots**: Jump to any slide

## Build for Production
```powershell
npm run build
```

The built files will be in the `dist` folder, ready to deploy to any web server.


