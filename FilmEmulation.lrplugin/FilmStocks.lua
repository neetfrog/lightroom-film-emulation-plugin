local FilmStocks = {}

local function linear()
    return {0, 0, 255, 255}
end

-------------------------------------------------
-- COLOR
-------------------------------------------------

FilmStocks["Kodak Portra 400"] = {
    short = "Portra 400",
    description = "Warm soft skin tones • Gentle contrast • Pastel highlights • Best for people",
    ConvertToGrayscale = false,
    Contrast = 8, Saturation = -5, Vibrance = 10, Clarity = -5, Dehaze = -5,
    GrainAmount = 25, GrainSize = 25, GrainFrequency = 50,
    ToneCurvePV2012 = {0,12, 32,28, 64,58, 128,128, 192,198, 224,232, 255,248},
    ToneCurvePV2012Red   = {0,8, 64,60, 128,130, 192,200, 255,252},
    ToneCurvePV2012Green = {0,10, 64,62, 128,128, 192,196, 255,250},
    ToneCurvePV2012Blue  = {0,15, 64,55, 128,125, 192,190, 255,245},
    ColorGradeShadowHue = 40, ColorGradeShadowSat = 15,
    ColorGradeMidtoneHue = 25, ColorGradeMidtoneSat = 8,
    ColorGradeHighlightHue = 210, ColorGradeHighlightSat = 8,
    ColorGradeBlending = 50, ColorGradeGlobalHue = 15, ColorGradeGlobalSat = 5,
}

FilmStocks["Kodak Portra 160"] = {
    short = "Portra 160",
    description = "Even softer than 400 • Very natural skin • Low contrast • Elegant",
    ConvertToGrayscale = false,
    Contrast = 5, Saturation = -8, Vibrance = 8, Clarity = -8, Dehaze = -5,
    GrainAmount = 18, GrainSize = 22, GrainFrequency = 55,
    ToneCurvePV2012 = {0,14, 40,36, 90,88, 128,128, 180,182, 220,225, 255,248},
    ToneCurvePV2012Red   = {0,10, 64,62, 128,132, 192,198, 255,250},
    ToneCurvePV2012Green = {0,12, 64,64, 128,128, 192,194, 255,248},
    ToneCurvePV2012Blue  = {0,16, 64,58, 128,124, 192,188, 255,245},
    ColorGradeShadowHue = 35, ColorGradeShadowSat = 12,
    ColorGradeMidtoneHue = 20, ColorGradeMidtoneSat = 6,
    ColorGradeHighlightHue = 200, ColorGradeHighlightSat = 6,
    ColorGradeBlending = 50,
}

FilmStocks["Kodak Gold 200"] = {
    short = "Gold 200",
    description = "Warm golden tones • Higher saturation • Classic consumer look",
    ConvertToGrayscale = false,
    Contrast = 15, Saturation = 12, Vibrance = 15, Clarity = 0,
    GrainAmount = 30, GrainSize = 30, GrainFrequency = 45,
    ToneCurvePV2012 = {0,15, 40,32, 90,85, 128,130, 180,190, 220,230, 255,250},
    ToneCurvePV2012Red   = {0,10, 64,68, 128,140, 192,205, 255,255},
    ToneCurvePV2012Green = {0,12, 64,62, 128,128, 192,195, 255,248},
    ToneCurvePV2012Blue  = {0,18, 64,50, 128,115, 192,180, 255,240},
    ColorGradeShadowHue = 35, ColorGradeShadowSat = 20,
    ColorGradeMidtoneHue = 30, ColorGradeMidtoneSat = 12,
    ColorGradeHighlightHue = 45, ColorGradeHighlightSat = 10,
    ColorGradeBlending = 60,
}

FilmStocks["Kodak Ektar 100"] = {
    short = "Ektar 100",
    description = "Ultra vivid • High saturation • Fine grain • Landscape & product",
    ConvertToGrayscale = false,
    Contrast = 18, Saturation = 22, Vibrance = 18, Clarity = 8, Dehaze = 5,
    GrainAmount = 12, GrainSize = 18, GrainFrequency = 60,
    ToneCurvePV2012 = {0,6, 32,22, 64,52, 128,128, 192,205, 224,238, 255,255},
    ToneCurvePV2012Red   = {0,0, 64,58, 128,138, 192,215, 255,255},
    ToneCurvePV2012Green = {0,4, 64,60, 128,132, 192,208, 255,252},
    ToneCurvePV2012Blue  = {0,8, 64,48, 128,118, 192,190, 255,245},
    ColorGradeShadowHue = 30, ColorGradeShadowSat = 10,
    ColorGradeHighlightHue = 40, ColorGradeHighlightSat = 12,
    ColorGradeBlending = 45,
}

FilmStocks["Fuji Velvia 50"] = {
    short = "Velvia 50",
    description = "Punchy & vivid • Deep contrast • Landscape classic",
    ConvertToGrayscale = false,
    Contrast = 25, Saturation = 25, Vibrance = 20, Clarity = 10, Dehaze = 5,
    GrainAmount = 15, GrainSize = 20, GrainFrequency = 55,
    ToneCurvePV2012 = {0,5, 32,20, 64,50, 128,128, 192,210, 224,240, 255,255},
    ToneCurvePV2012Red   = {0,0, 64,55, 128,135, 192,215, 255,255},
    ToneCurvePV2012Green = {0,5, 64,60, 128,130, 192,205, 255,252},
    ToneCurvePV2012Blue  = {0,10, 64,45, 128,120, 192,195, 255,245},
    ColorGradeShadowHue = 220, ColorGradeShadowSat = 12,
    ColorGradeMidtoneHue = 100, ColorGradeMidtoneSat = 8,
    ColorGradeHighlightHue = 40, ColorGradeHighlightSat = 15,
    ColorGradeBlending = 40,
}

FilmStocks["Fuji Provia 100"] = {
    short = "Provia 100",
    description = "Neutral & accurate • Moderate contrast • Clean colors",
    ConvertToGrayscale = false,
    Contrast = 12, Saturation = 5, Vibrance = 8, Clarity = 5,
    GrainAmount = 18, GrainSize = 22, GrainFrequency = 50,
    ToneCurvePV2012 = {0,8, 40,35, 90,88, 128,128, 180,185, 220,228, 255,252},
    ToneCurvePV2012Red   = {0,5, 64,62, 128,130, 192,198, 255,252},
    ToneCurvePV2012Green = {0,8, 64,64, 128,128, 192,196, 255,250},
    ToneCurvePV2012Blue  = {0,10, 64,60, 128,126, 192,192, 255,248},
    ColorGradeShadowHue = 210, ColorGradeShadowSat = 8,
    ColorGradeHighlightHue = 30, ColorGradeHighlightSat = 6,
    ColorGradeBlending = 50,
}

FilmStocks["Fuji Superia 400"] = {
    short = "Superia 400",
    description = "Cooler consumer look • Greenish shadows • Everyday nostalgia",
    ConvertToGrayscale = false,
    Contrast = 12, Saturation = 8, Vibrance = 12, Clarity = 0,
    GrainAmount = 32, GrainSize = 28, GrainFrequency = 45,
    ToneCurvePV2012 = {0,12, 40,34, 90,86, 128,128, 180,188, 220,228, 255,248},
    ToneCurvePV2012Red   = {0,8, 64,58, 128,125, 192,190, 255,245},
    ToneCurvePV2012Green = {0,10, 64,66, 128,135, 192,200, 255,250},
    ToneCurvePV2012Blue  = {0,14, 64,60, 128,128, 192,195, 255,248},
    ColorGradeShadowHue = 140, ColorGradeShadowSat = 12,
    ColorGradeMidtoneHue = 160, ColorGradeMidtoneSat = 6,
    ColorGradeBlending = 50,
}

FilmStocks["Fuji Pro 400H"] = {
    short = "Pro 400H",
    description = "Soft pastel • Cool minty tones • Beautiful for portraits & weddings",
    ConvertToGrayscale = false,
    Contrast = 6, Saturation = -5, Vibrance = 10, Clarity = -10, Dehaze = -8,
    GrainAmount = 22, GrainSize = 25, GrainFrequency = 50,
    ToneCurvePV2012 = {0,16, 40,38, 90,90, 128,128, 180,180, 220,222, 255,245},
    ToneCurvePV2012Red   = {0,12, 64,58, 128,122, 192,185, 255,240},
    ToneCurvePV2012Green = {0,14, 64,66, 128,132, 192,195, 255,248},
    ToneCurvePV2012Blue  = {0,18, 64,62, 128,130, 192,198, 255,250},
    ColorGradeShadowHue = 180, ColorGradeShadowSat = 15,
    ColorGradeMidtoneHue = 160, ColorGradeMidtoneSat = 8,
    ColorGradeHighlightHue = 40, ColorGradeHighlightSat = 5,
    ColorGradeBlending = 55,
}

FilmStocks["Kodachrome 64"] = {
    short = "Kodachrome 64",
    description = "Legendary warm reds • Deep blacks • Unique slide look",
    ConvertToGrayscale = false,
    Contrast = 20, Saturation = 15, Vibrance = 10, Clarity = 5,
    GrainAmount = 20, GrainSize = 25, GrainFrequency = 40,
    ToneCurvePV2012 = {0,5, 30,18, 70,55, 128,125, 190,200, 230,240, 255,252},
    ToneCurvePV2012Red   = {0,5, 64,70, 128,145, 192,215, 255,255},
    ToneCurvePV2012Green = {0,8, 64,58, 128,125, 192,190, 255,245},
    ToneCurvePV2012Blue  = {0,12, 64,48, 128,110, 192,175, 255,235},
    ColorGradeShadowHue = 25, ColorGradeShadowSat = 18,
    ColorGradeMidtoneHue = 15, ColorGradeMidtoneSat = 10,
    ColorGradeHighlightHue = 35, ColorGradeHighlightSat = 12,
    ColorGradeBlending = 55,
}

FilmStocks["Cinestill 800T"] = {
    short = "Cinestill 800T",
    description = "Tungsten • Cinematic reds • Soft highlights • Night & urban",
    ConvertToGrayscale = false,
    Contrast = 10, Saturation = 5, Vibrance = 12, Clarity = -8, Dehaze = -10,
    GrainAmount = 40, GrainSize = 35, GrainFrequency = 40,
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

FilmStocks["Ilford HP5 Plus"] = {
    short = "HP5 Plus",
    description = "Classic versatile B&W • Moderate grain • Beautiful midtones",
    ConvertToGrayscale = true,
    Contrast = 15, Clarity = 5,
    GrainAmount = 45, GrainSize = 35, GrainFrequency = 40,
    ToneCurvePV2012 = {0,10, 32,25, 64,55, 128,128, 192,200, 224,235, 255,250},
    ToneCurvePV2012Red = linear(), ToneCurvePV2012Green = linear(), ToneCurvePV2012Blue = linear(),
}

FilmStocks["Kodak Tri-X 400"] = {
    short = "Tri-X 400",
    description = "Punchy contrast • Distinctive grain • Iconic street look",
    ConvertToGrayscale = true,
    Contrast = 22, Clarity = 10,
    GrainAmount = 55, GrainSize = 40, GrainFrequency = 35,
    ToneCurvePV2012 = {0,5, 30,18, 70,55, 128,125, 190,205, 230,242, 255,252},
    ToneCurvePV2012Red = linear(), ToneCurvePV2012Green = linear(), ToneCurvePV2012Blue = linear(),
}

FilmStocks["Ilford Delta 100"] = {
    short = "Delta 100",
    description = "Fine grain • Smooth tones • Excellent detail",
    ConvertToGrayscale = true,
    Contrast = 12, Clarity = 8,
    GrainAmount = 20, GrainSize = 20, GrainFrequency = 55,
    ToneCurvePV2012 = {0,8, 40,35, 90,88, 128,128, 180,185, 220,230, 255,252},
    ToneCurvePV2012Red = linear(), ToneCurvePV2012Green = linear(), ToneCurvePV2012Blue = linear(),
}

FilmStocks["Ilford FP4 Plus"] = {
    short = "FP4 Plus",
    description = "Classic medium speed • Beautiful tonality • Slightly softer than Delta",
    ConvertToGrayscale = true,
    Contrast = 11, Clarity = 4,
    GrainAmount = 28, GrainSize = 25, GrainFrequency = 50,
    ToneCurvePV2012 = {0,10, 40,36, 90,88, 128,128, 180,184, 220,228, 255,250},
    ToneCurvePV2012Red = linear(), ToneCurvePV2012Green = linear(), ToneCurvePV2012Blue = linear(),
}

FilmStocks["Kodak T-Max 400"] = {
    short = "T-Max 400",
    description = "Modern tabular grain • Sharp • Cleaner than Tri-X",
    ConvertToGrayscale = true,
    Contrast = 16, Clarity = 8,
    GrainAmount = 35, GrainSize = 28, GrainFrequency = 48,
    ToneCurvePV2012 = {0,8, 32,24, 64,54, 128,128, 192,202, 224,236, 255,252},
    ToneCurvePV2012Red = linear(), ToneCurvePV2012Green = linear(), ToneCurvePV2012Blue = linear(),
}

FilmStocks["Agfa APX 100"] = {
    short = "APX 100",
    description = "Smooth European character • Gentle tonal transitions",
    ConvertToGrayscale = true,
    Contrast = 10, Clarity = 0,
    GrainAmount = 25, GrainSize = 25, GrainFrequency = 50,
    ToneCurvePV2012 = {0,12, 40,38, 90,90, 128,128, 180,182, 220,225, 255,248},
    ToneCurvePV2012Red = linear(), ToneCurvePV2012Green = linear(), ToneCurvePV2012Blue = linear(),
}

-- UI order
FilmStocks.colorOrder = {
    "Kodak Portra 400", "Kodak Portra 160",
    "Kodak Gold 200", "Kodak Ektar 100",
    "Fuji Velvia 50", "Fuji Provia 100",
    "Fuji Superia 400", "Fuji Pro 400H",
    "Kodachrome 64", "Cinestill 800T",
}

FilmStocks.bwOrder = {
    "Ilford HP5 Plus", "Kodak Tri-X 400",
    "Ilford Delta 100", "Ilford FP4 Plus",
    "Kodak T-Max 400", "Agfa APX 100",
}

return FilmStocks