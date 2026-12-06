local FilmStocks = {}

local HSL_COLORS = {
    "Red", "Orange", "Yellow", "Green", "Aqua", "Blue", "Purple", "Magenta"
}

local function makeHSL(hue, sat, lum)
    return {
        Hue = hue or {},
        Saturation = sat or {},
        Luminance = lum or {},
    }
end

local function makeBWMix(mix)
    return mix or {}
end

local function makeCalibration(shadowTint, redHue, redSat, greenHue, greenSat, blueHue, blueSat)
    return {
        ShadowTint = shadowTint or 0,
        RedHue = redHue or 0,
        RedSaturation = redSat or 0,
        GreenHue = greenHue or 0,
        GreenSaturation = greenSat or 0,
        BlueHue = blueHue or 0,
        BlueSaturation = blueSat or 0,
    }
end

FilmStocks.HSL_COLORS = HSL_COLORS

-------------------------------------------------
-- COLOR FILMS
-------------------------------------------------

FilmStocks["Kodak Portra 160"] = {
    short = "Portra 160",
    description = "Finest Portra grain • Delicate pastel highlights • Controlled, natural skin tones",
    ConvertToGrayscale = false,
    Contrast = 4,
    Highlights = -18,
    Shadows = 14,
    Whites = -10,
    Blacks = 10,
    Saturation = -8,
    Vibrance = 10,
    Clarity = -5,
    Dehaze = -4,
    GrainAmount = 14,
    GrainSize = 19,
    GrainFrequency = 56,
    ToneCurvePV2012 = {0,12, 32,29, 64,60, 128,129, 192,196, 224,229, 255,247},
    ToneCurvePV2012Red   = {0,9,  64,61, 128,130, 192,198, 255,251},
    ToneCurvePV2012Green = {0,10, 64,62, 128,129, 192,196, 255,250},
    ToneCurvePV2012Blue  = {0,14, 64,56, 128,125, 192,190, 255,245},
    ColorGradeShadowHue = 35, ColorGradeShadowSat = 11, ColorGradeShadowLum = 5,
    ColorGradeMidtoneHue = 22, ColorGradeMidtoneSat = 7, ColorGradeMidtoneLum = 2,
    ColorGradeHighlightHue = 40, ColorGradeHighlightSat = 6, ColorGradeHighlightLum = -3,
    ColorGradeBlending = 56, ColorGradeGlobalHue = 16, ColorGradeGlobalSat = 3,
    SplitToningBalance = 6,
    Calibration = makeCalibration(4, 3, -3, 2, -2, -3, -4),
    HSL = makeHSL(
        { Red = 1, Orange = -1, Yellow = -3, Green = -5, Aqua = -3, Blue = -5, Purple = 0, Magenta = 0 },
        { Red = -4, Orange = -5, Yellow = -7, Green = -9, Aqua = -3, Blue = -5, Purple = -5, Magenta = -5 },
        { Red = 2, Orange = 3, Yellow = 3, Green = 3, Aqua = 2, Blue = -1, Purple = 0, Magenta = 0 }
    ),
}

FilmStocks["Kodak Portra 400"] = {
    short = "Portra 400",
    description = "Warm, soft skin tones • Gentle contrast • Pastel highlights • Very flattering for people",
    ConvertToGrayscale = false,
    Contrast = 6,
    Highlights = -20,
    Shadows = 18,
    Whites = -12,
    Blacks = 14,
    Saturation = -6,
    Vibrance = 12,
    Clarity = -6,
    Dehaze = -6,
    GrainAmount = 24,
    GrainSize = 24,
    GrainFrequency = 50,
    ToneCurvePV2012 = {0,14, 32,30, 64,60, 128,129, 192,197, 224,230, 255,246},
    ToneCurvePV2012Red   = {0,10, 64,62, 128,131, 192,201, 255,252},
    ToneCurvePV2012Green = {0,10, 64,62, 128,129, 192,196, 255,250},
    ToneCurvePV2012Blue  = {0,16, 64,54, 128,124, 192,188, 255,244},
    ColorGradeShadowHue = 38, ColorGradeShadowSat = 14, ColorGradeShadowLum = 6,
    ColorGradeMidtoneHue = 24, ColorGradeMidtoneSat = 9, ColorGradeMidtoneLum = 3,
    ColorGradeHighlightHue = 42, ColorGradeHighlightSat = 7, ColorGradeHighlightLum = -4,
    ColorGradeBlending = 55, ColorGradeGlobalHue = 18, ColorGradeGlobalSat = 4,
    SplitToningBalance = 8,
    Calibration = makeCalibration(5, 4, -4, 3, -3, -4, -5),
    HSL = makeHSL(
        { Red = 2, Orange = -2, Yellow = -4, Green = -6, Aqua = -4, Blue = -6, Purple = 0, Magenta = 0 },
        { Red = -4, Orange = -6, Yellow = -8, Green = -10, Aqua = -4, Blue = -6, Purple = -6, Magenta = -6 },
        { Red = 2, Orange = 4, Yellow = 4, Green = 4, Aqua = 2, Blue = -2, Purple = 0, Magenta = 0 }
    ),
}

FilmStocks["Kodak Portra 800"] = {
    short = "Portra 800",
    description = "High-ISO warm portrait look • Soft highlight roll-off • Noticeable organic grain • Low light friendly",
    ConvertToGrayscale = false,
    Contrast = 10,
    Highlights = -16,
    Shadows = 15,
    Whites = -8,
    Blacks = 10,
    Saturation = -2,
    Vibrance = 14,
    Clarity = -4,
    Dehaze = -4,
    GrainAmount = 42,
    GrainSize = 34,
    GrainFrequency = 42,
    ToneCurvePV2012 = {0,16, 36,32, 72,66, 128,130, 190,196, 226,230, 255,245},
    ToneCurvePV2012Red   = {0,12, 64,65, 128,134, 192,203, 255,253},
    ToneCurvePV2012Green = {0,12, 64,62, 128,128, 192,195, 255,248},
    ToneCurvePV2012Blue  = {0,18, 64,52, 128,120, 192,184, 255,240},
    ColorGradeShadowHue = 32, ColorGradeShadowSat = 16, ColorGradeShadowLum = 4,
    ColorGradeMidtoneHue = 26, ColorGradeMidtoneSat = 10, ColorGradeMidtoneLum = 2,
    ColorGradeHighlightHue = 38, ColorGradeHighlightSat = 9, ColorGradeHighlightLum = -3,
    ColorGradeBlending = 58, ColorGradeGlobalHue = 20, ColorGradeGlobalSat = 6,
    SplitToningBalance = 5,
    Calibration = makeCalibration(4, 5, -2, 3, -2, -5, -4),
    HSL = makeHSL(
        { Red = 2, Orange = -1, Yellow = -3, Green = -5, Aqua = -3, Blue = -5, Purple = 0, Magenta = 0 },
        { Red = -2, Orange = -4, Yellow = -5, Green = -7, Aqua = -2, Blue = -4, Purple = -5, Magenta = -5 },
        { Red = 1, Orange = 3, Yellow = 3, Green = 2, Aqua = 1, Blue = -2, Purple = 0, Magenta = 0 }
    ),
}

FilmStocks["Kodak Gold 200"] = {
    short = "Gold 200",
    description = "Warm golden tones • Higher saturation • Classic consumer look • Great for sunny days",
    ConvertToGrayscale = false,
    Contrast = 16,
    Highlights = -12,
    Shadows = 10,
    Whites = 6,
    Blacks = -10,
    Saturation = 14,
    Vibrance = 16,
    Clarity = 2,
    Dehaze = 2,
    GrainAmount = 30,
    GrainSize = 28,
    GrainFrequency = 46,
    ToneCurvePV2012 = {0,12, 36,28, 84,80, 128,130, 184,192, 224,232, 255,250},
    ToneCurvePV2012Red   = {0,12, 64,69, 128,141, 192,206, 255,255},
    ToneCurvePV2012Green = {0,10, 64,63, 128,129, 192,196, 255,249},
    ToneCurvePV2012Blue  = {0,18, 64,48, 128,113, 192,178, 255,238},
    ColorGradeShadowHue = 34, ColorGradeShadowSat = 18, ColorGradeShadowLum = -2,
    ColorGradeMidtoneHue = 32, ColorGradeMidtoneSat = 13, ColorGradeMidtoneLum = 2,
    ColorGradeHighlightHue = 46, ColorGradeHighlightSat = 12, ColorGradeHighlightLum = 2,
    ColorGradeBlending = 60, ColorGradeGlobalHue = 30, ColorGradeGlobalSat = 5,
    SplitToningBalance = 10,
    Calibration = makeCalibration(6, 6, 4, 4, 2, -6, 3),
    HSL = makeHSL(
        { Red = 3, Orange = 1, Yellow = -2, Green = -6, Aqua = -4, Blue = -7, Purple = -2, Magenta = -2 },
        { Red = 6, Orange = 5, Yellow = 9, Green = 4, Aqua = 2, Blue = 4, Purple = -3, Magenta = -3 },
        { Red = -1, Orange = 2, Yellow = 3, Green = -2, Aqua = -2, Blue = -5, Purple = -2, Magenta = 0 }
    ),
}

FilmStocks["Kodak UltraMax 400"] = {
    short = "UltraMax 400",
    description = "Punchy everyday color • Cooler shadow depth • Crisp contrast • Versatile travel & street stock",
    ConvertToGrayscale = false,
    Contrast = 18,
    Highlights = -12,
    Shadows = 4,
    Whites = 6,
    Blacks = -12,
    Saturation = 15,
    Vibrance = 15,
    Clarity = 5,
    Dehaze = 3,
    GrainAmount = 36,
    GrainSize = 31,
    GrainFrequency = 44,
    ToneCurvePV2012 = {0,10, 34,25, 76,68, 128,128, 188,197, 226,235, 255,250},
    ToneCurvePV2012Red   = {0,9,  64,65, 128,136, 192,203, 255,253},
    ToneCurvePV2012Green = {0,9,  64,63, 128,129, 192,197, 255,250},
    ToneCurvePV2012Blue  = {0,14, 64,55, 128,121, 192,188, 255,244},
    ColorGradeShadowHue = 216, ColorGradeShadowSat = 14, ColorGradeShadowLum = -4,
    ColorGradeMidtoneHue = 28, ColorGradeMidtoneSat = 9, ColorGradeMidtoneLum = 0,
    ColorGradeHighlightHue = 42, ColorGradeHighlightSat = 9, ColorGradeHighlightLum = 2,
    ColorGradeBlending = 54, ColorGradeGlobalHue = 18, ColorGradeGlobalSat = 4,
    SplitToningBalance = 0,
    Calibration = makeCalibration(-3, 4, 5, 2, 6, -4, 6),
    HSL = makeHSL(
        { Red = 2, Orange = 0, Yellow = -3, Green = -6, Aqua = 2, Blue = -5, Purple = -2, Magenta = -2 },
        { Red = 5, Orange = 2, Yellow = 6, Green = 8, Aqua = 5, Blue = 7, Purple = -2, Magenta = -2 },
        { Red = -1, Orange = 1, Yellow = 1, Green = -3, Aqua = -1, Blue = -6, Purple = -2, Magenta = 0 }
    ),
}

FilmStocks["Kodak Ektar 100"] = {
    short = "Ektar 100",
    description = "Ultra-fine grain • Rich saturated colors • Deep shadows • Crisp landscape & travel negative",
    ConvertToGrayscale = false,
    Contrast = 22,
    Highlights = -10,
    Shadows = -8,
    Whites = 8,
    Blacks = -16,
    Saturation = 22,
    Vibrance = 18,
    Clarity = 8,
    Dehaze = 6,
    GrainAmount = 12,
    GrainSize = 18,
    GrainFrequency = 58,
    ToneCurvePV2012 = {0,6, 32,22, 64,52, 128,128, 192,204, 226,236, 255,253},
    ToneCurvePV2012Red   = {0,6, 64,68, 128,142, 192,210, 255,255},
    ToneCurvePV2012Green = {0,4, 64,62, 128,130, 192,200, 255,252},
    ToneCurvePV2012Blue  = {0,8, 64,56, 128,126, 192,196, 255,250},
    ColorGradeShadowHue = 215, ColorGradeShadowSat = 14, ColorGradeShadowLum = -6,
    ColorGradeMidtoneHue = 22, ColorGradeMidtoneSat = 10, ColorGradeMidtoneLum = 0,
    ColorGradeHighlightHue = 36, ColorGradeHighlightSat = 11, ColorGradeHighlightLum = 3,
    ColorGradeBlending = 48, ColorGradeGlobalHue = 12, ColorGradeGlobalSat = 4,
    SplitToningBalance = -4,
    Calibration = makeCalibration(-4, 5, 10, -2, 8, -7, 12),
    HSL = makeHSL(
        { Red = 3, Orange = 1, Yellow = -3, Green = -5, Aqua = -6, Blue = -8, Purple = 0, Magenta = 0 },
        { Red = 10, Orange = 6, Yellow = 8, Green = 10, Aqua = 8, Blue = 14, Purple = 4, Magenta = 2 },
        { Red = -4, Orange = 0, Yellow = -2, Green = -6, Aqua = -4, Blue = -10, Purple = -4, Magenta = -2 }
    ),
}

FilmStocks["Kodachrome 64"] = {
    short = "Kodachrome 64",
    description = "Legendary warm reds • Deep blacks • Unique contrast • Nostalgic slide look",
    ConvertToGrayscale = false,
    Contrast = 22,
    Highlights = -14,
    Shadows = -10,
    Whites = 6,
    Blacks = -24,
    Saturation = 16,
    Vibrance = 10,
    Clarity = 6,
    Dehaze = 4,
    GrainAmount = 20,
    GrainSize = 24,
    GrainFrequency = 42,
    ToneCurvePV2012 = {0,4, 28,16, 68,52, 128,125, 190,200, 230,240, 255,251},
    ToneCurvePV2012Red   = {0,6, 64,72, 128,146, 192,215, 255,255},
    ToneCurvePV2012Green = {0,6, 64,58, 128,125, 192,190, 255,246},
    ToneCurvePV2012Blue  = {0,12, 64,46, 128,108, 192,174, 255,234},
    ColorGradeShadowHue = 24, ColorGradeShadowSat = 18, ColorGradeShadowLum = -9,
    ColorGradeMidtoneHue = 14, ColorGradeMidtoneSat = 11, ColorGradeMidtoneLum = -2,
    ColorGradeHighlightHue = 35, ColorGradeHighlightSat = 12, ColorGradeHighlightLum = 4,
    ColorGradeBlending = 55, ColorGradeGlobalHue = 16, ColorGradeGlobalSat = 5,
    SplitToningBalance = 6,
    Calibration = makeCalibration(4, 8, 9, -3, 4, -8, 6),
    HSL = makeHSL(
        { Red = 5, Orange = 0, Yellow = -4, Green = -8, Aqua = -5, Blue = -7, Purple = -3, Magenta = -2 },
        { Red = 12, Orange = 4, Yellow = 5, Green = 6, Aqua = 4, Blue = 8, Purple = -4, Magenta = -4 },
        { Red = -3, Orange = 0, Yellow = 1, Green = -5, Aqua = -3, Blue = -8, Purple = -4, Magenta = -2 }
    ),
}

FilmStocks["Kodak Vision3 250D"] = {
    short = "Vision3 250D",
    description = "Daylight cinema negative • Broad highlight latitude • Open shadows • Clean natural color",
    ConvertToGrayscale = false,
    Contrast = 5,
    Highlights = -22,
    Shadows = 16,
    Whites = -10,
    Blacks = 8,
    Saturation = -2,
    Vibrance = 10,
    Clarity = -3,
    Dehaze = -2,
    GrainAmount = 16,
    GrainSize = 20,
    GrainFrequency = 54,
    ToneCurvePV2012 = {0,12, 36,31, 76,70, 128,129, 190,195, 226,230, 255,246},
    ToneCurvePV2012Red   = {0,9,  64,61, 128,130, 192,197, 255,250},
    ToneCurvePV2012Green = {0,11, 64,63, 128,129, 192,196, 255,249},
    ToneCurvePV2012Blue  = {0,13, 64,59, 128,126, 192,192, 255,246},
    ColorGradeShadowHue = 210, ColorGradeShadowSat = 8, ColorGradeShadowLum = 6,
    ColorGradeMidtoneHue = 26, ColorGradeMidtoneSat = 6, ColorGradeMidtoneLum = 2,
    ColorGradeHighlightHue = 38, ColorGradeHighlightSat = 6, ColorGradeHighlightLum = -5,
    ColorGradeBlending = 58, ColorGradeGlobalHue = 20, ColorGradeGlobalSat = 3,
    SplitToningBalance = 0,
    Calibration = makeCalibration(-2, 3, 1, 2, 2, -3, 2),
    HSL = makeHSL(
        { Red = 1, Orange = -1, Yellow = -2, Green = -4, Aqua = 2, Blue = -3, Purple = 0, Magenta = 0 },
        { Red = -1, Orange = -2, Yellow = -2, Green = -2, Aqua = 3, Blue = 2, Purple = -2, Magenta = -2 },
        { Red = 0, Orange = 2, Yellow = 2, Green = 1, Aqua = 1, Blue = -2, Purple = 0, Magenta = 0 }
    ),
}

FilmStocks["Kodak Vision3 500T"] = {
    short = "Vision3 500T",
    description = "Tungsten cinema negative • Cool-blue shadows • Soft highlight roll-off • Moody low-light look",
    ConvertToGrayscale = false,
    Contrast = 8,
    Highlights = -20,
    Shadows = 16,
    Whites = -8,
    Blacks = 6,
    Saturation = -2,
    Vibrance = 10,
    Clarity = -4,
    Dehaze = -3,
    GrainAmount = 34,
    GrainSize = 31,
    GrainFrequency = 44,
    ToneCurvePV2012 = {0,13, 38,32, 82,76, 128,128, 188,192, 224,228, 255,245},
    ToneCurvePV2012Red   = {0,10, 64,63, 128,132, 192,199, 255,251},
    ToneCurvePV2012Green = {0,12, 64,63, 128,128, 192,194, 255,248},
    ToneCurvePV2012Blue  = {0,17, 64,58, 128,123, 192,185, 255,239},
    ColorGradeShadowHue = 220, ColorGradeShadowSat = 18, ColorGradeShadowLum = 5,
    ColorGradeMidtoneHue = 28, ColorGradeMidtoneSat = 7, ColorGradeMidtoneLum = 1,
    ColorGradeHighlightHue = 24, ColorGradeHighlightSat = 9, ColorGradeHighlightLum = -4,
    ColorGradeBlending = 62, ColorGradeGlobalHue = 216, ColorGradeGlobalSat = 4,
    SplitToningBalance = -6,
    Calibration = makeCalibration(-6, 4, 2, 4, 3, -7, 6),
    HSL = makeHSL(
        { Red = 2, Orange = -2, Yellow = -3, Green = -4, Aqua = 6, Blue = -5, Purple = -3, Magenta = -2 },
        { Red = 2, Orange = -3, Yellow = -4, Green = -4, Aqua = 7, Blue = 6, Purple = -5, Magenta = -4 },
        { Red = -1, Orange = 1, Yellow = 2, Green = 0, Aqua = 2, Blue = -3, Purple = 0, Magenta = 0 }
    ),
}

FilmStocks["Fuji Velvia 50"] = {
    short = "Velvia 50",
    description = "Punchy & vivid • Deep contrast • Landscape classic • Strong greens and reds",
    ConvertToGrayscale = false,
    Contrast = 26,
    Highlights = -10,
    Shadows = -12,
    Whites = 10,
    Blacks = -22,
    Saturation = 26,
    Vibrance = 20,
    Clarity = 10,
    Dehaze = 6,
    GrainAmount = 14,
    GrainSize = 19,
    GrainFrequency = 56,
    ToneCurvePV2012 = {0,4, 30,18, 64,48, 128,128, 192,210, 224,240, 255,255},
    ToneCurvePV2012Red   = {0,2, 64,58, 128,137, 192,216, 255,255},
    ToneCurvePV2012Green = {0,6, 64,63, 128,133, 192,208, 255,254},
    ToneCurvePV2012Blue  = {0,10, 64,44, 128,118, 192,194, 255,244},
    ColorGradeShadowHue = 222, ColorGradeShadowSat = 14, ColorGradeShadowLum = -10,
    ColorGradeMidtoneHue = 108, ColorGradeMidtoneSat = 9, ColorGradeMidtoneLum = -1,
    ColorGradeHighlightHue = 40, ColorGradeHighlightSat = 15, ColorGradeHighlightLum = 5,
    ColorGradeBlending = 42, ColorGradeGlobalHue = 0, ColorGradeGlobalSat = 0,
    SplitToningBalance = -5,
    Calibration = makeCalibration(-5, 6, 12, -5, 14, -8, 14),
    HSL = makeHSL(
        { Red = 4, Orange = 0, Yellow = -6, Green = -10, Aqua = -8, Blue = -10, Purple = 0, Magenta = 0 },
        { Red = 14, Orange = 8, Yellow = 10, Green = 18, Aqua = 10, Blue = 16, Purple = 6, Magenta = 4 },
        { Red = -6, Orange = -2, Yellow = -2, Green = -8, Aqua = -6, Blue = -12, Purple = -6, Magenta = -4 }
    ),
}

FilmStocks["Fuji Provia 100"] = {
    short = "Provia 100",
    description = "Neutral & accurate • Moderate contrast • Clean colors • Reliable all-rounder",
    ConvertToGrayscale = false,
    Contrast = 12,
    Highlights = -6,
    Shadows = 4,
    Whites = 4,
    Blacks = -6,
    Saturation = 5,
    Vibrance = 8,
    Clarity = 5,
    Dehaze = 0,
    GrainAmount = 18,
    GrainSize = 22,
    GrainFrequency = 50,
    ToneCurvePV2012 = {0,8, 40,35, 90,88, 128,128, 180,185, 220,228, 255,252},
    ToneCurvePV2012Red   = {0,5, 64,62, 128,130, 192,198, 255,252},
    ToneCurvePV2012Green = {0,8, 64,64, 128,128, 192,196, 255,250},
    ToneCurvePV2012Blue  = {0,10, 64,60, 128,126, 192,192, 255,248},
    ColorGradeShadowHue = 212, ColorGradeShadowSat = 8, ColorGradeShadowLum = -3,
    ColorGradeMidtoneHue = 0, ColorGradeMidtoneSat = 0, ColorGradeMidtoneLum = 0,
    ColorGradeHighlightHue = 32, ColorGradeHighlightSat = 6, ColorGradeHighlightLum = 2,
    ColorGradeBlending = 50, ColorGradeGlobalHue = 0, ColorGradeGlobalSat = 0,
    SplitToningBalance = 0,
    Calibration = makeCalibration(-2, 2, 3, -2, 4, -3, 4),
    HSL = makeHSL(
        { Red = 1, Orange = 0, Yellow = -2, Green = -4, Aqua = -2, Blue = -4, Purple = 0, Magenta = 0 },
        { Red = 3, Orange = 1, Yellow = 2, Green = 5, Aqua = 3, Blue = 5, Purple = 0, Magenta = 0 },
        { Red = -1, Orange = 0, Yellow = 0, Green = -2, Aqua = -1, Blue = -4, Purple = 0, Magenta = 0 }
    ),
}

FilmStocks["Fuji Superia 400"] = {
    short = "Superia 400",
    description = "Everyday street & travel film • Crisp contrast • Subtle cool shadows & lush greens",
    ConvertToGrayscale = false,
    Contrast = 15,
    Highlights = -10,
    Shadows = 6,
    Whites = 4,
    Blacks = -8,
    Saturation = 8,
    Vibrance = 14,
    Clarity = 4,
    Dehaze = 2,
    GrainAmount = 34,
    GrainSize = 30,
    GrainFrequency = 46,
    ToneCurvePV2012 = {0,10, 36,28, 76,70, 128,129, 188,196, 224,232, 255,250},
    ToneCurvePV2012Red   = {0,6, 64,58, 128,127, 192,197, 255,251},
    ToneCurvePV2012Green = {0,10, 64,66, 128,133, 192,201, 255,252},
    ToneCurvePV2012Blue  = {0,12, 64,62, 128,129, 192,195, 255,247},
    ColorGradeShadowHue = 205, ColorGradeShadowSat = 14, ColorGradeShadowLum = -2,
    ColorGradeMidtoneHue = 130, ColorGradeMidtoneSat = 7, ColorGradeMidtoneLum = 1,
    ColorGradeHighlightHue = 44, ColorGradeHighlightSat = 8, ColorGradeHighlightLum = 1,
    ColorGradeBlending = 52, ColorGradeGlobalHue = 140, ColorGradeGlobalSat = 3,
    SplitToningBalance = -4,
    Calibration = makeCalibration(-7, 2, 2, -4, 9, -4, 5),
    HSL = makeHSL(
        { Red = 0, Orange = -1, Yellow = -3, Green = -7, Aqua = 4, Blue = -4, Purple = 0, Magenta = 0 },
        { Red = 2, Orange = 0, Yellow = 4, Green = 12, Aqua = 6, Blue = 4, Purple = -2, Magenta = -2 },
        { Red = 0, Orange = 1, Yellow = 2, Green = -3, Aqua = 0, Blue = -4, Purple = 0, Magenta = 0 }
    ),
}

FilmStocks["Fuji Pro 400H"] = {
    short = "Pro 400H",
    description = "Airy, soft pastel tones • Gentle contrast • Cool-mint shadows • Classic editorial look",
    ConvertToGrayscale = false,
    Contrast = 4,
    Highlights = -22,
    Shadows = 20,
    Whites = -14,
    Blacks = 16,
    Saturation = -8,
    Vibrance = 8,
    Clarity = -7,
    Dehaze = -6,
    GrainAmount = 22,
    GrainSize = 23,
    GrainFrequency = 52,
    ToneCurvePV2012 = {0,16, 36,34, 72,68, 128,129, 192,196, 226,229, 255,245},
    ToneCurvePV2012Red   = {0,10, 64,58, 128,127, 192,196, 255,250},
    ToneCurvePV2012Green = {0,14, 64,65, 128,131, 192,198, 255,251},
    ToneCurvePV2012Blue  = {0,16, 64,62, 128,128, 192,193, 255,246},
    ColorGradeShadowHue = 185, ColorGradeShadowSat = 10, ColorGradeShadowLum = 7,
    ColorGradeMidtoneHue = 30, ColorGradeMidtoneSat = 5, ColorGradeMidtoneLum = 3,
    ColorGradeHighlightHue = 200, ColorGradeHighlightSat = 6, ColorGradeHighlightLum = -5,
    ColorGradeBlending = 60, ColorGradeGlobalHue = 175, ColorGradeGlobalSat = 3,
    SplitToningBalance = 4,
    Calibration = makeCalibration(-6, 1, -4, -3, 3, -2, -4),
    HSL = makeHSL(
        { Red = -1, Orange = -2, Yellow = -4, Green = -5, Aqua = 5, Blue = -3, Purple = -2, Magenta = -3 },
        { Red = -5, Orange = -6, Yellow = -8, Green = -4, Aqua = 3, Blue = -4, Purple = -6, Magenta = -6 },
        { Red = 2, Orange = 4, Yellow = 4, Green = 5, Aqua = 3, Blue = 0, Purple = 0, Magenta = 0 }
    ),
}

FilmStocks["Cinestill 400D"] = {
    short = "400D",
    description = "Daylight cinema stock • Warm midtones • Gentle highlight roll-off • Subtle warm highlight glow",
    ConvertToGrayscale = false,
    Contrast = 11,
    Highlights = -17,
    Shadows = 12,
    Whites = -5,
    Blacks = 4,
    Saturation = 4,
    Vibrance = 12,
    Clarity = -5,
    Dehaze = -5,
    GrainAmount = 28,
    GrainSize = 27,
    GrainFrequency = 48,
    ToneCurvePV2012 = {0,12, 36,30, 78,72, 128,129, 186,193, 224,230, 255,248},
    ToneCurvePV2012Red   = {0,11, 64,66, 128,136, 192,203, 255,254},
    ToneCurvePV2012Green = {0,10, 64,63, 128,129, 192,196, 255,249},
    ToneCurvePV2012Blue  = {0,16, 64,56, 128,122, 192,185, 255,239},
    ColorGradeShadowHue = 212, ColorGradeShadowSat = 11, ColorGradeShadowLum = 3,
    ColorGradeMidtoneHue = 28, ColorGradeMidtoneSat = 9, ColorGradeMidtoneLum = 2,
    ColorGradeHighlightHue = 22, ColorGradeHighlightSat = 12, ColorGradeHighlightLum = -2,
    ColorGradeBlending = 60, ColorGradeGlobalHue = 24, ColorGradeGlobalSat = 4,
    SplitToningBalance = 6,
    Calibration = makeCalibration(-2, 5, 3, 2, 2, -5, 4),
    HSL = makeHSL(
        { Red = 3, Orange = -1, Yellow = -3, Green = -5, Aqua = 3, Blue = -4, Purple = -2, Magenta = -2 },
        { Red = 4, Orange = -2, Yellow = -2, Green = -2, Aqua = 4, Blue = 4, Purple = -4, Magenta = -4 },
        { Red = 0, Orange = 3, Yellow = 3, Green = 1, Aqua = 1, Blue = -2, Purple = 0, Magenta = 0 }
    ),
}

FilmStocks["Cinestill 800T"] = {
    short = "800T",
    description = "Tungsten balanced • Cinematic reds • Soft highlights • Strong night / urban feel",
    ConvertToGrayscale = false,
    Contrast = 12,
    Highlights = -20,
    Shadows = 14,
    Whites = -8,
    Blacks = 10,
    Saturation = 6,
    Vibrance = 12,
    Clarity = -7,
    Dehaze = -8,
    GrainAmount = 40,
    GrainSize = 35,
    GrainFrequency = 40,
    ToneCurvePV2012 = {0,16, 38,32, 86,82, 128,129, 184,188, 222,227, 255,246},
    ToneCurvePV2012Red   = {0,16, 64,76, 128,146, 192,211, 255,255},
    ToneCurvePV2012Green = {0,10, 64,59, 128,124, 192,189, 255,245},
    ToneCurvePV2012Blue  = {0,22, 64,52, 128,118, 192,178, 255,232},
    ColorGradeShadowHue = 222, ColorGradeShadowSat = 24, ColorGradeShadowLum = 4,
    ColorGradeMidtoneHue = 26, ColorGradeMidtoneSat = 10, ColorGradeMidtoneLum = 1,
    ColorGradeHighlightHue = 12, ColorGradeHighlightSat = 16, ColorGradeHighlightLum = -3,
    ColorGradeBlending = 65, ColorGradeGlobalHue = 215, ColorGradeGlobalSat = 4,
    SplitToningBalance = -2,
    Calibration = makeCalibration(-6, 6, 5, 5, 4, -8, 8),
    HSL = makeHSL(
        { Red = 4, Orange = -2, Yellow = -4, Green = -4, Aqua = 8, Blue = -6, Purple = -4, Magenta = -4 },
        { Red = 8, Orange = -4, Yellow = -6, Green = -6, Aqua = 10, Blue = 8, Purple = -8, Magenta = -6 },
        { Red = -2, Orange = 1, Yellow = 2, Green = 0, Aqua = 2, Blue = -4, Purple = 0, Magenta = 0 }
    ),
}

FilmStocks["Cinestill 50D"] = {
    short = "50D",
    description = "Daylight cinema stock • Fine grain • Clean contrast • Rich blues & warm skin tones",
    ConvertToGrayscale = false,
    Contrast = 16,
    Highlights = -14,
    Shadows = 6,
    Whites = 4,
    Blacks = -6,
    Saturation = 10,
    Vibrance = 12,
    Clarity = 4,
    Dehaze = 2,
    GrainAmount = 14,
    GrainSize = 18,
    GrainFrequency = 56,
    ToneCurvePV2012 = {0,10, 36,28, 76,70, 128,129, 188,195, 224,232, 255,250},
    ToneCurvePV2012Red   = {0,8, 64,64, 128,133, 192,201, 255,253},
    ToneCurvePV2012Green = {0,8, 64,63, 128,129, 192,197, 255,250},
    ToneCurvePV2012Blue  = {0,12, 64,60, 128,127, 192,193, 255,248},
    ColorGradeShadowHue = 215, ColorGradeShadowSat = 12, ColorGradeShadowLum = -2,
    ColorGradeMidtoneHue = 28, ColorGradeMidtoneSat = 8, ColorGradeMidtoneLum = 1,
    ColorGradeHighlightHue = 40, ColorGradeHighlightSat = 9, ColorGradeHighlightLum = 1,
    ColorGradeBlending = 52, ColorGradeGlobalHue = 0, ColorGradeGlobalSat = 0,
    SplitToningBalance = 2,
    Calibration = makeCalibration(-3, 4, 4, 1, 5, -5, 7),
    HSL = makeHSL(
        { Red = 2, Orange = -1, Yellow = -3, Green = -5, Aqua = 2, Blue = -5, Purple = -1, Magenta = -1 },
        { Red = 5, Orange = 0, Yellow = 2, Green = 4, Aqua = 6, Blue = 9, Purple = -2, Magenta = -2 },
        { Red = -1, Orange = 2, Yellow = 2, Green = -1, Aqua = -1, Blue = -5, Purple = -1, Magenta = 0 }
    ),
}

-------------------------------------------------
-- BLACK & WHITE
-------------------------------------------------

FilmStocks["Kodak Tri-X 400"] = {
    short = "Tri-X 400",
    description = "Punchy contrast • Distinctive grain • Iconic street look • High drama",
    ConvertToGrayscale = true,
    Contrast = 24,
    Highlights = -10,
    Shadows = -8,
    Whites = 12,
    Blacks = -20,
    Clarity = 10,
    GrainAmount = 56,
    GrainSize = 40,
    GrainFrequency = 35,
    ToneCurvePV2012 = {0,4, 28,16, 68,52, 128,125, 190,206, 230,242, 255,252},
    BWMix = makeBWMix({
        Red = 14, Orange = 18, Yellow = 10, Green = -10, Aqua = -14, Blue = -22, Purple = -12, Magenta = -4
    }),
}

FilmStocks["Kodak T-Max 400"] = {
    short = "T-Max 400",
    description = "Tabular-grain B&W • Crisp tonal separation • Controlled highlights • Modern classic",
    ConvertToGrayscale = true,
    Contrast = 18,
    Highlights = -12,
    Shadows = 4,
    Whites = 8,
    Blacks = -10,
    Clarity = 12,
    GrainAmount = 26,
    GrainSize = 22,
    GrainFrequency = 54,
    ToneCurvePV2012 = {0,8, 36,28, 76,70, 128,128, 188,196, 224,234, 255,251},
    BWMix = makeBWMix({
        Red = 6, Orange = 8, Yellow = 6, Green = 0, Aqua = -4, Blue = -8, Purple = -4, Magenta = 0
    }),
}

FilmStocks["Kodak Double-X 5222"] = {
    short = "Double-X 5222",
    description = "Classic B&W motion picture • Moderate contrast • Deep blacks • Expressive cinema grain",
    ConvertToGrayscale = true,
    Contrast = 16,
    Highlights = -12,
    Shadows = 6,
    Whites = 6,
    Blacks = -14,
    Clarity = 7,
    GrainAmount = 48,
    GrainSize = 37,
    GrainFrequency = 38,
    ToneCurvePV2012 = {0,6, 32,22, 72,62, 128,127, 188,198, 226,236, 255,250},
    BWMix = makeBWMix({
        Red = 10, Orange = 12, Yellow = 8, Green = -6, Aqua = -10, Blue = -16, Purple = -8, Magenta = -2
    }),
}

FilmStocks["Ilford HP5 Plus"] = {
    short = "HP5 Plus",
    description = "Classic versatile B&W • Moderate grain • Beautiful midtones • Street & documentary favourite",
    ConvertToGrayscale = true,
    Contrast = 15,
    Highlights = -14,
    Shadows = 10,
    Whites = 4,
    Blacks = 6,
    Clarity = 5,
    GrainAmount = 45,
    GrainSize = 35,
    GrainFrequency = 40,
    ToneCurvePV2012 = {0,10, 32,25, 64,55, 128,128, 192,200, 224,235, 255,250},
    BWMix = makeBWMix({
        Red = 8, Orange = 10, Yellow = 8, Green = -4, Aqua = -8, Blue = -14, Purple = -6, Magenta = 0
    }),
}

FilmStocks["Ilford FP4 Plus"] = {
    short = "FP4 Plus",
    description = "Medium-speed 125 ISO B&W • Fine grain • Balanced midtones • Portraits & landscapes",
    ConvertToGrayscale = true,
    Contrast = 14,
    Highlights = -10,
    Shadows = 8,
    Whites = 6,
    Blacks = -4,
    Clarity = 6,
    GrainAmount = 18,
    GrainSize = 20,
    GrainFrequency = 55,
    ToneCurvePV2012 = {0,8, 38,32, 82,78, 128,128, 186,192, 222,231, 255,251},
    BWMix = makeBWMix({
        Red = 6, Orange = 8, Yellow = 6, Green = 2, Aqua = -4, Blue = -10, Purple = -4, Magenta = 0
    }),
}

FilmStocks["Ilford Delta 100"] = {
    short = "Delta 100",
    description = "Fine grain • Smooth tones • Excellent detail • Clean modern B&W",
    ConvertToGrayscale = true,
    Contrast = 12,
    Highlights = -8,
    Shadows = 6,
    Whites = 5,
    Blacks = -8,
    Clarity = 8,
    GrainAmount = 16,
    GrainSize = 18,
    GrainFrequency = 58,
    ToneCurvePV2012 = {0,8, 40,35, 90,88, 128,128, 180,185, 220,230, 255,252},
    BWMix = makeBWMix({
        Red = 4, Orange = 6, Yellow = 4, Green = 2, Aqua = -2, Blue = -8, Purple = -4, Magenta = 0
    }),
}

FilmStocks["Ilford Delta 400"] = {
    short = "Delta 400",
    description = "Fine-grained 400 ISO B&W • Crisp micro-contrast • Clean shadow & highlight separation",
    ConvertToGrayscale = true,
    Contrast = 17,
    Highlights = -11,
    Shadows = 5,
    Whites = 7,
    Blacks = -9,
    Clarity = 9,
    GrainAmount = 28,
    GrainSize = 23,
    GrainFrequency = 52,
    ToneCurvePV2012 = {0,7, 34,26, 74,66, 128,128, 188,197, 224,234, 255,251},
    BWMix = makeBWMix({
        Red = 6, Orange = 8, Yellow = 6, Green = 0, Aqua = -4, Blue = -10, Purple = -4, Magenta = 0
    }),
}

FilmStocks["Ilford Delta 3200"] = {
    short = "Delta 3200",
    description = "High-speed low-light B&W • Bold, coarse grain • Strong highlight punch • Gritty nocturnal feel",
    ConvertToGrayscale = true,
    Contrast = 25,
    Highlights = -6,
    Shadows = -10,
    Whites = 14,
    Blacks = -18,
    Clarity = 12,
    GrainAmount = 68,
    GrainSize = 46,
    GrainFrequency = 28,
    ToneCurvePV2012 = {0,3, 28,15, 68,50, 128,126, 190,208, 232,244, 255,254},
    BWMix = makeBWMix({
        Red = 12, Orange = 14, Yellow = 10, Green = -8, Aqua = -12, Blue = -18, Purple = -10, Magenta = -2
    }),
}

FilmStocks["Ilford XP2 Super"] = {
    short = "XP2 Super",
    description = "Chromogenic C-41 B&W • Very fine grain • Smooth midtones • Controlled highlights",
    ConvertToGrayscale = true,
    Contrast = 13,
    Highlights = -15,
    Shadows = 11,
    Whites = 3,
    Blacks = 2,
    Clarity = 4,
    GrainAmount = 15,
    GrainSize = 18,
    GrainFrequency = 58,
    ToneCurvePV2012 = {0,10, 36,30, 80,75, 128,129, 186,193, 222,230, 255,249},
    BWMix = makeBWMix({
        Red = 5, Orange = 7, Yellow = 6, Green = 2, Aqua = -2, Blue = -6, Purple = -2, Magenta = 0
    }),
}

FilmStocks["Fujifilm Neopan Acros II"] = {
    short = "Acros II",
    description = "Ultra-fine grain • Smooth tonal gradations • Refined shadow detail • Quiet precision",
    ConvertToGrayscale = true,
    Contrast = 14,
    Highlights = -11,
    Shadows = 9,
    Whites = 5,
    Blacks = -5,
    Clarity = 7,
    GrainAmount = 13,
    GrainSize = 17,
    GrainFrequency = 60,
    ToneCurvePV2012 = {0,8, 36,30, 78,73, 128,128, 186,194, 224,232, 255,251},
    BWMix = makeBWMix({
        Red = 4, Orange = 6, Yellow = 8, Green = 4, Aqua = -4, Blue = -12, Purple = -8, Magenta = 0
    }),
}

FilmStocks["Agfa APX 100"] = {
    short = "APX 100",
    description = "Smooth & slightly soft • Classic European character • Gentle tonal transitions",
    ConvertToGrayscale = true,
    Contrast = 10,
    Highlights = -15,
    Shadows = 12,
    Whites = -6,
    Blacks = 8,
    Clarity = 0,
    GrainAmount = 24,
    GrainSize = 24,
    GrainFrequency = 50,
    ToneCurvePV2012 = {0,12, 40,38, 90,90, 128,128, 180,182, 220,225, 255,248},
    BWMix = makeBWMix({
        Red = 5, Orange = 7, Yellow = 6, Green = 0, Aqua = -4, Blue = -8, Purple = -4, Magenta = 0
    }),
}

FilmStocks["Agfa APX 400"] = {
    short = "APX 400",
    description = "Grittier European B&W • Expressive grain • Punchy mid-shadows • Street & reportage",
    ConvertToGrayscale = true,
    Contrast = 20,
    Highlights = -10,
    Shadows = -4,
    Whites = 8,
    Blacks = -14,
    Clarity = 8,
    GrainAmount = 48,
    GrainSize = 36,
    GrainFrequency = 38,
    ToneCurvePV2012 = {0,6, 32,22, 72,60, 128,127, 188,199, 226,236, 255,250},
    BWMix = makeBWMix({
        Red = 10, Orange = 12, Yellow = 8, Green = -6, Aqua = -8, Blue = -14, Purple = -8, Magenta = -2
    }),
}

-------------------------------------------------
-- CATEGORIZED MANUFACTURER STRUCTURE FOR UI
-------------------------------------------------

FilmStocks.categories = {
    {
        title = "Color Films",
        manufacturers = {
            {
                name = "Kodak",
                stocks = {
                    "Kodak Portra 160",
                    "Kodak Portra 400",
                    "Kodak Portra 800",
                    "Kodak Gold 200",
                    "Kodak UltraMax 400",
                    "Kodak Ektar 100",
                    "Kodachrome 64",
                    "Kodak Vision3 250D",
                    "Kodak Vision3 500T",
                },
            },
            {
                name = "Fujifilm",
                stocks = {
                    "Fuji Velvia 50",
                    "Fuji Provia 100",
                    "Fuji Superia 400",
                    "Fuji Pro 400H",
                },
            },
            {
                name = "CineStill",
                stocks = {
                    "Cinestill 400D",
                    "Cinestill 800T",
                    "Cinestill 50D",
                },
            },
        },
    },
    {
        title = "Black & White Films",
        manufacturers = {
            {
                name = "Kodak",
                stocks = {
                    "Kodak Tri-X 400",
                    "Kodak T-Max 400",
                    "Kodak Double-X 5222",
                },
            },
            {
                name = "Ilford",
                stocks = {
                    "Ilford HP5 Plus",
                    "Ilford FP4 Plus",
                    "Ilford Delta 100",
                    "Ilford Delta 400",
                    "Ilford Delta 3200",
                    "Ilford XP2 Super",
                },
            },
            {
                name = "Fujifilm",
                stocks = {
                    "Fujifilm Neopan Acros II",
                },
            },
            {
                name = "Agfa",
                stocks = {
                    "Agfa APX 100",
                    "Agfa APX 400",
                },
            },
        },
    },
}

return FilmStocks