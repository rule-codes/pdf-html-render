extension ISO.`32000`.Color {

    public init?(_ color: W3C.CSS.Color) {

        guard let srgb = sRGB(color) else { return nil }
        self.init(srgb)
    }
}
