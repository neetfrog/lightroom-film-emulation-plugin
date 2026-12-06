local LrFunctionContext = import 'LrFunctionContext'
local LrBinding         = import 'LrBinding'
local LrDialogs         = import 'LrDialogs'
local LrView            = import 'LrView'
local LrApplication     = import 'LrApplication'
local LrTasks           = import 'LrTasks'

local FilmStocks = require 'FilmStocks'

local isApplying = false
local lastAppliedFilm = nil
local backupSettings = {}
local isWindowOpen = false
local activeDialogProps = nil

local LINEAR_CURVE = { 0, 0, 255, 255 }

local MANAGED_KEYS = {
    "ConvertToGrayscale",
    "EnableToneCurve",
    "ToneCurvePV2012", "ToneCurvePV2012Red", "ToneCurvePV2012Green", "ToneCurvePV2012Blue",
    "Contrast2012", "Highlights2012", "Shadows2012", "Whites2012", "Blacks2012",
    "Saturation", "Vibrance", "Clarity2012", "Dehaze",
    "GrainAmount", "GrainSize", "GrainFrequency",
    "ColorGradeShadowHue", "ColorGradeShadowSat",
    "ColorGradeMidtoneHue", "ColorGradeMidtoneSat",
    "ColorGradeHighlightHue", "ColorGradeHighlightSat",
    "ColorGradeBlending", "ColorGradeGlobalHue", "ColorGradeGlobalSat",
}

local function clamp(val, minVal, maxVal)
    if val < minVal then return minVal end
    if val > maxVal then return maxVal end
    return val
end

local function round(val)
    return math.floor(val + 0.5)
end

local function scaleToneCurve(curve, factor)
    if not curve or #curve < 4 then
        return { 0, 0, 255, 255 }
    end
    local scaled = {}
    for i = 1, #curve, 2 do
        local x = curve[i]
        local y = curve[i + 1]
        local blendedY = x + (y - x) * factor
        scaled[i] = x
        scaled[i + 1] = clamp(round(blendedY), 0, 255)
    end
    return scaled
end

local function buildDevelopSettings(stock, options)
    local factor = (options.intensity or 100) / 100.0
    local isBW = stock.ConvertToGrayscale and true or false

    local settings = {
        ConvertToGrayscale = isBW,

        EnableToneCurve      = true,
        ToneCurvePV2012      = scaleToneCurve(stock.ToneCurvePV2012, factor),
        ToneCurvePV2012Red   = isBW and LINEAR_CURVE or scaleToneCurve(stock.ToneCurvePV2012Red, factor),
        ToneCurvePV2012Green = isBW and LINEAR_CURVE or scaleToneCurve(stock.ToneCurvePV2012Green, factor),
        ToneCurvePV2012Blue  = isBW and LINEAR_CURVE or scaleToneCurve(stock.ToneCurvePV2012Blue, factor),

        Contrast2012   = clamp(round((stock.Contrast or 0) * factor), -100, 100),
        Highlights2012 = clamp(round((stock.Highlights or 0) * factor), -100, 100),
        Shadows2012    = clamp(round((stock.Shadows or 0) * factor), -100, 100),
        Whites2012     = clamp(round((stock.Whites or 0) * factor), -100, 100),
        Blacks2012     = clamp(round((stock.Blacks or 0) * factor), -100, 100),
        Saturation     = isBW and 0 or clamp(round((stock.Saturation or 0) * factor), -100, 100),
        Vibrance       = isBW and 0 or clamp(round((stock.Vibrance or 0) * factor), -100, 100),
        Clarity2012    = clamp(round((stock.Clarity or 0) * factor), -100, 100),
        Dehaze         = clamp(round((stock.Dehaze or 0) * factor), -100, 100),

        ColorGradeShadowHue    = isBW and 0 or (stock.ColorGradeShadowHue or 0),
        ColorGradeShadowSat    = isBW and 0 or clamp(round((stock.ColorGradeShadowSat or 0) * factor), 0, 100),
        ColorGradeMidtoneHue   = isBW and 0 or (stock.ColorGradeMidtoneHue or 0),
        ColorGradeMidtoneSat   = isBW and 0 or clamp(round((stock.ColorGradeMidtoneSat or 0) * factor), 0, 100),
        ColorGradeHighlightHue = isBW and 0 or (stock.ColorGradeHighlightHue or 0),
        ColorGradeHighlightSat = isBW and 0 or clamp(round((stock.ColorGradeHighlightSat or 0) * factor), 0, 100),
        ColorGradeBlending     = stock.ColorGradeBlending or 50,
        ColorGradeGlobalHue    = isBW and 0 or (stock.ColorGradeGlobalHue or 0),
        ColorGradeGlobalSat    = isBW and 0 or clamp(round((stock.ColorGradeGlobalSat or 0) * factor), 0, 100),
    }

    if options.applyGrain then
        settings.GrainAmount    = clamp(round((stock.GrainAmount or 0) * factor), 0, 100)
        settings.GrainSize      = stock.GrainSize or 25
        settings.GrainFrequency = stock.GrainFrequency or 50
    else
        settings.GrainAmount = 0
    end

    return settings
end

local function snapshotOriginalSettings(photo)
    local id = photo.localIdentifier
    if backupSettings[id] then return end

    local current = photo:getDevelopSettings()
    if not current then return end

    local saved = {}
    for _, key in ipairs(MANAGED_KEYS) do
        if current[key] ~= nil then
            saved[key] = current[key]
        end
    end
    backupSettings[id] = saved
end

local function updateSelectionSummary(props)
    local catalog = LrApplication.activeCatalog()
    local photos = catalog:getTargetPhotos()
    local count = #photos

    if count == 0 then
        props.targetSummary = "No photos selected"
    elseif count == 1 then
        local name = photos[1]:getFormattedMetadata("fileName") or "1 photo"
        props.targetSummary = "Target: " .. name
    else
        props.targetSummary = string.format("Target: %d selected photos", count)
    end
end

local function applyFilmStock(stockName, props)
    if isApplying or not stockName then return end

    local stock = FilmStocks[stockName]
    if not stock or not stock.ToneCurvePV2012 then
        props.statusText = "Invalid stock definition: " .. tostring(stockName)
        return
    end

    local catalog = LrApplication.activeCatalog()
    local photos = catalog:getTargetPhotos()
    if #photos == 0 then
        props.statusText = "Select at least one photo first."
        return
    end

    isApplying = true
    lastAppliedFilm = stockName
    props.statusText = string.format("Applying %s to %d photo(s)...", stockName, #photos)

    local intensityVal = round(props.intensity or 100)
    local settings = buildDevelopSettings(stock, {
        intensity  = intensityVal,
        applyGrain = props.applyGrain,
    })
    local historyLabel = string.format("Film Emulation: %s (%d%%)", stockName, intensityVal)

    LrTasks.startAsyncTask(function()
        for _, photo in ipairs(photos) do
            snapshotOriginalSettings(photo)
        end

        local status = catalog:withWriteAccessDo(
            historyLabel,
            function()
                for _, photo in ipairs(photos) do
                    photo:applyDevelopSettings(settings, historyLabel)
                end
            end,
            { timeout = 15 }
        )

        isApplying = false

        if status == "executed" then
            props.statusText = string.format("Applied %s (%d%%) to %d photo(s).", stockName, intensityVal, #photos)
        else
            props.statusText = "Write skipped (" .. tostring(status) .. "). Try again."
        end

        updateSelectionSummary(props)
    end)
end

local function revertSelectedPhotos(props)
    if isApplying then return end

    local catalog = LrApplication.activeCatalog()
    local photos = catalog:getTargetPhotos()
    if #photos == 0 then
        props.statusText = "No photos selected to revert."
        return
    end

    local toRestore = {}
    for _, photo in ipairs(photos) do
        local saved = backupSettings[photo.localIdentifier]
        if saved then
            table.insert(toRestore, { photo = photo, settings = saved })
        end
    end

    if #toRestore == 0 then
        props.statusText = "No prior state saved for current selection."
        return
    end

    isApplying = true
    props.statusText = "Reverting to original settings..."

    LrTasks.startAsyncTask(function()
        local status = catalog:withWriteAccessDo(
            "Revert Film Emulation",
            function()
                for _, item in ipairs(toRestore) do
                    item.photo:applyDevelopSettings(item.settings, "Revert Film Emulation")
                end
            end,
            { timeout = 15 }
        )

        isApplying = false

        if status == "executed" then
            props.statusText = string.format("Reverted %d photo(s) to pre-plugin state.", #toRestore)
        else
            props.statusText = "Could not revert (" .. tostring(status) .. ")."
        end
    end)
end

local function createVirtualCopies(props)
    if isApplying then return end

    local catalog = LrApplication.activeCatalog()
    local photos = catalog:getTargetPhotos()
    if #photos == 0 then
        props.statusText = "Select a photo first to create a virtual copy."
        return
    end

    isApplying = true
    props.statusText = "Creating virtual copy..."

    LrTasks.startAsyncTask(function()
        local copies = catalog:createVirtualCopies()
        local count = copies and #copies or 0
        isApplying = false

        if count > 0 then
            props.statusText = string.format("Created %d virtual copy(s) for A/B comparison.", count)
        else
            props.statusText = "Virtual copy created."
        end

        updateSelectionSummary(props)
    end)
end

local function startSliderWatcher(props)
    LrTasks.startAsyncTask(function()
        local prevIntensity = round(props.intensity or 100)
        local prevGrain = props.applyGrain

        while isWindowOpen do
            LrTasks.sleep(0.15)
            if not isWindowOpen then break end

            local curIntensity = round(props.intensity or 100)
            local curGrain = props.applyGrain

            if curIntensity ~= prevIntensity or curGrain ~= prevGrain then
                prevIntensity = curIntensity
                prevGrain = curGrain

                LrTasks.sleep(0.12)
                if round(props.intensity or 100) == curIntensity and props.applyGrain == curGrain then
                    if lastAppliedFilm and not isApplying then
                        applyFilmStock(lastAppliedFilm, props)
                    end
                end
            end
        end
    end)
end

local function showFloatingWindow()
    if isWindowOpen and activeDialogProps then
        updateSelectionSummary(activeDialogProps)
        return
    end

    LrFunctionContext.callWithContext("FilmEmulationFloatingDialog", function(context)
        local f = LrView.osFactory()
        local props = LrBinding.makePropertyTable(context)
        activeDialogProps = props
        isWindowOpen = true

        props.currentFilm   = "Kodak Portra 400"
        props.description   = FilmStocks["Kodak Portra 400"].description
        props.intensity     = 100
        props.applyGrain    = true
        props.statusText    = "Ready (floating — click photo to zoom/pan)"
        props.targetSummary = ""

        updateSelectionSummary(props)
        startSliderWatcher(props)

        local function makeFilmButton(stockName)
            local stock = FilmStocks[stockName]
            return f:push_button {
                title = stock.short or stockName,
                width = 115,
                action = function()
                    props.currentFilm = stockName
                    props.description = stock.description or ""
                    applyFilmStock(stockName, props)
                end,
            }
        end

        local function buildStockGrid(stockList)
            local rows = {}
            local cols = 3
            for i = 1, #stockList, cols do
                local rowItems = { spacing = f:control_spacing() }
                for c = 0, cols - 1 do
                    local name = stockList[i + c]
                    if name then
                        table.insert(rowItems, makeFilmButton(name))
                    end
                end
                table.insert(rows, f:row(rowItems))
            end
            return f:column {
                spacing = 4,
                unpack(rows),
            }
        end

        local columnChildren = {
            bind_to_object = props,
            spacing = f:control_spacing(),

            f:row {
                fill_horizontal = 1,
                f:static_text {
                    title = "Click a film stock to apply instantly",
                    font = "<system/bold>",
                },
                f:spacer { fill_horizontal = 1 },
                f:static_text {
                    title = LrView.bind "targetSummary",
                    font = "<system/small>",
                },
                f:push_button {
                    title = "Refresh",
                    action = function()
                        updateSelectionSummary(props)
                        props.statusText = "Updated target selection."
                    end,
                },
            },
        }

        for _, category in ipairs(FilmStocks.categories) do
            local mfrRows = { spacing = 6 }
            for _, mfr in ipairs(category.manufacturers) do
                table.insert(mfrRows, f:row {
                    spacing = f:control_spacing(),
                    f:static_text {
                        title = mfr.name .. ":",
                        width = 80,
                        alignment = "right",
                        font = "<system/bold>",
                    },
                    buildStockGrid(mfr.stocks),
                })
            end

            table.insert(columnChildren, f:group_box {
                title = category.title,
                fill_horizontal = 1,
                f:column(mfrRows),
            })
        end

        table.insert(columnChildren, f:group_box {
            title = "Adjustments & Workflow",
            fill_horizontal = 1,
            f:column {
                spacing = 8,

                f:row {
                    spacing = f:control_spacing(),
                    f:static_text {
                        title = "Intensity:",
                        width = 65,
                        alignment = "right",
                    },
                    f:slider {
                        value = LrView.bind "intensity",
                        min = 0,
                        max = 150,
                        integral = true,
                        width = 230,
                    },
                    f:static_text {
                        title = LrView.bind {
                            key = "intensity",
                            transform = function(v)
                                return string.format("%d%%", round(v or 100))
                            end,
                        },
                        width = 45,
                    },
                    f:push_button {
                        title = "Reset 100%",
                        action = function()
                            props.intensity = 100
                        end,
                    },
                },

                f:row {
                    spacing = f:control_spacing(),
                    f:checkbox {
                        title = "Include Film Grain",
                        value = LrView.bind "applyGrain",
                    },
                    f:spacer { fill_horizontal = 1 },
                    f:push_button {
                        title = "New Virtual Copy",
                        action = function()
                            createVirtualCopies(props)
                        end,
                    },
                    f:push_button {
                        title = "Revert Original",
                        action = function()
                            revertSelectedPhotos(props)
                        end,
                    },
                },
            },
        })

        table.insert(columnChildren, f:group_box {
            title = "Current Film Stock",
            fill_horizontal = 1,
            f:column {
                spacing = 4,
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
                    width_in_chars = 58,
                    height_in_lines = 2,
                },
            },
        })

        table.insert(columnChildren, f:row {
            fill_horizontal = 1,
            f:static_text {
                title = LrView.bind "statusText",
                font = "<system/small>",
                fill_horizontal = 1,
            },
            f:push_button {
                title = "Re-Apply",
                action = function()
                    applyFilmStock(props.currentFilm, props)
                end,
            },
        })

        local contents = f:column(columnChildren)

        LrDialogs.presentFloatingDialog(_PLUGIN, {
            title = "Film Emulation",
            contents = contents,
            save_frame = "FilmEmulationFloatingFrame",
            onClosed = function()
                isWindowOpen = false
                activeDialogProps = nil
            end,
        })
    end)
end

LrTasks.startAsyncTask(showFloatingWindow)