//  Theme.swift — three appearance families (Analog, Swiss, Precision), each in dark and light.
import SwiftUI

/// The chosen appearance family. Every colour below reads it while a view is drawn, so switching re-renders the windows at once.
@Observable final class PaletteBox: @unchecked Sendable {
    static let shared = PaletteBox()
    var variant: Ink.Variant = .precision
    func color(_ keyPath: KeyPath<Ink.Palette, UInt32>) -> Color { _ = variant; return Color(nsColor: Ink.color(keyPath)) }
}

extension Notification.Name {
    /// Posted when the appearance family (Analog/Swiss/Precision) changes, so AppKit-drawn live views can repaint their cached layers.
    static let sawToneThemeChanged = Notification.Name("SawToneThemeChanged")
}

enum Theme {
    static var background: Color { PaletteBox.shared.color(\.background) }
    static var sidebar: Color { PaletteBox.shared.color(\.sidebar) }
    static var panel: Color { PaletteBox.shared.color(\.panel) }
    static var well: Color { PaletteBox.shared.color(\.well) }
    static var raised: Color { PaletteBox.shared.color(\.raised) }
    static var stroke: Color { PaletteBox.shared.color(\.stroke) }
    static var text: Color { PaletteBox.shared.color(\.text) }
    static var secondary: Color { PaletteBox.shared.color(\.secondary) }
    static var tertiary: Color { PaletteBox.shared.color(\.tertiary) }
    static var accent: Color { PaletteBox.shared.color(\.accent) }
    static var onAccent: Color { PaletteBox.shared.color(\.onAccent) }
    static var right: Color { PaletteBox.shared.color(\.right) }     // right channel and "before" traces
    static var headphones: Color { PaletteBox.shared.color(\.headphones) }     // the headphone correction in the graph
    static var ok: Color { PaletteBox.shared.color(\.ok) }
    static var danger: Color { PaletteBox.shared.color(\.danger) }
}

/// The same colours for AppKit and Core Animation. Resolve against the appearance and the chosen family, so AppKit-drawn meters follow a switch on their next draw.
enum Ink {
    enum Variant: String, Codable, CaseIterable {
        case analog, swiss, precision
        var name: String { switch self { case .analog: "Analog"; case .swiss: "Swiss"; case .precision: "Precision" } }
    }
    struct Palette {
        var background, sidebar, panel, well, raised, stroke, text, secondary, tertiary, accent, onAccent, right, headphones, ok, danger: UInt32
    }
    static var background: NSColor { color(\.background) }
    static var sidebar: NSColor { color(\.sidebar) }
    static var panel: NSColor { color(\.panel) }
    static var well: NSColor { color(\.well) }
    static var raised: NSColor { color(\.raised) }
    static var stroke: NSColor { color(\.stroke) }
    static var text: NSColor { color(\.text) }
    static var secondary: NSColor { color(\.secondary) }
    static var tertiary: NSColor { color(\.tertiary) }
    static var accent: NSColor { color(\.accent) }
    static var onAccent: NSColor { color(\.onAccent) }
    static var right: NSColor { color(\.right) }
    static var headphones: NSColor { color(\.headphones) }
    static var ok: NSColor { color(\.ok) }
    static var danger: NSColor { color(\.danger) }

    static func color(_ keyPath: KeyPath<Palette, UInt32>) -> NSColor {
        NSColor(name: nil) { appearance in
            let dark = appearance.bestMatch(from: [.darkAqua, .aqua]) == .darkAqua
            let pair = palettes[PaletteBox.shared.variant]!
            return c(dark ? pair.dark[keyPath: keyPath] : pair.light[keyPath: keyPath])
        }
    }
    private static func c(_ v: UInt32) -> NSColor { NSColor(srgbRed: CGFloat(v >> 16 & 255) / 255, green: CGFloat(v >> 8 & 255) / 255, blue: CGFloat(v & 255) / 255, alpha: 1) }

    private static let palettes: [Variant: (dark: Palette, light: Palette)] = [
        .analog: (
            dark: .init(background: 0x1A1611, sidebar: 0x201A14, panel: 0x262019, well: 0x171310, raised: 0x2F2820, stroke: 0x3E352A, text: 0xF3EAD8, secondary: 0xB7A98E, tertiary: 0x8D7E66, accent: 0xE8A33D, onAccent: 0x241A0C, right: 0x8FA383, headphones: 0xEFE3C8, ok: 0x8FB573, danger: 0xD96C4A),
            light: .init(background: 0xECE4D4, sidebar: 0xE2D8C2, panel: 0xF8F2E6, well: 0xDFD3B8, raised: 0xFFFFFF, stroke: 0xC7B695, text: 0x2B2115, secondary: 0x6F5F48, tertiary: 0x9A8A6E, accent: 0xB5791C, onAccent: 0xFFF6E0, right: 0x66785A, headphones: 0x6E5518, ok: 0x4E7A3A, danger: 0xB44A2A)),
        .swiss: (
            dark: .init(background: 0x000000, sidebar: 0x050505, panel: 0x0D0D0D, well: 0x000000, raised: 0x161616, stroke: 0x2B2B2B, text: 0xFFFFFF, secondary: 0xB4B4B4, tertiary: 0x767676, accent: 0xFFFFFF, onAccent: 0x000000, right: 0xC9C9C9, headphones: 0x8C8C8C, ok: 0xFFFFFF, danger: 0xFFFFFF),
            light: .init(background: 0xFFFFFF, sidebar: 0xF4F4F4, panel: 0xFFFFFF, well: 0xEDEDED, raised: 0xFFFFFF, stroke: 0x141414, text: 0x000000, secondary: 0x3D3D3D, tertiary: 0x737373, accent: 0x000000, onAccent: 0xFFFFFF, right: 0xA6A6A6, headphones: 0x8C8C8C, ok: 0x000000, danger: 0x000000)),
        .precision: (
            dark: .init(background: 0x16171A, sidebar: 0x1B1C20, panel: 0x202226, well: 0x121316, raised: 0x2B2D33, stroke: 0x33363C, text: 0xECEBE7, secondary: 0xA2A5AB, tertiary: 0x74777E, accent: 0xF2A541, onAccent: 0x1A1408, right: 0x62B6C7, headphones: 0xA79BEA, ok: 0x7CC47F, danger: 0xEE6352),
            light: .init(background: 0xEDECE8, sidebar: 0xE3E1DB, panel: 0xF8F7F4, well: 0xE6E4DE, raised: 0xFFFFFF, stroke: 0xD2CFC8, text: 0x1D1E20, secondary: 0x575A60, tertiary: 0x83868B, accent: 0xB9690A, onAccent: 0xFFFFFF, right: 0x1F7F93, headphones: 0x5F4DBE, ok: 0x35813A, danger: 0xC03524)),
    ]
}

extension Font {
    static let readout = Font.system(size: 11, weight: .medium).monospacedDigit()
    static let caption11 = Font.system(size: 11)
    static let label = Font.system(size: 12)
    static let panelTitle = Font.system(size: 13, weight: .semibold)
}

enum Format {
    static func hz(_ f: Double) -> String {
        if f >= 1000 { let k = f / 1000; return (k == k.rounded() ? String(format: "%.0f", k) : String(format: k * 10 == (k * 10).rounded() ? "%.1f" : "%.2f", k)) + " kHz" }
        return (f == f.rounded() ? String(format: "%.0f", f) : String(format: "%.1f", f)) + " Hz"
    }
    /// Narrow form for the fader bank: 31, 1k, 1.25k
    static func shortHz(_ f: Double) -> String {
        guard f >= 1000 else { return f == f.rounded() ? String(format: "%.0f", f) : String(format: "%.1f", f) }
        let k = f / 1000
        return (k == k.rounded() ? String(format: "%.0f", k) : k * 10 == (k * 10).rounded() ? String(format: "%.1f", k) : String(format: "%.2f", k)) + "k"
    }
    static func signed(_ g: Double) -> String { abs(g) < 0.05 ? "0.0" : String(format: "%+.1f", g) }
    static func db(_ g: Double) -> String { abs(g) < 0.05 ? "0.0 dB" : String(format: "%+.1f dB", g) }
    static func percent(_ v: Double) -> String { String(format: "%.0f %%", v * 100) }
    static func q(_ v: Double) -> String { String(format: "%.2f", v) }
    static func gainOrOff(_ g: Double, floor: Double) -> String { g <= floor ? "−∞ dB" : db(g) }
    /// Accepts "1000", "1k", "1.5 kHz", "-3,5 dB", "80 %".
    static func parse(_ s: String, percent: Bool = false) -> Double? {
        var t = s.lowercased().replacingOccurrences(of: ",", with: ".").replacingOccurrences(of: "−", with: "-")
        let kilo = t.contains("k")
        t = String(t.filter { $0.isNumber || ".-+".contains($0) })
        guard var v = Double(t), v.isFinite else { return nil }
        if kilo { v *= 1000 }
        return percent ? v / 100 : v
    }
}
