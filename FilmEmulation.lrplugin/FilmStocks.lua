local FilmStocks = {}

-------------------------------------------------
-- COLOR FILMS
-------------------------------------------------

FilmStocks["Kodak Portra 400"] = {
    short = "Portra 400",
    description = "Warm, soft skin tones • Gentle contrast • Pastel highlights • Very flattering for people",
    ConvertToGrayscale = false,
    Contrast = 8,
    Highlights = -18,
    Shadows = 16,
    Whites = -10,
    Blacks = 12,
    Saturation = -5,
    Vibrance = 10,
    Clarity = -5,
    Dehaze = -5,
    GrainAmount = 25,
    GrainSize = 25,
    GrainFrequency = 50,
    ToneCurvePV2012 = {0,12, 32,28, 64,58, 128,128, 192,198, 224,232, 255,248},
    ToneCurvePV2012Red   = {0,8,  64,60, 128,130, 192,200, 255,252},
    ToneCurvePV2012Green = {0,10, 64,62, 128,128, 192,196, 255,250},
    ToneCurvePV2012Blue  = {0,15, 64,55, 128,125, 192,190, 255,245},
    ColorGradeShadowHue = 40, ColorGradeShadowSat = 15,
    ColorGradeMidtoneHue = 25, ColorGradeMidtoneSat = 8,
    ColorGradeHighlightHue = 210, ColorGradeHighlightSat = 8,
    ColorGradeBlending = 50, ColorGradeGlobalHue = 15, ColorGradeGlobalSat = 5,
}

FilmStocks["Kodak Gold 200"] = {
    short = "Gold 200",
    description = "Warm golden tones • Higher saturation • Classic consumer look • Great for sunny days",
    ConvertToGrayscale = false,
    Contrast = 15,
    Highlights = -10,
    Shadows = 12,
    Whites = 6,
    Blacks = -8,
    Saturation = 12,
    Vibrance = 15,
    Clarity = 0,
    GrainAmount = 30,
    GrainSize = 30,
    GrainFrequency = 45,
    ToneCurvePV2012 = {0,15, 40,32, 90,85, 128,130, 180,190, 220,230, 255,250},
    ToneCurvePV2012Red   = {0,10, 64,68, 128,140, 192,205, 255,255},
    ToneCurvePV2012Green = {0,12, 64,62, 128,128, 192,195, 255,248},
    ToneCurvePV2012Blue  = {0,18, 64,50, 128,115, 192,180, 255,240},
    ColorGradeShadowHue = 35, ColorGradeShadowSat = 20,
    ColorGradeMidtoneHue = 30, ColorGradeMidtoneSat = 12,
    ColorGradeHighlightHue = 45, ColorGradeHighlightSat = 10,
    ColorGradeBlending = 60,
}

FilmStocks["Kodachrome 64"] = {
    short = "Kodachrome 64",
    description = "Legendary warm reds • Deep blacks • Unique contrast • Nostalgic slide look",
    ConvertToGrayscale = false,
    Contrast = 20,
    Highlights = -12,
    Shadows = -8,
    Whites = 8,
    Blacks = -22,
    Saturation = 15,
    Vibrance = 10,
    Clarity = 5,
    GrainAmount = 20,
    GrainSize = 25,
    GrainFrequency = 40,
    ToneCurvePV2012 = {0,5, 30,18, 70,55, 128,125, 190,200, 230,240, 255,252},
    ToneCurvePV2012Red   = {0,5,  64,70, 128,145, 192,215, 255,255},
    ToneCurvePV2012Green = {0,8,  64,58, 128,125, 192,190, 255,245},
    ToneCurvePV2012Blue  = {0,12, 64,48, 128,110, 192,175, 255,235},
    ColorGradeShadowHue = 25, ColorGradeShadowSat = 18,
    ColorGradeMidtoneHue = 15, ColorGradeMidtoneSat = 10,
    ColorGradeHighlightHue = 35, ColorGradeHighlightSat = 12,
    ColorGradeBlending = 55,
}

FilmStocks["Fuji Velvia 50"] = {
    short = "Velvia 50",
    description = "Punchy & vivid • Deep contrast • Landscape classic • Strong greens and reds",
    ConvertToGrayscale = false,
    Contrast = 25,
    Highlights = -8,
    Shadows = -10,
    Whites = 10,
    Blacks = -20,
    Saturation = 25,
    Vibrance = 20,
    Clarity = 10,
    Dehaze = 5,
    GrainAmount = 15,
    GrainSize = 20,
    GrainFrequency = 55,
    ToneCurvePV2012 = {0,5, 32,20, 64,50, 128,128, 192,210, 224,240, 255,255},
    ToneCurvePV2012Red   = {0,0,  64,55, 128,135, 192,215, 255,255},
    ToneCurvePV2012Green = {0,5,  64,60, 128,130, 192,205, 255,252},
    ToneCurvePV2012Blue  = {0,10, 64,45, 128,120, 192,195, 255,245},
    ColorGradeShadowHue = 220, ColorGradeShadowSat = 12,
    ColorGradeMidtoneHue = 100, ColorGradeMidtoneSat = 8,
    ColorGradeHighlightHue = 40, ColorGradeHighlightSat = 15,
    ColorGradeBlending = 40,
}

FilmStocks["Fuji Provia 100"] = {
    short = "Provia 100",
    description = "Neutral & accurate • Moderate contrast • Clean colors • Reliable all-rounder",
    ConvertToGrayscale = false,
    Contrast = 12,
    Highlights = -6,
    Shadows = 5,
    Whites = 4,
    Blacks = -6,
    Saturation = 5,
    Vibrance = 8,
    Clarity = 5,
    GrainAmount = 18,
    GrainSize = 22,
    GrainFrequency = 50,
    ToneCurvePV2012 = {0,8, 40,35, 90,88, 128,128, 180,185, 220,228, 255,252},
    ToneCurvePV2012Red   = {0,5,  64,62, 128,130, 192,198, 255,252},
    ToneCurvePV2012Green = {0,8,  64,64, 128,128, 192,196, 255,250},
    ToneCurvePV2012Blue  = {0,10, 64,60, 128,126, 192,192, 255,248},
    ColorGradeShadowHue = 210, ColorGradeShadowSat = 8,
    ColorGradeHighlightHue = 30, ColorGradeHighlightSat = 6,
    ColorGradeBlending = 50,
}

FilmStocks["Cinestill 800T"] = {
    short = "800T",
    description = "Tungsten balanced • Cinematic reds • Soft highlights • Strong night / urban feel",
    ConvertToGrayscale = false,
    Contrast = 10,
    Highlights = -20,
    Shadows = 14,
    Whites = -8,
    Blacks = 10,
    Saturation = 5,
    Vibrance = 12,
    Clarity = -8,
    Dehaze = -10,
    GrainAmount = 40,
    GrainSize = 35,
    GrainFrequency = 40,
    ToneCurvePV2012 = {0,18, 40,35, 90,85, 128,130, 180,185, 220,225, 255,245},
    ToneCurvePV2012Red   = {0,15, 64,75, 128,145, 192,210, 255,255},
    ToneCurvePV2012Green = {0,12, 64,60, 128,125, 192,190, 255,245},
    ToneCurvePV2012Blue  = {0,20, 64,50, 128,115, 192,175, 255,230},
    ColorGradeShadowHue = 220, ColorGradeShadowSat = 25,
    ColorGradeMidtoneHue = 30, ColorGradeMidtoneSat = 10,
    ColorGradeHighlightHue = 10, ColorGradeHighlightSat = 15,
    ColorGradeBlending = 65,
}

-------------------------------------------------
-- BLACK & WHITE
-------------------------------------------------

FilmStocks["Kodak Tri-X 400"] = {
    short = "Tri-X 400",
    description = "Punchy contrast • Distinctive grain • Iconic street look • High drama",
    ConvertToGrayscale = true,
    Contrast = 22,
    Highlights = -10,
    Shadows = -6,
    Whites = 12,
    Blacks = -18,
    Clarity = 10,
    GrainAmount = 55,
    GrainSize = 40,
    GrainFrequency = 35,
    ToneCurvePV2012 = {0,5, 30,18, 70,55, 128,125, 190,205, 230,242, 255,252},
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
    GrainAmount = 20,
    GrainSize = 20,
    GrainFrequency = 55,
    ToneCurvePV2012 = {0,8, 40,35, 90,88, 128,128, 180,185, 220,230, 255,252},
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
    GrainAmount = 25,
    GrainSize = 25,
    GrainFrequency = 50,
    ToneCurvePV2012 = {0,12, 40,38, 90,90, 128,128, 180,182, 220,225, 255,248},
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
                stocks = { "Kodak Portra 400", "Kodak Gold 200", "Kodachrome 64" },
            },
            {
                name = "Fujifilm",
                stocks = { "Fuji Velvia 50", "Fuji Provia 100" },
            },
            {
                name = "CineStill",
                stocks = { "Cinestill 800T" },
            },
        },
    },
    {
        title = "Black & White Films",
        manufacturers = {
            {
                name = "Kodak",
                stocks = { "Kodak Tri-X 400" },
            },
            {
                name = "Ilford",
                stocks = { "Ilford HP5 Plus", "Ilford Delta 100" },
            },
            {
                name = "Agfa",
                stocks = { "Agfa APX 100" },
            },
        },
    },
}

return FilmStocks