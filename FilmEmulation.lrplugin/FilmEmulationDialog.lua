local LrFunctionContext = import 'LrFunctionContext'
local LrBinding         = import 'LrBinding'
local LrDialogs         = import 'LrDialogs'
local LrView            = import 'LrView'
local LrApplication     = import 'LrApplication'
local LrTasks           = import 'LrTasks'

local FilmStocks = require 'FilmStocks'

local isApplying = false

-- Blend a curve toward linear according to strength (0–1)
local function blendCurve(curve, strength)
    if not curve then return {0, 0, 255, 255} end
    if strength >= 0.99 then return curve end
    if strength <= 0.01 then return {0, 0, 255, 255} end

    local result = {}
    for i = 1, #curve, 2 do
        local x = curve[i]
        local y = curve[i+1]
        local linearY = x
        local newY = linearY + (y - linearY) * strength
        result[#result+1] = x
        result[#result+1] = math.floor(newY + 0.5)
    end
    return result
end

local function applyFilmStock(stockName, props, toAll)
    if isApplying then return end
    if not stockName or not FilmStocks[stockName] then return end

    local stock = FilmStocks[stockName]
    local catalog = LrApplication.activeCatalog()
    local photos = toAll and catalog:getTargetPhotos() or { catalog:getTargetPhoto() }

    if not photos or #photos == 0 or not photos[1] then
        LrDialogs.message("Film Emulation", "Please select at least one photo.")
        return
    end

    isApplying = true
    local strength = (props.strength or 100) / 100
    if strength < 0 then strength = 0 end
    if strength > 1.5 then strength = 1.5 end

    local grainMult = (props.grainOverride or 100) / 100

    local function buildSettings()
        local s = {
            ConvertToGrayscale = stock.ConvertToGrayscale and true or false,
            EnableToneCurve = true,
            ToneCurveName2012 = "Custom",

            ToneCurvePV2012      = blendCurve(stock.ToneCurvePV2012, strength),
            ToneCurvePV2012Red   = blendCurve(stock.ToneCurvePV2012Red, strength),
            ToneCurvePV2012Green = blendCurve(stock.ToneCurvePV2012Green, strength),
            ToneCurvePV2012Blue  = blendCurve(stock.ToneCurvePV2012Blue, strength),

            Saturation = math.floor((stock.Saturation or 0) * strength + 0.5),
            Vibrance   = math.floor((stock.Vibrance or 0) * strength + 0.5),

            GrainAmount    = math.floor((stock.GrainAmount or 0) * strength * grainMult + 0.5),
            GrainSize      = stock.GrainSize or 25,
            GrainFrequency = stock.GrainFrequency or 50,

            ColorGradeShadowHue    = stock.ColorGradeShadowHue or 0,
            ColorGradeShadowSat    = math.floor((stock.ColorGradeShadowSat or 0) * strength + 0.5),
            ColorGradeMidtoneHue   = stock.ColorGradeMidtoneHue or 0,
            ColorGradeMidtoneSat   = math.floor((stock.ColorGradeMidtoneSat or 0) * strength + 0.5),
            ColorGradeHighlightHue = stock.ColorGradeHighlightHue or 0,
            ColorGradeHighlightSat = math.floor((stock.ColorGradeHighlightSat or 0) * strength + 0.5),
            ColorGradeBlending     = stock.ColorGradeBlending or 50,
            ColorGradeGlobalHue    = stock.ColorGradeGlobalHue or 0,
            ColorGradeGlobalSat    = math.floor((stock.ColorGradeGlobalSat or 0) * strength + 0.5),
        }

        if not props.protectBasic then
            s.Contrast2012 = math.floor((stock.Contrast or 0) * strength + 0.5)
            s.Clarity2012  = math.floor((stock.Clarity or 0) * strength + 0.5)
            s.Dehaze       = math.floor((stock.Dehaze or 0) * strength + 0.5)
        end

        return s
    end

    LrTasks.startAsyncTask(function()
        local settings = buildSettings()
        catalog:withWriteAccessDo(
            "Film Emulation: " .. stockName,
            function()
                for _, photo in ipairs(photos) do
                    photo:applyDevelopSettings(settings, "Film Emulation: " .. stockName)
                end
            end,
            { timeout = 20 }
        )
        isApplying = false
    end)
end

local function resetFilmEmulation()
    if isApplying then return end
    local catalog = LrApplication.activeCatalog()
    local photos = catalog:getTargetPhotos()
    if not photos or #photos == 0 then return end

    isApplying = true
    local settings = {
        ConvertToGrayscale = false,
        EnableToneCurve = true,
        ToneCurveName2012 = "Linear",
        ToneCurvePV2012 = {0,0, 255,255},
        ToneCurvePV2012Red = {0,0, 255,255},
        ToneCurvePV2012Green = {0,0, 255,255},
        ToneCurvePV2012Blue = {0,0, 255,255},
        GrainAmount = 0,
        ColorGradeShadowSat = 0,
        ColorGradeMidtoneSat = 0,
        ColorGradeHighlightSat = 0,
        ColorGradeGlobalSat = 0,
    }

    LrTasks.startAsyncTask(function()
        catalog:withWriteAccessDo("Reset Film Emulation", function()
            for _, photo in ipairs(photos) do
                photo:applyDevelopSettings(settings, "Reset Film Emulation")
            end
        end, { timeout = 15 })
        isApplying = false
    end)
end

local function showDialog()
    LrFunctionContext.callWithContext("FilmEmulationDialog", function(context)
        local f = LrView.osFactory()
        local props = LrBinding.makePropertyTable(context)

        props.currentFilm = "Kodak Portra 400"
        props.description = FilmStocks["Kodak Portra 400"].description
        props.strength = 100
        props.grainOverride = 100
        props.protectBasic = false

        local function makeFilmButton(name)
            local stock = FilmStocks[name]
            return f:push_button {
                title = stock.short or name,
                width = 125,
                action = function()
                    props.currentFilm = name
                    props.description = stock.description or ""
                    applyFilmStock(name, props, false)
                end,
            }
        end

        local function buildButtonGrid(order)
            local rows = {}
            for i = 1, #order, 2 do
                local rowItems = { spacing = f:control_spacing() }
                table.insert(rowItems, makeFilmButton(order[i]))
                if order[i+1] then
                    table.insert(rowItems, makeFilmButton(order[i+1]))
                end
                table.insert(rows, f:row(rowItems))
            end
            return rows
        end

        local colorRows = buildButtonGrid(FilmStocks.colorOrder)
        local bwRows = buildButtonGrid(FilmStocks.bwOrder)

        local contents = f:column {
            bind_to_object = props,
            spacing = f:control_spacing(),

            f:static_text {
                title = "Click any film to apply instantly",
                font = "<system/bold>",
            },

            f:spacer { height = 4 },

            f:group_box {
                title = "Color Films",
                f:column { spacing = f:control_spacing(), unpack(colorRows) },
            },

            f:group_box {
                title = "Black & White Films",
                f:column { spacing = f:control_spacing(), unpack(bwRows) },
            },

            f:spacer { height = 6 },

            f:group_box {
                title = "Current & Controls",
                f:column {
                    spacing = f:control_spacing(),

                    f:static_text {
                        title = LrView.bind("currentFilm"),
                        font = "<system/bold>",
                    },
                    f:static_text {
                        title = LrView.bind("description"),
                        width_in_chars = 55,
                        height_in_lines = 2,
                    },

                    f:spacer { height = 6 },

                    f:row {
                        f:static_text { title = "Strength:", width = 90 },
                        f:slider {
                            value = LrView.bind("strength"),
                            min = 0, max = 150, integral = true,
                            width = 180,
                        },
                        f:static_text {
                            title = LrView.bind {
                                key = "strength",
                                transform = function(v) return tostring(v) .. "%" end,
                            },
                            width = 40,
                        },
                    },

                    f:row {
                        f:static_text { title = "Grain Override:", width = 90 },
                        f:slider {
                            value = LrView.bind("grainOverride"),
                            min = 0, max = 200, integral = true,
                            width = 180,
                        },
                        f:static_text {
                            title = LrView.bind {
                                key = "grainOverride",
                                transform = function(v) return tostring(v) .. "%" end,
                            },
                            width = 40,
                        },
                    },

                    f:checkbox {
                        title = "Protect Basic Tone (don’t change Contrast / Clarity / Dehaze)",
                        value = LrView.bind("protectBasic"),
                    },
                },
            },

            f:spacer { height = 8 },

            f:row {
                spacing = f:control_spacing(),
                f:push_button {
                    title = "Apply to Selected",
                    action = function()
                        applyFilmStock(props.currentFilm, props, true)
                    end,
                },
                f:push_button {
                    title = "Reset Film Emulation",
                    action = function()
                        resetFilmEmulation()
                    end,
                },
            },
        }

        -- CORRECT CALL: first argument must be _PLUGIN
        LrDialogs.presentFloatingDialog(_PLUGIN, {
            title = "Film Emulation",
            contents = contents,
            blockTask = false,
            save_frame = "FilmEmulationDialogPos",
        })
    end)
end

showDialog()