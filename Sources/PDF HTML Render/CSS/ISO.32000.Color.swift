extension ISO.`32000`.Color {

    init?(_ color: W3C.CSS.Color) {

        guard let srgb = sRGB(color) else { return nil }
        self.init(srgb)
    }
}
