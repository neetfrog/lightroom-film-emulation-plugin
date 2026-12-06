local LrFunctionContext = import 'LrFunctionContext'
local LrBinding         = import 'LrBinding'
local LrDialogs         = import 'LrDialogs'
local LrView            = import 'LrView'
local LrApplication     = import 'LrApplication'
local LrTasks           = import 'LrTasks'

local FilmStocks = require 'FilmStocks'

local isApplying = false

local function applyFilmStock(stockName)
    if isApplying then return end
    if not stockName then return end

    local stock = FilmStocks[stockName]
    if not stock or not stock.ToneCurvePV2012 then return end

    local catalog = LrApplication.activeCatalog()
    local photo = catalog:getTargetPhoto()
    if not photo then
        LrDialogs.message("Film Emulation", "Please select a photo first.")
        return
    end

    isApplying = true

    local settings = {
        ConvertToGrayscale = stock.ConvertToGrayscale and true or false,

        EnableToneCurve      = true,
        ToneCurveName2012    = "Custom",
        ToneCurvePV2012      = stock.ToneCurvePV2012,
        ToneCurvePV2012Red   = stock.ToneCurvePV2012Red   or {0, 0, 255, 255},
        ToneCurvePV2012Green = stock.ToneCurvePV2012Green or {0, 0, 255, 255},
        ToneCurvePV2012Blue  = stock.ToneCurvePV2012Blue  or {0, 0, 255, 255},

        Contrast2012 = stock.Contrast or 0,
        Saturation   = stock.Saturation or 0,
        Vibrance     = stock.Vibrance or 0,
        Clarity2012  = stock.Clarity or 0,
        Dehaze       = stock.Dehaze or 0,

        GrainAmount    = stock.GrainAmount or 0,
        GrainSize      = stock.GrainSize or 25,
        GrainFrequency = stock.GrainFrequency or 50,

        ColorGradeShadowHue    = stock.ColorGradeShadowHue or 0,
        ColorGradeShadowSat    = stock.ColorGradeShadowSat or 0,
        ColorGradeMidtoneHue   = stock.ColorGradeMidtoneHue or 0,
        ColorGradeMidtoneSat   = stock.ColorGradeMidtoneSat or 0,
        ColorGradeHighlightHue = stock.ColorGradeHighlightHue or 0,
        ColorGradeHighlightSat = stock.ColorGradeHighlightSat or 0,
        ColorGradeBlending     = stock.ColorGradeBlending or 50,
        ColorGradeGlobalHue    = stock.ColorGradeGlobalHue or 0,
        ColorGradeGlobalSat    = stock.ColorGradeGlobalSat or 0,
    }

    LrTasks.startAsyncTask(function()
        catalog:withWriteAccessDo(
            "Film Emulation: " .. stockName,
            function()
                photo:applyDevelopSettings(settings, "Film Emulation: " .. stockName)
            end,
            { timeout = 15 }
        )
        isApplying = false
    end)
end

local function showDialog()
    LrFunctionContext.callWithContext("FilmEmulationDialog", function(context)
        local f = LrView.osFactory()
        local props = LrBinding.makePropertyTable(context)

        props.currentFilm = "Kodak Portra 400"
        props.description = FilmStocks["Kodak Portra 400"].description

        local function makeFilmButton(name)
            local stock = FilmStocks[name]
            return f:push_button {
                title = stock.short or name,
                width = 130,
                action = function()
                    props.currentFilm = name
                    props.description = stock.description or ""
                    applyFilmStock(name)
                end,
            }
        end

        -- Build color buttons (2 columns)
        local colorRows = {}
        local colorOrder = FilmStocks.colorOrder
        for i = 1, #colorOrder, 2 do
            local row = { spacing = f:control_spacing() }
            table.insert(row, makeFilmButton(colorOrder[i]))
            if colorOrder[i+1] then
                table.insert(row, makeFilmButton(colorOrder[i+1]))
            end
            table.insert(colorRows, f:row(row))
        end

        -- Build B&W buttons (2 columns)
        local bwRows = {}
        local bwOrder = FilmStocks.bwOrder
        for i = 1, #bwOrder, 2 do
            local row = { spacing = f:control_spacing() }
            table.insert(row, makeFilmButton(bwOrder[i]))
            if bwOrder[i+1] then
                table.insert(row, makeFilmButton(bwOrder[i+1]))
            end
            table.insert(bwRows, f:row(row))
        end

        local contents = f:column {
            bind_to_object = props,
            spacing = f:control_spacing(),

            -- Header
            f:static_text {
                title = "Click a film to apply instantly",
                font = "<system/bold>",
            },

            f:spacer { height = 6 },

            -- Color section
            f:group_box {
                title = "Color Films",
                f:column {
                    spacing = f:control_spacing(),
                    unpack(colorRows),
                },
            },

            f:spacer { height = 4 },

            -- B&W section
            f:group_box {
                title = "Black & White Films",
                f:column {
                    spacing = f:control_spacing(),
                    unpack(bwRows),
                },
            },

            f:spacer { height = 10 },

            -- Current selection info
            f:group_box {
                title = "Current Selection",
                f:column {
                    spacing = f:control_spacing(),
                    f:static_text {
                        title = LrView.bind {
                            key = "currentFilm",
                            transform = function(value)
                                return value or "—"
                            end,
                        },
                        font = "<system/bold>",
                    },
                    f:static_text {
                        title = LrView.bind "description",
                        width_in_chars = 52,
                        height_in_lines = 2,
                    },
                },
            },

            f:spacer { height = 6 },

            f:static_text {
                title = "Tip: Tone curves are the heart of these emulations.",
            },
        }

        local result = LrDialogs.presentModalDialog {
            title = "Film Emulation",
            contents = contents,
            actionVerb = "Apply Again",
            cancelVerb = "Close",
            resizable = false,
        }

        if result == "ok" then
            applyFilmStock(props.currentFilm)
        end
    end)
end

showDialog()