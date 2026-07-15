//
//  main.swift
//  Xcode Code Template
//
//  Pure-code application entry point (no Storyboard / SwiftUI).
//

import Cocoa

let app = NSApplication.shared
let delegate = AppDelegate()
app.delegate = delegate
app.setActivationPolicy(.regular)
app.run()
