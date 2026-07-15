# Codeframe

**Codeframe** is a lightweight scaffold for spinning up **pure-code macOS Xcode apps** in seconds — no Storyboard, no SwiftUI, no Interface Builder.

It ships a ready-to-clone **AppKit** template (`main.swift` entry + programmatic UI) and a `build_app` CLI that rewrites product name, organization identifier, bundle IDs, and paths for you.

---

## Why Codeframe

Xcode’s default macOS app templates still lean on Storyboard / SwiftUI. If you prefer writing UI entirely in code, you usually:

1. Create a project  
2. Delete Storyboard  
3. Wire `main` / `AppDelegate` / window yourself  
4. Fix Info.plist and schemes  

**Codeframe skips that ritual.** One command (or a short Q&A) produces a clean, compile-ready pure-code project.

---

## Features

- **Pure code** — AppKit only; entry from `main.swift`
- **Fast create** — interactive wizard or named CLI flags
- **Sensible defaults** — main menu, window, unit / UI test targets
- **Safe rename** — product name, module name, bundle ID, folder structure
- **Smoke build** — optional `xcodebuild` check after generation

---

## Layout

```
Codeframe/
├── build_app                 # scaffold CLI
├── templates/
│   └── pure-appkit/          # pure-code AppKit template
└── README.md
```

---

## Create a project

```bash
cd "/path/to/Codeframe"
```

### Interactive mode (recommended for first use)

```bash
./build_app
```

Runs a Q&A wizard:

1. Product Name  
2. Organization Identifier  
3. Output directory  
4. Open in Xcode?  
5. Smoke build?  
6. git init?  
7. Delete `templates/` after create? (default: no)

Shows a summary → confirm → generates the app.  
Step 7 is for one-shot use: keep only the new project and drop the scaffold tree.

### Named parameters (recommended for scripts)

```bash
./build_app --name "Cool Tool" --org com.acme --no-open
./build_app -n MyApp -i com.example -o ~/Projects
./build_app --name MyApp --org com.example --git --no-open
./build_app -n MyApp -i com.example --delete-templates --no-open
```

| Flag | Meaning | Example |
|------|---------|---------|
| `-n`, `--name` | Product Name | `"Cool Tool"` |
| `-i`, `--org` | Organization Identifier | `com.acme` |
| `-o`, `--output` | Parent output directory | `~/Projects` |
| `--no-open` | Do not open Xcode | |
| `--no-build` | Skip xcodebuild check | |
| `--git` | `git init` after create | |
| `--delete-templates` | Remove `templates/` after success | |

### Legacy positional (still works)

```bash
./build_app "Cool Tool" com.acme --no-open
```

| Input | Example | Result |
|-------|---------|--------|
| Product Name | `MyApp` | Folder, target, scheme, window title |
| Organization Identifier | `com.example` | Bundle ID `com.example.MyApp` |

Generated layout:

```
MyApp/
├── MyApp.xcodeproj/
├── MyApp/
│   ├── main.swift
│   ├── AppDelegate.swift
│   ├── ViewController.swift
│   └── Assets.xcassets/
├── MyAppTests/
└── MyAppUITests/
```

---

## Template

Edit `templates/pure-appkit` to change what every new app starts with. Keep the internal product name tokens stable:

- Display / paths: `Xcode Code Template`
- Bundle segment: `Xcode-Code-Template`
- Swift module: `Xcode_Code_Template`
- Bundle ID: `me.codecode.Xcode-Code-Template`

`build_app` rewrites these when generating a project.

---

## Requirements

- macOS with Xcode + command-line tools (`xcodebuild`)
- `bash`, `rsync`, `perl`, `find`
