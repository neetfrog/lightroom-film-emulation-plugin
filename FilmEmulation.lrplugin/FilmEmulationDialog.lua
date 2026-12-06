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
local beforeAfterState = {}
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

local function getStockSequence()
    local seq = {}
    local seen = {}
    for _, category in ipairs(FilmStocks.categories or {}) do
        for _, mfr in ipairs(category.manufacturers or {}) do
            for _, stockName in ipairs(mfr.stocks or {}) do
                if FilmStocks[stockName] and not seen[stockName] then
                    seen[stockName] = true
                    table.insert(seq, stockName)
                end
            end
        end
    end
    return seq
end

local stockSequence = getStockSequence()

local function getStockIndex(stockName)
    for i, name in ipairs(stockSequence) do
        if name == stockName then
            return i
        end
    end
    return 1
end

local function scaleToneCurve(curve, factor, fadeOffset)
    if not curve or #curve < 4 then
        curve = { 0, 0, 255, 255 }
    end
    local fade = fadeOffset or 0
    local out = {}
    for i = 1, #curve, 2 do
        local x = curve[i]
        local y = curve[i + 1]
        local val = x + (y - x) * factor

        if fade ~= 0 and x < 96 then
            val = val + (fade * (1.0 - (x / 96.0)))
        end

        out[i] = x
        out[i + 1] = clamp(round(val), 0, 255)
    end
    return out
end

local function shiftChannelCurve(curve, delta)
    local pts = {}
    for i = 1, #curve, 2 do
        table.insert(pts, { x = curve[i], y = curve[i + 1] })
    end

    local hasMid = false
    for _, p in ipairs(pts) do
        if p.x >= 110 and p.x <= 145 then
            hasMid = true
            break
        end
    end
    if not hasMid then
        table.insert(pts, { x = 128, y = 128 })
        table.sort(pts, function(a, b) return a.x < b.x end)
    end

    local out = {}
    for _, p in ipairs(pts) do
        local x = p.x
        local y = p.y
        if delta ~= 0 and x > 0 and x < 255 then
            local weight = math.exp(-((x - 140) / 85) ^ 2)
            y = y + (delta * weight)
        end
        table.insert(out, x)
        table.insert(out, clamp(round(y), 0, 255))
    end
    return out
end

local function buildDevelopSettings(stock, options)
    local factor = (options.intensity or 100) / 100.0
    local fadeOffset = options.fade or 0
    local isBW = stock.ConvertToGrayscale and true or false
    local warmth = isBW and 0 or (options.warmth or 0)

    local redCurve  = isBW and LINEAR_CURVE or scaleToneCurve(stock.ToneCurvePV2012Red, factor, 0)
    local greenCurve = isBW and LINEAR_CURVE or scaleToneCurve(stock.ToneCurvePV2012Green, factor, 0)
    local blueCurve = isBW and LINEAR_CURVE or scaleToneCurve(stock.ToneCurvePV2012Blue, factor, 0)

    if not isBW and warmth ~= 0 then
        redCurve  = shiftChannelCurve(redCurve, warmth * 0.45)
        blueCurve = shiftChannelCurve(blueCurve, -warmth * 0.85)
    end

    local settings = {
        ConvertToGrayscale = isBW,

        EnableToneCurve      = true,
        ToneCurvePV2012      = scaleToneCurve(stock.ToneCurvePV2012, factor, fadeOffset),
        ToneCurvePV2012Red   = redCurve,
        ToneCurvePV2012Green = greenCurve,
        ToneCurvePV2012Blue  = blueCurve,

        Contrast2012   = clamp(round((stock.Contrast or 0) * factor), -100, 100),
        Highlights2012 = clamp(round((stock.Highlights or 0) * factor), -100, 100),
        Shadows2012    = clamp(round((stock.Shadows or 0) * factor), -100, 100),
        Whites2012     = clamp(round((stock.Whites or 0) * factor), -100, 100),
        Blacks2012     = clamp(round(((stock.Blacks or 0) * factor) + (fadeOffset * 0.4)), -100, 100),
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

local function getSelectionSignature(photos)
    if not photos or #photos == 0 then
        return "none"
    end
    local parts = { tostring(#photos) }
    for i, photo in ipairs(photos) do
        parts[i + 1] = tostring(photo.localIdentifier or i)
    end
    return table.concat(parts, ":")
end

local function updateSelectionSummary(props)
    local catalog = LrApplication.activeCatalog()
    local photos = catalog:getTargetPhotos()
    local count = #photos

    if count == 0 then
        props.targetSummary = "No photos selected"
    elseif count == 1 then
        local name = photos[1]:getFormattedMetadata("fileName") or "1 photo"
        props.targetSummary = name
    else
        props.targetSummary = string.format("%d photos selected", count)
    end

    return getSelectionSignature(photos)
end

local function applyFilmStock(stockName, props)
    if isApplying or not stockName then return end

    local stock = FilmStocks[stockName]
    if not stock or not stock.ToneCurvePV2012 then
        props.statusText = "Unknown stock: " .. tostring(stockName)
        return
    end

    props.currentFilm = stockName
    props.description = stock.description or ""

    local catalog = LrApplication.activeCatalog()
    local photos = catalog:getTargetPhotos()
    if #photos == 0 then
        props.statusText = "Select at least one photo first."
        return
    end

    isApplying = true
    lastAppliedFilm = stockName
    props.statusText = string.format("Applying %s...", stockName)

    local intensityVal = round(props.intensity or 100)
    local fadeVal = round(props.fade or 0)
    local warmthVal = round(props.warmth or 0)
    local settings = buildDevelopSettings(stock, {
        intensity  = intensityVal,
        fade       = fadeVal,
        warmth     = warmthVal,
        applyGrain = props.applyGrain,
    })
    local historyLabel = string.format(
        "Film Emulation: %s (%d%%, Fade %+d, Curve %+d)",
        stockName, intensityVal, fadeVal, warmthVal
    )

    LrTasks.startAsyncTask(function()
        for _, photo in ipairs(photos) do
            snapshotOriginalSettings(photo)
        end

        local status = catalog:withWriteAccessDo(
            historyLabel,
            function()
                for _, photo in ipairs(photos) do
                    photo:applyDevelopSettings(settings, historyLabel)
                    beforeAfterState[photo.localIdentifier] = "after"
                end
            end,
            { timeout = 15 }
        )

        isApplying = false

        if status == "executed" then
            props.statusText = string.format(
                "%s • %d%% • Fade %+d • Curve %+d (%d photo%s)",
                stockName, intensityVal, fadeVal, warmthVal, #photos, #photos == 1 and "" or "s"
            )
        else
            props.statusText = "Write skipped (" .. tostring(status) .. ")"
        end

        updateSelectionSummary(props)
    end)
end

local function toggleBeforeAfter(props)
    if isApplying then return end

    local catalog = LrApplication.activeCatalog()
    local photos = catalog:getTargetPhotos()
    if #photos == 0 then
        props.statusText = "Select at least one photo first."
        return
    end

    local stockName = lastAppliedFilm or props.currentFilm
    local stock = stockName and FilmStocks[stockName]
    local intensityVal = round(props.intensity or 100)
    local fadeVal = round(props.fade or 0)
    local warmthVal = round(props.warmth or 0)
    local afterSettings = stock and buildDevelopSettings(stock, {
        intensity  = intensityVal,
        fade       = fadeVal,
        warmth     = warmthVal,
        applyGrain = props.applyGrain,
    }) or nil

    local actions = {}
    local showBeforeCount = 0
    local showAfterCount = 0

    for _, photo in ipairs(photos) do
        local id = photo.localIdentifier
        local savedBefore = backupSettings[id]
        local currentlyAfter = (beforeAfterState[id] ~= "before")

        if currentlyAfter and savedBefore then
            table.insert(actions, { photo = photo, settings = savedBefore, nextMode = "before" })
            showBeforeCount = showBeforeCount + 1
        elseif afterSettings then
            if not savedBefore then
                snapshotOriginalSettings(photo)
            end
            table.insert(actions, { photo = photo, settings = afterSettings, nextMode = "after" })
            showAfterCount = showAfterCount + 1
        end
    end

    if #actions == 0 then
        props.statusText = "No Before/After state available for selection."
        return
    end

    isApplying = true
    local targetMode = (showBeforeCount >= showAfterCount) and "before" or "after"
    local label = targetMode == "before" and "Before/After: Before" or "Before/After: After"
    props.statusText = targetMode == "before"
        and "Switching to Before (original snapshot)..."
        or string.format("Switching to After (%s)...", stockName)

    LrTasks.startAsyncTask(function()
        local status = catalog:withWriteAccessDo(
            label,
            function()
                for _, item in ipairs(actions) do
                    item.photo:applyDevelopSettings(item.settings, label)
                    beforeAfterState[item.photo.localIdentifier] = item.nextMode
                end
            end,
            { timeout = 15 }
        )

        isApplying = false

        if status == "executed" then
            if targetMode == "before" then
                props.statusText = string.format("Showing Before (%d photo(s)). Click Before/After for After.", #actions)
            else
                props.statusText = string.format("Showing After: %s (%d photo(s)).", stockName, #actions)
            end
        else
            props.statusText = "Before/After skipped (" .. tostring(status) .. ")"
        end
    end)
end

local function cycleFilmStock(delta, props)
    if #stockSequence == 0 then return end
    local idx = getStockIndex(props.currentFilm)
    local nextIdx = ((idx - 1 + delta) % #stockSequence) + 1
    applyFilmStock(stockSequence[nextIdx], props)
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
        props.statusText = "No saved original state for selection."
        return
    end

    isApplying = true
    props.statusText = "Reverting original settings..."

    LrTasks.startAsyncTask(function()
        local status = catalog:withWriteAccessDo(
            "Revert Film Emulation",
            function()
                for _, item in ipairs(toRestore) do
                    item.photo:applyDevelopSettings(item.settings, "Revert Film Emulation")
                    beforeAfterState[item.photo.localIdentifier] = "before"
                end
            end,
            { timeout = 15 }
        )

        isApplying = false

        if status == "executed" then
            props.statusText = string.format("Reverted %d photo(s).", #toRestore)
        else
            props.statusText = "Revert skipped (" .. tostring(status) .. ")"
        end
    end)
end

local function createVirtualCopies(props)
    if isApplying then return end

    local catalog = LrApplication.activeCatalog()
    local photos = catalog:getTargetPhotos()
    if #photos == 0 then
        props.statusText = "Select a photo first."
        return
    end

    isApplying = true
    props.statusText = "Creating virtual copy..."

    LrTasks.startAsyncTask(function()
        local copies = catalog:createVirtualCopies()
        local count = copies and #copies or 0
        isApplying = false
        props.statusText = count > 0
            and string.format("Created %d virtual copy(s). Click the photo in the filmstrip and press \\ for Before-After.", count)
            or "Virtual copy created. Click the photo in the filmstrip and press \\ for Before-After."
        updateSelectionSummary(props)
    end)
end

local function startWindowWatcher(props, initialSig)
    LrTasks.startAsyncTask(function()
        local prevIntensity = round(props.intensity or 100)
        local prevFade = round(props.fade or 0)
        local prevWarmth = round(props.warmth or 0)
        local prevGrain = props.applyGrain
        local prevSig = initialSig or "none"

        while isWindowOpen do
            LrTasks.sleep(0.25)
            if not isWindowOpen then break end

            local catalog = LrApplication.activeCatalog()
            local photos = catalog:getTargetPhotos()
            local curSig = getSelectionSignature(photos)
            if curSig ~= prevSig then
                prevSig = curSig
                updateSelectionSummary(props)
            end

            local curIntensity = round(props.intensity or 100)
            local curFade = round(props.fade or 0)
            local curWarmth = round(props.warmth or 0)
            local curGrain = props.applyGrain

            if curIntensity ~= prevIntensity or curFade ~= prevFade or curWarmth ~= prevWarmth or curGrain ~= prevGrain then
                prevIntensity = curIntensity
                prevFade = curFade
                prevWarmth = curWarmth
                prevGrain = curGrain

                LrTasks.sleep(0.12)
                if round(props.intensity or 100) == curIntensity
                    and round(props.fade or 0) == curFade
                    and round(props.warmth or 0) == curWarmth
                    and props.applyGrain == curGrain then
                    if lastAppliedFilm and not isApplying then
                        applyFilmStock(lastAppliedFilm, props)
                    end
                end
            end
        end
    end)
end

local function makeStockButton(f, stockName, props)
    local stock = FilmStocks[stockName]
    local shortName = stock.short or stockName

    return f:push_button {
        title = LrView.bind {
            key = "currentFilm",
            transform = function(current)
                if current == stockName then
                    return "▶ " .. shortName
                end
                return shortName
            end,
        },
        width = 112,
        action = function()
            applyFilmStock(stockName, props)
        end,
    }
end

local function makeManufacturerBlock(f, mfr, props)
    local rows = {}
    local cols = 3
    for i = 1, #mfr.stocks, cols do
        local buttons = { spacing = 4 }
        for c = 0, cols - 1 do
            local name = mfr.stocks[i + c]
            if name then
                table.insert(buttons, makeStockButton(f, name, props))
            end
        end
        table.insert(rows, f:row(buttons))
    end

    local blockItems = { spacing = 2 }
    table.insert(blockItems, f:static_text {
        title = mfr.name,
        font = "<system/bold>",
    })
    for _, r in ipairs(rows) do
        table.insert(blockItems, r)
    end

    return f:column(blockItems)
end

local function makeCategoryBox(f, category, props)
    local title = string.gsub(category.title, "&", "and")
    local boxChildren = { spacing = 5 }

    for _, mfr in ipairs(category.manufacturers or {}) do
        table.insert(boxChildren, makeManufacturerBlock(f, mfr, props))
    end

    return f:group_box {
        title = title,
        fill_horizontal = 1,
        f:column(boxChildren),
    }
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

        props.currentFilm   = stockSequence[1] or "Kodak Portra 400"
        props.description   = (FilmStocks[props.currentFilm] and FilmStocks[props.currentFilm].description) or ""
        props.intensity     = 100
        props.fade          = 0
        props.warmth        = 0
        props.applyGrain    = true
        props.statusText    = "Ready"
        props.targetSummary = ""

        local initialSig = updateSelectionSummary(props)
        startWindowWatcher(props, initialSig)

        local rootItems = {
            bind_to_object = props,
            spacing = 4,

            -- 1. Target Photo Header
            f:row {
                spacing = 6,
                fill_horizontal = 1,
                f:static_text {
                    title = "Photo:",
                    font = "<system/bold>",
                },
                f:static_text {
                    title = LrView.bind "targetSummary",
                    width = 310,
                },
            },
        }

        -- 2. Color Films & Black and White Films
        for _, category in ipairs(FilmStocks.categories or {}) do
            table.insert(rootItems, makeCategoryBox(f, category, props))
        end

        -- 3. Active Preset + Prev/Next Cycling
        table.insert(rootItems, f:group_box {
            title = "Selected Preset",
            fill_horizontal = 1,
            f:column {
                spacing = 3,
                f:row {
                    spacing = 6,
                    f:static_text {
                        title = LrView.bind {
                            key = "currentFilm",
                            transform = function(v)
                                local idx = getStockIndex(v)
                                return string.format("%s (%d/%d)", v or "—", idx, #stockSequence)
                            end,
                        },
                        font = "<system/bold>",
                        width = 192,
                    },
                    f:push_button {
                        title = "◀ Prev",
                        width = 66,
                        action = function()
                            cycleFilmStock(-1, props)
                        end,
                    },
                    f:push_button {
                        title = "Next ▶",
                        width = 66,
                        action = function()
                            cycleFilmStock(1, props)
                        end,
                    },
                },
                f:static_text {
                    title = LrView.bind "description",
                    width = 336,
                    height_in_lines = 1,
                },
            },
        })

        -- 4. Adjustments & Actions
        table.insert(rootItems, f:group_box {
            title = "Adjustments and Actions",
            fill_horizontal = 1,
            f:column {
                spacing = 4,

                -- Intensity
                f:row {
                    spacing = 6,
                    f:static_text {
                        title = "Intensity",
                        width = 64,
                    },
                    f:slider {
                        value = LrView.bind "intensity",
                        min = 0,
                        max = 150,
                        integral = true,
                        width = 152,
                    },
                    f:static_text {
                        title = LrView.bind {
                            key = "intensity",
                            transform = function(v)
                                return string.format("%d%%", round(v or 100))
                            end,
                        },
                        width = 38,
                        alignment = "right",
                    },
                    f:push_button {
                        title = "Reset",
                        width = 72,
                        action = function()
                            props.intensity = 100
                        end,
                    },
                },

                -- Fade
                f:row {
                    spacing = 6,
                    f:static_text {
                        title = "Fade",
                        width = 64,
                    },
                    f:slider {
                        value = LrView.bind "fade",
                        min = -20,
                        max = 45,
                        integral = true,
                        width = 152,
                    },
                    f:static_text {
                        title = LrView.bind {
                            key = "fade",
                            transform = function(v)
                                local val = round(v or 0)
                                return val == 0 and "0" or string.format("%+d", val)
                            end,
                        },
                        width = 38,
                        alignment = "right",
                    },
                    f:push_button {
                        title = "Reset",
                        width = 72,
                        action = function()
                            props.fade = 0
                        end,
                    },
                },

                -- Curve Temp Slider
                f:row {
                    spacing = 6,
                    f:static_text {
                        title = "Curve Temp",
                        width = 64,
                    },
                    f:slider {
                        value = LrView.bind "warmth",
                        min = -30,
                        max = 30,
                        integral = true,
                        width = 152,
                    },
                    f:static_text {
                        title = LrView.bind {
                            key = "warmth",
                            transform = function(v)
                                local val = round(v or 0)
                                return val == 0 and "0" or string.format("%+d", val)
                            end,
                        },
                        width = 38,
                        alignment = "right",
                    },
                    f:push_button {
                        title = "Reset",
                        width = 72,
                        action = function()
                            props.warmth = 0
                        end,
                    },
                },

                -- Grain & Actions
                f:row {
                    spacing = 4,
                    f:checkbox {
                        title = "Grain",
                        value = LrView.bind "applyGrain",
                    },
                    f:push_button {
                        title = "Before/After",
                        width = 78,
                        action = function()
                            toggleBeforeAfter(props)
                        end,
                    },
                    f:push_button {
                        title = "Virtual Copy",
                        width = 76,
                        action = function()
                            createVirtualCopies(props)
                        end,
                    },
                    f:push_button {
                        title = "Revert",
                        width = 50,
                        action = function()
                            revertSelectedPhotos(props)
                        end,
                    },
                    f:push_button {
                        title = "Re-Apply",
                        width = 58,
                        action = function()
                            applyFilmStock(props.currentFilm, props)
                        end,
                    },
                },
            },
        })

        -- 5. Status Line
        table.insert(rootItems, f:static_text {
            title = LrView.bind "statusText",
            font = "<system/small>",
            width = 344,
        })

        LrDialogs.presentFloatingDialog(_PLUGIN, {
            title = "Film Emulation",
            contents = f:column(rootItems),
            save_frame = "FilmEmulationFloatingFrame_v3",
            onClosed = function()
                isWindowOpen = false
                activeDialogProps = nil
            end,
        })
    end)
end

LrTasks.startAsyncTask(showFloatingWindow)