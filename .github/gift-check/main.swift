import Foundation

let colors = UniqueGiftColors(centerRGB: 0xd18c96, edgeRGB: 0x8a4a5a, patternRGB: 0x3d1520)
let glyph = UniqueGiftGlyphMask(width: 96, height: 96, alpha: (0 ..< 9216).map { i in
    let x = Double(i % 96) - 47.5, y = Double(i / 96) - 47.5
    return UInt8(255 * max(0, min(1, 40.5 - hypot(x, y))))
})!
var overlap = UniqueGiftBackgroundGeometry.item(size: CGSize(width: 120, height: 120), giftCenterY: 60, cornerRadius: 12)
overlap.patternIconScale = 2
let scenes: [(String, UniqueGiftBackgroundGeometry, CGFloat)] = [
    ("card", .item(size: CGSize(width: 240, height: 120), giftCenterY: 60, cornerRadius: 16), 2),
    ("profile", .profile(size: CGSize(width: 180, height: 90), avatarCenter: CGPoint(x: 87.3, y: 31.7), avatarSize: 50, defaultHeight: 140, gradientCenter: CGPoint(x: 0.42, y: 0.37)), 1.5),
    ("overlap", overlap, 2)
]
for (name, geometry, scale) in scenes {
    var total = 0
    for i in 0 ..< 25 {
        let pixels = UniqueGiftBackgroundRenderer.render(geometry: geometry, colors: colors, glyph: glyph, scale: scale)!
        total += Int(pixels.bgra[i])
    }
    let start = DispatchTime.now().uptimeNanoseconds
    for i in 0 ..< 600 {
        let pixels = UniqueGiftBackgroundRenderer.render(geometry: geometry, colors: colors, glyph: glyph, scale: scale)!
        total += Int(pixels.bgra[i * 137 % pixels.bgra.count])
    }
    print(name, Double(DispatchTime.now().uptimeNanoseconds - start) / 600000, total)
}
