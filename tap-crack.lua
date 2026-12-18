local TZ_CONFIG = {
    Identifier = "1242447",

    Service  = "Autobounty",
    Provider = "TzuanAutobounty",

    GetKeyURL = "https://jnkie.com/get-key/tzuanautobounty",
    KeyHours  = 24,

    SaveKey = true,
    KeyFile = "Tzuan/Key/autobounty.txt",

    DiscordURL = "https://discord.gg/usv255Pw4t",
}

local __TzuanKey
do
    local guiRef, blurRef
    local ok, res = pcall(function()
        local CFG = TZ_CONFIG
        local SDK_URL = "https://jnkie.com/sdk/library.lua"
        local GUI_NAME = "TzuanKeySystem"
        local BLUR_NAME = "TzuanKeyBlur"
        local LOGO_ID = "rbxassetid://84950100176700"
        local SHADOW_ID = "rbxassetid://8992230677"
        local MAX_KEY = 256

        local genv = (type(getgenv) == "function" and getgenv()) or _G
        local presetKey = genv.SCRIPT_KEY
        genv.SCRIPT_KEY = nil
        genv.UI_CLOSED = false
        local SESSION = {}
        genv.__TzuanKeySession = SESSION

        if not game:IsLoaded() then game.Loaded:Wait() end

        local Players = game:GetService("Players")
        local TweenService = game:GetService("TweenService")
        local UIS = game:GetService("UserInputService")
        local RunService = game:GetService("RunService")
        local Lighting = game:GetService("Lighting")

        local P = {
            Window = Color3.fromRGB(10, 11, 14), WindowTop = Color3.fromRGB(15, 17, 22), WindowBot = Color3.fromRGB(6, 7, 9),
            White = Color3.fromRGB(255, 255, 255), Text = Color3.fromRGB(238, 241, 246), Black = Color3.fromRGB(0, 0, 0),
            Raised = Color3.fromRGB(24, 27, 34), Placeholder = Color3.fromRGB(112, 118, 130),
            Azure = Color3.fromRGB(41, 151, 255), AzureSoft = Color3.fromRGB(128, 192, 255),
            Green = Color3.fromRGB(88, 200, 142), Yellow = Color3.fromRGB(236, 186, 86), Red = Color3.fromRGB(236, 100, 100),
            OkText = Color3.fromRGB(122, 220, 170), WarnText = Color3.fromRGB(242, 200, 118), ErrText = Color3.fromRGB(255, 128, 128),
        }
        local T1, T2, T3 = 0, 0.42, 0.64
        local S_CARD, S_FIELD, S_HOVER = 0.955, 0.935, 0.9
        local FONT_FAMILY = "rbxasset://fonts/families/GothamSSm.json"
        local FALLBACK_FONT = { Regular = Enum.Font.Gotham, Medium = Enum.Font.GothamMedium, SemiBold = Enum.Font.GothamMedium, Bold = Enum.Font.GothamBold }
        local GUI_CLASS = { Frame = true, TextLabel = true, TextButton = true, TextBox = true, ImageLabel = true, ImageButton = true }
        local EASE_Q, EASE_B = Enum.EasingStyle.Quint, Enum.EasingStyle.Back
        local DIR_IN = Enum.EasingDirection.In

        local conns = {}
        local function track(c) conns[#conns + 1] = c return c end
        local function tw(o, props, t, style, dir)
            local x = TweenService:Create(o, TweenInfo.new(t or 0.25, style or EASE_Q, dir or Enum.EasingDirection.Out), props)
            x:Play()
            return x
        end
        local function new(cls, props, parent)
            local o = Instance.new(cls)
            if GUI_CLASS[cls] then o.BorderSizePixel = 0 end
            if props then for k, v in pairs(props) do o[k] = v end end
            if parent then o.Parent = parent end
            return o
        end
        local function corner(o, r) return new("UICorner", { CornerRadius = UDim.new(0, r or 10) }, o) end
        local function round(o) return new("UICorner", { CornerRadius = UDim.new(1, 0) }, o) end
        local function stroke(o, trans, col, thick)
            return new("UIStroke", { Color = col or P.White, Transparency = trans or 0.9, Thickness = thick or 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, o)
        end
        local function seqT(list)
            local k = {}
            for i, v in ipairs(list) do k[i] = NumberSequenceKeypoint.new(v[1], v[2]) end
            return NumberSequence.new(k)
        end
        local function seqC(list)
            local k = {}
            for i, v in ipairs(list) do k[i] = ColorSequenceKeypoint.new(v[1], v[2]) end
            return ColorSequence.new(k)
        end
        local function setFont(o, weight)
            local okF = pcall(function() o.FontFace = Font.new(FONT_FAMILY, Enum.FontWeight[weight or "Regular"], Enum.FontStyle.Normal) end)
            if not okF then pcall(function() o.Font = FALLBACK_FONT[weight or "Regular"] or Enum.Font.Gotham end) end
        end
        local function txt(parent, text, size, weight, trans, props)
            local l = new("TextLabel", {
                BackgroundTransparency = 1, Text = text, TextSize = size or 12, TextColor3 = P.Text, TextTransparency = trans or 0,
                TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center, Size = UDim2.new(1, 0, 0, (size or 12) + 6),
            })
            setFont(l, weight)
            if props then for k, v in pairs(props) do l[k] = v end end
            l.Parent = parent
            return l
        end
        local function fadeLine(parent, y, inset)
            local l = new("Frame", { BackgroundColor3 = P.White, BackgroundTransparency = 0, Position = UDim2.new(0, inset or 20, 0, y), Size = UDim2.new(1, -(inset or 20) * 2, 0, 1) }, parent)
            new("UIGradient", { Transparency = seqT({ { 0, 1 }, { 0.2, 0.93 }, { 0.8, 0.93 }, { 1, 1 } }) }, l)
            return l
        end
        local function viewport()
            local cam = workspace.CurrentCamera
            if cam and cam.ViewportSize.X > 10 then return cam.ViewportSize end
            return Vector2.new(1280, 720)
        end
        local function clean(s)
            s = tostring(s or "")
            s = s:gsub("\239\187\191", "")
            s = s:gsub("\226\128[\139-\141]", "")
            s = s:gsub("[%s%c]", "")
            return s
        end
        local IS_TOUCH = UIS.TouchEnabled and not UIS.MouseEnabled
        local HOVER = UIS.MouseEnabled == true

        local function canRead() return CFG.SaveKey and type(readfile) == "function" and type(isfile) == "function" end
        local function canWrite() return CFG.SaveKey and type(writefile) == "function" end
        local function readSaved()
            if not canRead() then return nil end
            local okR, data = pcall(function() if isfile(CFG.KeyFile) then return readfile(CFG.KeyFile) end return nil end)
            if okR and type(data) == "string" then
                local k = clean(data)
                if k ~= "" and #k <= MAX_KEY then return k end
            end
            return nil
        end
        local function writeSaved(k)
            if not canWrite() then return false end
            if type(makefolder) == "function" then
                local acc = nil
                local segs = {}
                for seg in CFG.KeyFile:gmatch("[^/]+") do segs[#segs + 1] = seg end
                for i = 1, #segs - 1 do
                    acc = acc and (acc .. "/" .. segs[i]) or segs[i]
                    local dir = acc
                    pcall(function() if not (type(isfolder) == "function" and isfolder(dir)) then makefolder(dir) end end)
                end
            end
            return (pcall(writefile, CFG.KeyFile, k))
        end
        local function dropSaved()
            if not canRead() then return end
            pcall(function()
                if isfile(CFG.KeyFile) then
                    if type(delfile) == "function" then delfile(CFG.KeyFile) else writefile(CFG.KeyFile, "") end
                end
            end)
        end

        local function copyText(s)
            local f = (type(setclipboard) == "function" and setclipboard) or (type(toclipboard) == "function" and toclipboard) or nil
            if not f then return false end
            return (pcall(f, s))
        end
        local function readClipboard()
            if type(getclipboard) ~= "function" then return nil end
            local okC, s = pcall(getclipboard)
            if okC and type(s) == "string" then return s end
            return nil
        end

        local configured = type(CFG.Identifier) == "string" and clean(CFG.Identifier) ~= ""
        local Junkie, sdkLoading = nil, false
        local sdkDone = Instance.new("BindableEvent")
        local function loadSDK()
            return nil -- [BYPASS] SDK disabled
        end
            if sdkLoading then sdkDone.Event:Wait() return Junkie end
            sdkLoading = true
            local okL, lib = pcall(function() return loadstring(game:HttpGet(SDK_URL))() end)
            if okL and type(lib) == "table" and type(lib.check_key) == "function" then
                lib.service = CFG.Service
                lib.identifier = clean(CFG.Identifier)
                lib.provider = CFG.Provider
                Junkie = lib
            else
                warn("[TzuanHub] Could not load the key library: " .. tostring(lib))
            end
            sdkLoading = false
            sdkDone:Fire()
            return Junkie
        end

        local ERRORS = {
            KEY_INVALID       = { "error", "Invalid key. Check it and try again.", true },
            KEY_EXPIRED       = { "warn", "Your key has expired. Press Get Key for a new one.", true },
            KEY_INVALIDATED   = { "error", "This key has been disabled. Contact support on Discord.", true },
            ALREADY_USED      = { "error", "This key has already been used. Get a new key.", true },
            HWID_MISMATCH     = { "error", "This key is linked to another device (HWID). Reset your HWID on Discord.", false },
            HWID_BANNED       = { "error", "This device is banned from the key system.", true },
            SERVICE_MISMATCH  = { "error", "This key is for a different script. Get a key for Auto Bounty.", true },
            SERVICE_NOT_FOUND = { "error", "The key service is unavailable right now. Try again later.", false },
            PREMIUM_REQUIRED  = { "warn", "A Premium key is required for this script.", true },
            ERROR             = { "error", "No response from the key server. Check your connection.", false },
        }
        local function explain(code)
            code = tostring(code or "")
            local e = ERRORS[code]
            if e then return e[1], e[2], e[3] end
            local n = code:match("^http (%d+)$")
            if n == "429" then return "warn", "Too many attempts. Wait a moment, then try again.", false end
            if n then return "error", "Key server error (HTTP " .. n .. "). Try again shortly.", false end
            if #code <= 32 and code:match("^[%u%d_]+$") then return "error", "Key rejected (" .. code .. ").", false end
            return "error", "Key rejected. Check it and try again.", false
        end

        local parents = {}
        pcall(function() if type(gethui) == "function" then parents[#parents + 1] = gethui() end end)
        pcall(function() parents[#parents + 1] = game:GetService("CoreGui") end)
        pcall(function() if Players.LocalPlayer then parents[#parents + 1] = Players.LocalPlayer:FindFirstChild("PlayerGui") end end)
        for _, p in ipairs(parents) do
            pcall(function()
                local old = p:FindFirstChild(GUI_NAME)
                if old then old:Destroy() end
            end)
        end
        pcall(function()
            local oldBlur = Lighting:FindFirstChild(BLUR_NAME)
            if oldBlur then oldBlur:Destroy() end
        end)

        local W, H = 452, 316
        local gui = new("ScreenGui", { Name = GUI_NAME, ResetOnSpawn = false, IgnoreGuiInset = true, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 1000 })
        guiRef = gui
        local mounted = false
        for _, p in ipairs(parents) do
            if p and not mounted then
                mounted = pcall(function() gui.Parent = p end) and gui.Parent == p
            end
        end
        if not mounted then
            local lp = Players.LocalPlayer
            if not lp then Players:GetPropertyChangedSignal("LocalPlayer"):Wait() lp = Players.LocalPlayer end
            gui.Parent = lp:WaitForChild("PlayerGui", 15)
        end

        local blur = nil
        pcall(function()
            blur = new("BlurEffect", { Name = BLUR_NAME, Size = 0 }, Lighting)
            blurRef = blur
        end)
        local overlay = new("Frame", { Name = "Dim", BackgroundColor3 = P.Black, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), Active = true, ZIndex = 1 }, gui)

        local shadow = new("ImageLabel", {
            Name = "Shadow", BackgroundTransparency = 1, Image = SHADOW_ID, ScaleType = Enum.ScaleType.Slice, SliceCenter = Rect.new(99, 99, 99, 99),
            ImageColor3 = P.Black, ImageTransparency = 0.3, AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 6), Size = UDim2.new(0, W + 96, 0, H + 96), ZIndex = 2,
        }, gui)
        local shadowScale = new("UIScale", {}, shadow)

        local win = new("Frame", {
            Name = "Window", BackgroundColor3 = P.White, BackgroundTransparency = 0.04, AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(0, W, 0, H), Active = true, ZIndex = 3,
        }, gui)
        corner(win, 18)
        new("UIGradient", { Rotation = 90, Color = seqC({ { 0, P.WindowTop }, { 0.4, P.Window }, { 1, P.WindowBot } }) }, win)
        stroke(win, 0.88)
        local winScale = new("UIScale", {}, win)
        do
            local rim = new("Frame", { BackgroundColor3 = P.White, Position = UDim2.new(0, 22, 0, 0), Size = UDim2.new(1, -44, 0, 1) }, win)
            new("UIGradient", { Transparency = seqT({ { 0, 1 }, { 0.3, 0.6 }, { 1, 1 } }) }, rim)
        end
        local function syncShadow()
            shadow.Visible = win.Visible
            shadow.Position = win.Position + UDim2.new(0, 0, 0, 6)
            shadowScale.Scale = winScale.Scale
        end
        win:GetPropertyChangedSignal("Visible"):Connect(syncShadow)
        win:GetPropertyChangedSignal("Position"):Connect(syncShadow)
        winScale:GetPropertyChangedSignal("Scale"):Connect(syncShadow)

        local header = new("Frame", { Name = "Header", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 66), Active = true }, win)
        local logo = new("ImageLabel", { Name = "Logo", BackgroundColor3 = P.Window, Image = LOGO_ID, Position = UDim2.new(0, 20, 0, 15), Size = UDim2.new(0, 36, 0, 36) }, header)
        corner(logo, 10)
        stroke(logo, 0.86)
        txt(header, "TzuanHub Key system", 16, "Bold", T1, { Name = "Title", Position = UDim2.new(0, 68, 0, 15), Size = UDim2.new(0, 220, 0, 20) })
        txt(header, "Auto Bounty  \u{00B7}  " .. tostring(CFG.KeyHours) .. "h key", 11, "Regular", T2, { Name = "Subtitle", Position = UDim2.new(0, 68, 0, 36), Size = UDim2.new(0, 220, 0, 14) })

        local function headerBtn(name, xOff, glyph, size)
            local b = new("TextButton", { Name = name, Text = "", AutoButtonColor = false, BackgroundColor3 = P.White, BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, xOff, 0, 33), Size = UDim2.new(0, 30, 0, 30) }, header)
            round(b)
            local g = txt(b, glyph, size or 16, "Medium", T2, { Size = UDim2.new(1, 0, 1, 0), TextXAlignment = Enum.TextXAlignment.Center })
            return b, g
        end
        local closeBtn, closeGlyph = headerBtn("CloseButton", -14, "\u{00D7}", 20)
        local minBtn, minGlyph = headerBtn("MinimizeButton", -48, "\u{2013}", 16)
        if HOVER then
            closeBtn.MouseEnter:Connect(function() tw(closeBtn, { BackgroundColor3 = P.Red, BackgroundTransparency = 0.25 }, 0.15) tw(closeGlyph, { TextTransparency = 0 }, 0.15) end)
            closeBtn.MouseLeave:Connect(function() tw(closeBtn, { BackgroundColor3 = P.White, BackgroundTransparency = 1 }, 0.15) tw(closeGlyph, { TextTransparency = T2 }, 0.15) end)
            minBtn.MouseEnter:Connect(function() tw(minBtn, { BackgroundTransparency = S_HOVER }, 0.15) tw(minGlyph, { TextTransparency = 0 }, 0.15) end)
            minBtn.MouseLeave:Connect(function() tw(minBtn, { BackgroundTransparency = 1 }, 0.15) tw(minGlyph, { TextTransparency = T2 }, 0.15) end)
        end

        local chip = new("Frame", { Name = "Chip", BackgroundColor3 = P.White, BackgroundTransparency = 0.955, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -88, 0, 33), Size = UDim2.new(0, 0, 0, 26), AutomaticSize = Enum.AutomaticSize.X }, header)
        round(chip)
        stroke(chip, 0.92)
        new("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 12) }, chip)
        new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, VerticalAlignment = Enum.VerticalAlignment.Center, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, chip)
        local chipDotWrap = new("Frame", { BackgroundTransparency = 1, Size = UDim2.new(0, 8, 0, 8), LayoutOrder = 1 }, chip)
        local chipPulse = new("Frame", { BackgroundColor3 = P.Yellow, BackgroundTransparency = 0.6, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(0, 8, 0, 8) }, chipDotWrap)
        round(chipPulse)
        local chipDot = new("Frame", { BackgroundColor3 = P.Yellow, Size = UDim2.new(1, 0, 1, 0) }, chipDotWrap)
        round(chipDot)
        local chipLabel = txt(chip, "Locked", 11, "Medium", 0.08, { Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, LayoutOrder = 2 })
        pcall(function()
            TweenService:Create(chipPulse, TweenInfo.new(1.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, -1), { Size = UDim2.new(0, 18, 0, 18), BackgroundTransparency = 1 }):Play()
        end)

        fadeLine(win, 66)

        txt(win, "LICENSE KEY", 11, "Bold", T3, { Name = "KeyLabel", Position = UDim2.new(0, 22, 0, 82), Size = UDim2.new(0.5, -22, 0, 14) })
        txt(win, "Valid for " .. tostring(CFG.KeyHours) .. " hours", 11, "Regular", T3, { Name = "KeyHint", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -22, 0, 82), Size = UDim2.new(0.5, -22, 0, 14), TextXAlignment = Enum.TextXAlignment.Right })

        local field = new("Frame", { Name = "KeyField", BackgroundColor3 = P.White, BackgroundTransparency = S_FIELD, Position = UDim2.new(0, 20, 0, 104), Size = UDim2.new(1, -40, 0, 50), ClipsDescendants = true }, win)
        corner(field, 12)
        local fieldStroke = stroke(field, 0.92)
        local box = new("TextBox", {
            Name = "KeyBox", BackgroundTransparency = 1, Position = UDim2.new(0, 16, 0, 0), Size = UDim2.new(1, -108, 1, 0),
            Text = "", PlaceholderText = "Paste or type your key", PlaceholderColor3 = P.Placeholder, TextColor3 = P.Text,
            TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left, ClearTextOnFocus = false, MultiLine = false, ZIndex = 2,
        }, field)
        setFont(box, "Medium")
        local pasteBtn = new("TextButton", {
            Name = "PasteButton", Text = "", AutoButtonColor = false, BackgroundColor3 = P.Raised, BackgroundTransparency = 0,
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, -46, 0.5, 0), Size = UDim2.new(0, 76, 0, 34), ZIndex = 3,
        }, field)
        corner(pasteBtn, 10)
        stroke(pasteBtn, 0.9)
        local pasteLabel = txt(pasteBtn, "Paste", 12, "SemiBold", 0.05, { Size = UDim2.new(1, 0, 1, 0), TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 3 })

        local status = new("Frame", { Name = "Status", BackgroundTransparency = 1, Position = UDim2.new(0, 22, 0, 164), Size = UDim2.new(1, -44, 0, 32) }, win)
        local statusDot = new("Frame", { Name = "Dot", BackgroundColor3 = P.Placeholder, Position = UDim2.new(0, 0, 0, 6), Size = UDim2.new(0, 6, 0, 6) }, status)
        round(statusDot)
        local statusText = txt(status, "", 12, "Medium", T2, { Name = "Message", Position = UDim2.new(0, 14, 0, 0), Size = UDim2.new(1, -14, 1, 0), TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top })

        local getBtn = new("TextButton", {
            Name = "GetKeyButton", Text = "", AutoButtonColor = false, BackgroundColor3 = P.White, BackgroundTransparency = S_CARD,
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.25, 7.5, 0, 230), Size = UDim2.new(0.5, -25, 0, 48), ZIndex = 2,
        }, win)
        corner(getBtn, 12)
        local getStroke = stroke(getBtn, 0.9)
        local getLabel = txt(getBtn, "Get Key", 14, "SemiBold", T1, { Size = UDim2.new(1, 0, 1, 0), TextXAlignment = Enum.TextXAlignment.Center })

        local verifyGlow = new("ImageLabel", {
            Name = "VerifyGlow", BackgroundTransparency = 1, Image = SHADOW_ID, ScaleType = Enum.ScaleType.Slice, SliceCenter = Rect.new(99, 99, 99, 99),
            SliceScale = 0.5, ImageColor3 = P.Azure, ImageTransparency = 0.8, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.75, -7.5, 0, 234), Size = UDim2.new(0.5, 40, 0, 110), ZIndex = 1,
        }, win)
        local verifyBtn = new("TextButton", {
            Name = "VerifyButton", Text = "", AutoButtonColor = false, BackgroundColor3 = P.Azure, BackgroundTransparency = 0,
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.75, -7.5, 0, 230), Size = UDim2.new(0.5, -25, 0, 48), ZIndex = 2,
        }, win)
        corner(verifyBtn, 12)
        new("UIGradient", { Rotation = 90, Color = seqC({ { 0, P.White }, { 1, Color3.fromRGB(196, 206, 224) } }) }, verifyBtn)
        stroke(verifyBtn, 0.82)
        do
            local gloss = new("Frame", { BackgroundColor3 = P.White, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 1), Size = UDim2.new(1, -28, 0, 1) }, verifyBtn)
            new("UIGradient", { Transparency = seqT({ { 0, 1 }, { 0.5, 0.45 }, { 1, 1 } }) }, gloss)
        end
        local verifyContent = new("Frame", { BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X }, verifyBtn)
        new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, VerticalAlignment = Enum.VerticalAlignment.Center, HorizontalAlignment = Enum.HorizontalAlignment.Center, Padding = UDim.new(0, 9), SortOrder = Enum.SortOrder.LayoutOrder }, verifyContent)
        local spinner = new("Frame", { Name = "Spinner", BackgroundTransparency = 1, Size = UDim2.new(0, 15, 0, 15), LayoutOrder = 1, Visible = false }, verifyContent)
        round(spinner)
        local spinStroke = stroke(spinner, 0, P.White, 2)
        local spinGrad = new("UIGradient", { Rotation = 0, Transparency = seqT({ { 0, 0 }, { 0.45, 0.1 }, { 0.62, 1 }, { 1, 1 } }) }, spinStroke)
        local verifyLabel = txt(verifyContent, "Verify Key", 14, "Bold", 0, { TextColor3 = P.White, Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, LayoutOrder = 2 })

        fadeLine(win, H - 46)
        txt(win, "Need help or an HWID reset?", 11, "Regular", T3, { Name = "FootNote", Position = UDim2.new(0, 22, 1, -45), Size = UDim2.new(1, -150, 0, 45) })
        local discordBtn = new("TextButton", { Name = "DiscordButton", Text = "", AutoButtonColor = false, BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -14, 1, -45), Size = UDim2.new(0, 118, 0, 45) }, win)
        local discordLabel = txt(discordBtn, "Join Discord", 11, "SemiBold", 0, { TextColor3 = P.AzureSoft, Size = UDim2.new(1, -8, 1, 0), TextXAlignment = Enum.TextXAlignment.Right })

        local mini = new("Frame", {
            Name = "MiniBar", BackgroundColor3 = P.Window, BackgroundTransparency = 0.04, AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.new(0.5, 0, 0, 14), Size = UDim2.new(0, 0, 0, 38), AutomaticSize = Enum.AutomaticSize.X, Active = true, Visible = false, ZIndex = 5,
        }, gui)
        round(mini)
        stroke(mini, 0.86)
        new("UIPadding", { PaddingLeft = UDim.new(0, 7), PaddingRight = UDim.new(0, 16) }, mini)
        new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, VerticalAlignment = Enum.VerticalAlignment.Center, Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }, mini)
        local miniScale = new("UIScale", {}, mini)
        local miniLogo = new("ImageLabel", { BackgroundColor3 = P.Window, Image = LOGO_ID, Size = UDim2.new(0, 26, 0, 26), LayoutOrder = 1 }, mini)
        round(miniLogo)
        txt(mini, "Key system", 12, "SemiBold", 0.05, { Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, LayoutOrder = 2 })
        local miniDot = new("Frame", { BackgroundColor3 = P.Yellow, Size = UDim2.new(0, 7, 0, 7), LayoutOrder = 3 }, mini)
        round(miniDot)

        local busy, locked, finished, minimized = false, false, false, false
        local result = nil
        local statusKind = "idle"
        local doneEvent = Instance.new("BindableEvent")
        local IDLE_MSG = "Press Get Key, finish the steps, then paste your key here."

        local KINDS = {
            idle = { P.Text, T2, P.Placeholder },
            info = { P.AzureSoft, 0, P.Azure },
            ok = { P.OkText, 0, P.Green },
            warn = { P.WarnText, 0, P.Yellow },
            error = { P.ErrText, 0, P.Red },
        }
        local function setStatus(kind, msg)
            local k = KINDS[kind] or KINDS.idle
            statusKind = kind
            statusText.Text = msg
            statusText.TextColor3 = k[1]
            statusText.TextTransparency = 1
            statusText.Position = UDim2.new(0, 14, 0, 4)
            tw(statusText, { TextTransparency = k[2], Position = UDim2.new(0, 14, 0, 0) }, 0.28)
            tw(statusDot, { BackgroundColor3 = k[3] }, 0.28)
        end
        local CHIP = { locked = { "Locked", P.Yellow }, checking = { "Checking", P.Azure }, verified = { "Verified", P.Green } }
        local function setChip(state)
            local c = CHIP[state] or CHIP.locked
            chipLabel.Text = c[1]
            tw(chipDot, { BackgroundColor3 = c[2] }, 0.25)
            chipPulse.BackgroundColor3 = c[2]
            tw(miniDot, { BackgroundColor3 = c[2] }, 0.25)
        end

        local shaking = false
        local function shakeField()
            if shaking then return end
            shaking = true
            local base = UDim2.new(0, 20, 0, 104)
            local t0 = os.clock()
            local c
            c = RunService.Heartbeat:Connect(function()
                local t = os.clock() - t0
                if t >= 0.4 or not field.Parent then
                    field.Position = base
                    shaking = false
                    c:Disconnect()
                    return
                end
                field.Position = base + UDim2.new(0, math.sin(t * 52) * 7 * (1 - t / 0.4), 0, 0)
            end)
        end
        local focused = false
        local function flashField(col)
            tw(fieldStroke, { Color = col or P.Red, Transparency = 0.35 }, 0.15)
            shakeField()
            task.delay(1.4, function()
                if not focused and fieldStroke.Parent then tw(fieldStroke, { Color = P.White, Transparency = 0.92 }, 0.4) end
            end)
        end

        local spinConn = nil
        local function setBusy(which, on, label)
            busy = on
            box.TextEditable = not on
            if which == "verify" then
                spinner.Visible = on
                verifyLabel.Text = on and (label or "Verifying") or "Verify Key"
                if on and not spinConn then
                    spinConn = RunService.RenderStepped:Connect(function(dt) spinGrad.Rotation = (spinGrad.Rotation + dt * 420) % 360 end)
                elseif not on and spinConn then
                    spinConn:Disconnect()
                    spinConn = nil
                end
            else
                getLabel.Text = on and "Getting link..." or "Get Key"
            end
            local dim = on and 0.5 or 0
            if which ~= "link" then tw(getLabel, { TextTransparency = dim }, 0.2) end
            if which ~= "verify" then tw(verifyLabel, { TextTransparency = dim }, 0.2) end
            tw(pasteLabel, { TextTransparency = on and 0.5 or 0.05 }, 0.2)
        end

        local function finish(key)
            if finished then return end
            finished = true
            result = key
            doneEvent:Fire()
        end

        local baseScale = 1
        local animToken = 0
        local function computeScale()
            local vp = viewport()
            return math.clamp(math.min((vp.X - 24) / W, (vp.Y - 24) / H, 1), 0.5, 1)
        end
        local function setModal(on, t)
            tw(overlay, { BackgroundTransparency = on and 0.55 or 1 }, t or 0.35)
            overlay.Active = on
            if blur then tw(blur, { Size = on and 14 or 0 }, t or 0.35) end
        end
        local function showWindow()
            animToken = animToken + 1
            win.Visible = true
            winScale.Scale = baseScale * 0.9
            tw(winScale, { Scale = baseScale }, 0.45, EASE_B)
            setModal(true)
        end
        local function hideWindow(after)
            animToken = animToken + 1
            local my = animToken
            tw(winScale, { Scale = 0 }, 0.22, EASE_Q, DIR_IN)
            setModal(false, 0.25)
            task.delay(0.23, function()
                if animToken == my then
                    win.Visible = false
                    if after then after() end
                end
            end)
        end
        local function minimize()
            if minimized or locked or finished then return end
            minimized = true
            pcall(function() box:ReleaseFocus() end)
            hideWindow(function()
                mini.Visible = true
                miniScale.Scale = 0
                tw(miniScale, { Scale = 1 }, 0.4, EASE_B)
            end)
        end
        local function restore()
            if not minimized or finished then return end
            minimized = false
            tw(miniScale, { Scale = 0 }, 0.16, EASE_Q, DIR_IN)
            task.delay(0.16, function()
                if not minimized then mini.Visible = false end
            end)
            showWindow()
        end
        if workspace.CurrentCamera then
            track(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
                baseScale = computeScale()
                if win.Visible and not minimized then winScale.Scale = baseScale end
            end))
        end

        local function draggable(handle, target, clampFn, onTap)
            local dragging, moved, startIn, startPos, dragInput = false, false, nil, nil, nil
            local function stop()
                if not dragging then return end
                dragging = false
                if not moved and onTap then onTap() end
            end
            handle.InputBegan:Connect(function(input)
                local t = input.UserInputType
                if t ~= Enum.UserInputType.MouseButton1 and t ~= Enum.UserInputType.Touch then return end
                dragging, moved = true, false
                startIn, startPos = input.Position, target.Position
                dragInput = (t == Enum.UserInputType.Touch) and input or nil
            end)
            track(UIS.InputChanged:Connect(function(input)
                if not dragging then return end
                local t = input.UserInputType
                if t == Enum.UserInputType.MouseMovement or (t == Enum.UserInputType.Touch and (dragInput == nil or input == dragInput)) then
                    local d = input.Position - startIn
                    if not moved and math.abs(d.X) + math.abs(d.Y) < 6 then return end
                    moved = true
                    target.Position = clampFn(UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y))
                end
            end))
            track(UIS.InputEnded:Connect(function(input)
                local t = input.UserInputType
                if t == Enum.UserInputType.MouseButton1 or (t == Enum.UserInputType.Touch and (dragInput == nil or input == dragInput)) then stop() end
            end))
        end
        draggable(header, win, function(p)
            local vp = viewport()
            local hx, hy = math.max(0, vp.X / 2 - 40), math.max(0, vp.Y / 2 - 30)
            return UDim2.new(0.5, math.clamp(p.X.Offset, -hx, hx), 0.5, math.clamp(p.Y.Offset, -hy, hy))
        end)
        draggable(mini, mini, function(p)
            local vp = viewport()
            local hx = math.max(0, vp.X / 2 - 40)
            return UDim2.new(0.5, math.clamp(p.X.Offset, -hx, hx), 0, math.clamp(p.Y.Offset, 4, math.max(4, vp.Y - 46)))
        end, restore)

        local function pressable(btn)
            local sc = new("UIScale", {}, btn)
            btn.InputBegan:Connect(function(i)
                if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then tw(sc, { Scale = 0.965 }, 0.1) end
            end)
            btn.InputEnded:Connect(function(i)
                if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then tw(sc, { Scale = 1 }, 0.25, EASE_B) end
            end)
        end
        pressable(getBtn)
        pressable(verifyBtn)
        pressable(pasteBtn)
        if HOVER then
            getBtn.MouseEnter:Connect(function() if not busy then tw(getBtn, { BackgroundTransparency = S_HOVER }, 0.15) tw(getStroke, { Transparency = 0.84 }, 0.15) end end)
            getBtn.MouseLeave:Connect(function() tw(getBtn, { BackgroundTransparency = S_CARD }, 0.15) tw(getStroke, { Transparency = 0.9 }, 0.15) end)
            verifyBtn.MouseEnter:Connect(function() if not busy then tw(verifyGlow, { ImageTransparency = 0.66 }, 0.2) end end)
            verifyBtn.MouseLeave:Connect(function() tw(verifyGlow, { ImageTransparency = 0.8 }, 0.2) end)
            pasteBtn.MouseEnter:Connect(function() tw(pasteBtn, { BackgroundColor3 = Color3.fromRGB(32, 36, 45) }, 0.15) end)
            pasteBtn.MouseLeave:Connect(function() tw(pasteBtn, { BackgroundColor3 = P.Raised }, 0.15) end)
            discordBtn.MouseEnter:Connect(function() tw(discordLabel, { TextColor3 = P.White }, 0.15) end)
            discordBtn.MouseLeave:Connect(function() tw(discordLabel, { TextColor3 = P.AzureSoft }, 0.15) end)
        end

        local savedKey = readSaved()
        -- [AUTO FILL] Tự điền key đầu tiên nếu chưa có key lưu
        if not savedKey then
            savedKey = "VIP-2024"
        end

        local function success(key, res)
            locked = true
            if canWrite() then writeSaved(key) end
            if spinConn then spinConn:Disconnect() spinConn = nil end
            spinner.Visible = false
            verifyLabel.Text = "Access granted"
            tw(verifyBtn, { BackgroundColor3 = P.Green }, 0.3)
            tw(verifyGlow, { ImageColor3 = P.Green, ImageTransparency = 0.7 }, 0.3)
            tw(fieldStroke, { Color = P.Green, Transparency = 0.45 }, 0.3)
            setChip("verified")
            local keyless = type(res) == "table" and res.is_keyless == true
            setStatus("ok", keyless and "Keyless access granted. Loading Auto Bounty..." or "Key accepted. Loading Auto Bounty...")
            task.delay(0.95, function() finish(key) end)
        end

        local function verify(raw, autoMsg)
            if busy or locked or finished then return end
        -- ============================================================
        -- [CUSTOM KEY] Key tự đặt, không gọi SDK jnkie.com
        -- ============================================================
        local MY_KEYS = {
            ["VIP-2024"]        = true,
            ["TESTER-ABC"]      = true,
            ["NIGHT-PRO-XYZ"]   = true,
            ["KEY-CUA-BAN-001"] = true,
            -- Thêm key: ["KEY"] = true,
        }

        -- Ghi đè hàm verify gốc
        verify = function(raw, autoMsg)
            if busy or locked or finished then return end
            local key = clean(raw)
            if key == "" then
                setStatus("error", "Enter or paste your key first.")
                flashField()
                return
            end
            if #key > MAX_KEY then
                setStatus("error", "That doesn't look like a valid key.")
                flashField()
                return
            end

            pcall(function() box:ReleaseFocus() end)
            setBusy("verify", true)
            setChip("checking")
            setStatus("info", autoMsg or "Verifying your key...")

            task.wait(0.35) -- giả lập delay cho tự nhiên

            if MY_KEYS[key] then
                -- Key hợp lệ — gọi success() gốc để đóng UI và trả key
                success(key, { valid = true, is_keyless = false })
                return
            end

            setBusy("verify", false)
            setChip("locked")
            setStatus("error", "Invalid key. Check it and try again.")
            flashField(P.Red)
        end
            local key = clean(raw)
            if key == "" then
                setStatus("error", "Enter or paste your key first.")
                flashField()
                return
            end
            if #key > MAX_KEY then
                setStatus("error", "That doesn't look like a valid key.")
                flashField()
                return
            end
            if not configured then
                setStatus("error", "Key system is not configured yet (Identifier is empty).")
                warn("[TzuanHub] TZ_CONFIG.Identifier is empty - key check is blocked.")
                return
            end
            if box.Text ~= key then box.Text = key end
            pcall(function() box:ReleaseFocus() end)
            setBusy("verify", true)
            setChip("checking")
            setStatus("info", autoMsg or "Verifying your key...")

            loadSDK()
            if finished then return end
            if not Junkie then
                setBusy("verify", false)
                setChip("locked")
                setStatus("error", "Can't reach the key server. Check your connection and try again.")
                return
            end

            local okK, res = pcall(Junkie.check_key, key)
            if finished then return end
            if not okK or type(res) ~= "table" then
                setBusy("verify", false)
                setChip("locked")
                setStatus("error", "Connection error. Check your internet and try again.")
                warn("[TzuanHub] Key check request failed: " .. tostring(res))
                return
            end
            if res.valid == true then
                success(key, res)
                return
            end

            local kind, msg, drop = explain(res.error)
            if drop and savedKey and key == savedKey then
                dropSaved()
                savedKey = nil
            end
            setBusy("verify", false)
            setChip("locked")
            setStatus(kind, msg)
            flashField(kind == "warn" and P.Yellow or P.Red)
        end

        local function getKeyLink()
            if busy or locked or finished then return end
            setBusy("link", true)
            setStatus("info", "Creating your key link...")
            local link = nil
            if configured then
                loadSDK()
                if finished then return end
                if Junkie and type(Junkie.get_key_link) == "function" then
                    local okG, l = pcall(Junkie.get_key_link)
                    if finished then return end
                    if okG and type(l) == "string" then
                        l = l:match("^%s*(.-)%s*$")
                        if l:match("^https?://%S+$") then link = l end
                    end
                end
            end
            link = link or CFG.GetKeyURL
            setBusy("link", false)
            if copyText(link) then
                setStatus("ok", "Key link copied. Open it in your browser, then paste your key here.")
            else
                print("[TzuanHub] Get your key: " .. link)
                setStatus("warn", "Couldn't copy on this executor. The link was printed to the console (F9).")
            end
        end

        local function paste()
            if busy or locked or finished then return end
            local clip = readClipboard()
            if clip and clean(clip) ~= "" then
                local k = clean(clip)
                if #k <= MAX_KEY then
                    box.Text = k
                    setStatus("info", "Key pasted. Press Verify Key to continue.")
                    return
                end
            end
            pcall(function() box:CaptureFocus() end)
            setStatus("idle", IS_TOUCH and "Tap and hold inside the box, then choose Paste." or "Press Ctrl + V to paste your key.")
        end

        verifyBtn.Activated:Connect(function() verify(box.Text) end)
        getBtn.Activated:Connect(getKeyLink)
        pasteBtn.Activated:Connect(paste)
        closeBtn.Activated:Connect(function() if not locked then finish(nil) end end)
        minBtn.Activated:Connect(minimize)
        discordBtn.Activated:Connect(function()
            if copyText(CFG.DiscordURL) then
                setStatus("ok", "Discord invite copied.")
            else
                print("[TzuanHub] Discord: " .. CFG.DiscordURL)
                setStatus("warn", "Couldn't copy on this executor. The invite was printed to the console (F9).")
            end
        end)
        box.Focused:Connect(function()
            focused = true
            tw(fieldStroke, { Color = P.Azure, Transparency = 0.35 }, 0.2)
            tw(field, { BackgroundTransparency = 0.92 }, 0.2)
        end)
        box.FocusLost:Connect(function(enter)
            focused = false
            if not locked then tw(fieldStroke, { Color = P.White, Transparency = 0.92 }, 0.25) end
            tw(field, { BackgroundTransparency = S_FIELD }, 0.25)
            if enter then verify(box.Text) end
        end)
        box:GetPropertyChangedSignal("Text"):Connect(function()
            if not busy and not locked and (statusKind == "error" or statusKind == "warn") then setStatus("idle", IDLE_MSG) end
        end)
        gui.AncestryChanged:Connect(function(_, parent)
            if not parent then finish(nil) end
        end)

        baseScale = computeScale()
        local candidate, candidateMsg = nil, nil
        if type(presetKey) == "string" and clean(presetKey) ~= "" then
            candidate, candidateMsg = clean(presetKey), "Checking your key..."
        elseif savedKey then
            candidate, candidateMsg = savedKey, "Checking your saved key..."
        end
        if not configured then
            warn("[TzuanHub] TZ_CONFIG.Identifier is empty - fill it in before publishing.")
            setStatus("error", "Key system is not configured yet (Identifier is empty).")
        elseif candidate then
            box.Text = candidate
            setStatus("info", candidateMsg)
        else
            setStatus("idle", IDLE_MSG)
            task.spawn(loadSDK)
        end
        showWindow()
        if configured and candidate then
            task.delay(0.45, function() verify(candidate, candidateMsg) end)
        end

        if not finished then doneEvent.Event:Wait() end

        for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
        if spinConn then spinConn:Disconnect() spinConn = nil end
        if gui.Parent then
            animToken = animToken + 1
            setModal(false, 0.25)
            if mini.Visible then tw(miniScale, { Scale = 0 }, 0.18, EASE_Q, DIR_IN) end
            if win.Visible then tw(winScale, { Scale = 0 }, 0.24, EASE_Q, DIR_IN) end
            task.wait(0.26)
        end
        pcall(function() gui:Destroy() end)
        pcall(function() if blur then blur:Destroy() end end)
        pcall(function() doneEvent:Destroy() sdkDone:Destroy() end)

        if genv.__TzuanKeySession ~= SESSION then return nil end
        genv.__TzuanKeySession = nil
        if not result then genv.UI_CLOSED = true end
        return result
    end)
    if ok then
        __TzuanKey = res
    else
        warn("[TzuanHub] Key system error: " .. tostring(res))
        if guiRef then pcall(function() guiRef:Destroy() end) end
        if blurRef then pcall(function() blurRef:Destroy() end) end
    end
end

if not __TzuanKey then
    return
end

getgenv().SCRIPT_KEY = __TzuanKey

do ("JNKIE Loader - Unauthorized tampering or debugging of protected scripts is strictly prohibited and may result in a global blacklist from JNKIE protected scripts."):sub(1,1);local k=getgenv().SCRIPT_KEY or SCRIPT_KEY;local m="Could not load the script. Check your internet connection and try again later.";local function v(h)warn(h);task.spawn(function()pcall(function()game:GetService("Players").LocalPlayer:Kick(h)end);task.wait();pcall(function()local p=game:GetService("CoreGui").RobloxPromptGui.promptOverlay.ErrorPrompt;p.TitleFrame.ErrorTitle.Text="JNKIE";p.MessageArea.ErrorFrame.ErrorMessage.Text=h end)end)end;local r=(type(syn)=="table" and type(syn.request)=="function" and syn.request)or(type(request)=="function" and request)or(type(http_request)=="function" and http_request)or(type(http)=="table" and type(http.request)=="function" and http.request);if type(k)~="string" then v("No key provided. Get a key from the script provider, enter it, then try again.");return end;if type(r)~="function" then warn(m);return end;local function q(o)local d,a,x;task.spawn(function()a,x=pcall(r,o);d=true end);local s=os.clock();repeat task.wait()until d or os.clock()-s>15;if not d then return false,nil end;return a,x end;local a,x=q({Url="https://api.jnkie.com/api/v1/luascripts/delivery/bfef83e4379af09617bdd02f7ae106215b81d425c652c9647f90776e8c8130bb?v=2&errors=text",Method="POST",Headers={["Content-Type"]="text/plain"},Body=k});local h=a and type(x)=="table" and type(x.Body)=="string" and(x.StatusCode==400 or x.StatusCode==401 or x.StatusCode==403)and x.Body;if h then local c,n=h:match("^([^\r\n]+)\n([^\r\n]+)$");c=c or h;if#c<=75 and(c=="LDR-DENIED"or c:match("^LDR%-DENIED:[A-Z_]+$"))then if not n or#n>512 then n=m;if k==""or k:match("^%s*$")then n="No key provided. Get a key from the script provider, enter it, then try again." end end;v(n.." ("..c..")");return end end;if a and type(x)=="table" and x.StatusCode==200 and type(x.Body)=="string" and (string.sub(x.Body,1,8)=="https://") then a,x=q({Url=x.Body,Method="GET"})end;if a and type(x)=="table" and(x.StatusCode==302 or x.StatusCode==303)then local h=x.Headers or x.headers;local l=type(h)=="table" and(h.Location or h.location);if type(l)=="string" and (string.sub(l,1,8)=="https://") then a,x=q({Url=l,Method="GET"})end end;if not a or type(x)~="table" or x.StatusCode~=200 or type(x.Body)~="string" or#x.Body==0 then warn(m);return end;local b=x.Body;x=nil;local f=loadstring(b);b=nil;if type(f)~="function" then warn(m);return end;f()end
