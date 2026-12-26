--[[
╔══════════════════════════════════════════╗
║   Cartago816jkt - Dev: Tama              ║
║   Map: Fisch | Executor: Delta / dll     ║
║   Tema: Dark Red                         ║
╚══════════════════════════════════════════╝
]]

-- ==========================================
-- SERVICES
-- ==========================================
local Players             = game:GetService("Players")
local TweenService        = game:GetService("TweenService")
local UserInputService    = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local CoreGui             = game:GetService("CoreGui")
local GuiService          = game:GetService("GuiService")
local ReplicatedStorage   = game:GetService("ReplicatedStorage")
local RunService          = game:GetService("RunService")

local player = Players.LocalPlayer

-- ==========================================
-- CLEANUP UI LAMA
-- ==========================================
pcall(function()
    local old = CoreGui:FindFirstChild("Cartago816jktUI")
    if old then old:Destroy() end
end)

-- ==========================================
-- THEME MERAH GELAP
-- ==========================================
local T = {
    bg      = Color3.fromRGB(16,   4,   4),
    bg2     = Color3.fromRGB(29,   8,   8),
    bg3     = Color3.fromRGB(44,  12,  12),
    accent  = Color3.fromRGB(120, 14,  14),
    accent2 = Color3.fromRGB(176, 26,  26),
    hi      = Color3.fromRGB(232, 58,  58),
    text    = Color3.fromRGB(255, 226, 226),
    dim     = Color3.fromRGB(172, 122, 122),
    line    = Color3.fromRGB(78,  18,  18),
}

-- ==========================================
-- ROOT GUI
-- ==========================================
local gui = Instance.new("ScreenGui")
gui.Name           = "Cartago816jktUI"
gui.ResetOnSpawn   = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local parented = pcall(function() gui.Parent = CoreGui end)
if not parented or not gui.Parent then
    pcall(function() gui.Parent = player:WaitForChild("PlayerGui") end)
end

-- ==========================================
-- MAIN WINDOW
-- ==========================================
local main = Instance.new("Frame")
main.Name              = "Main"
main.AnchorPoint       = Vector2.new(0, 0)
main.Position          = UDim2.new(0, 24, 0, 24)
main.Size              = UDim2.new(0, 660, 0, 430)
main.BackgroundColor3  = T.bg
main.BorderSizePixel   = 0
main.ClipsDescendants  = true
main.Parent            = gui

Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)

local mainStroke = Instance.new("UIStroke", main)
mainStroke.Color     = T.line
mainStroke.Thickness = 1.5

-- Auto-scale + listener viewport
local uiScale
local function applyScale()
    if uiScale then uiScale:Destroy() end
    local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(900, 500)
    local s = math.min(vp.X / 700, vp.Y / 470, 1)
    if s < 1 then
        uiScale = Instance.new("UIScale", main)
        uiScale.Scale = math.max(s, 0.55)
    end
end
applyScale()
pcall(function()
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(applyScale)
end)

-- ==========================================
-- BUBBLE EFFECT
-- ==========================================
local function bubble(parentObj, x, y)
    local b = Instance.new("Frame")
    b.BackgroundColor3       = T.hi
    b.BackgroundTransparency = 0.25
    b.BorderSizePixel        = 0
    b.AnchorPoint            = Vector2.new(0.5, 0.5)
    b.Position               = UDim2.new(0, x, 0, y)
    b.Size                   = UDim2.new(0, 0, 0, 0)
    b.ZIndex                 = 60
    b.Parent                 = parentObj
    Instance.new("UICorner", b).CornerRadius = UDim.new(1, 0)

    TweenService:Create(b, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size                   = UDim2.new(0, 120, 0, 120),
        BackgroundTransparency = 1,
    }):Play()
    task.delay(0.55, function()
        if b and b.Parent then b:Destroy() end
    end)
end

local function clickBubble(obj)
    local mp = UserInputService:GetMouseLocation()
    mp = mp - Vector2.new(0, GuiService:GetGuiInset().Y)
    local ap = obj.AbsolutePosition
    local sz = obj.AbsoluteSize
    local x, y = mp.X - ap.X, mp.Y - ap.Y
    if x < 0 or y < 0 or x > sz.X or y > sz.Y then
        x, y = sz.X / 2, sz.Y / 2
    end
    -- parent ke main supaya tidak terpotong ClipsDescendants tombol
    local pabs = main.AbsolutePosition
    bubble(main, (ap.X - pabs.X) + x, (ap.Y - pabs.Y) + y)
end

-- ==========================================
-- ORDER HELPER
-- ==========================================
local order = 0
local function nextOrder()
    order = order + 1
    return order
end

-- ==========================================
-- TOP BAR
-- ==========================================
local top = Instance.new("Frame")
top.Name             = "TopBar"
top.Size             = UDim2.new(1, 0, 0, 46)
top.BackgroundColor3 = T.bg2
top.BorderSizePixel  = 0
top.Parent           = main

local topLine = Instance.new("Frame")
topLine.Position         = UDim2.new(0, 0, 1, 0)
topLine.Size             = UDim2.new(1, 0, 0, 1)
topLine.BackgroundColor3 = T.line
topLine.BorderSizePixel  = 0
topLine.Parent           = top

local logo = Instance.new("Frame")
logo.Position         = UDim2.new(0, 10, 0, 10)
logo.Size             = UDim2.new(0, 26, 0, 26)
logo.BackgroundColor3 = T.accent2
logo.BorderSizePixel  = 0
logo.Parent           = top
Instance.new("UICorner", logo).CornerRadius = UDim.new(0, 8)

local logoLbl = Instance.new("TextLabel")
logoLbl.BackgroundTransparency = 1
logoLbl.Size               = UDim2.new(1, 0, 1, 0)
logoLbl.Font               = Enum.Font.GothamBlack
logoLbl.Text               = "C"
logoLbl.TextSize           = 15
logoLbl.TextColor3         = T.text
logoLbl.Parent             = logo

local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1
title.Position         = UDim2.new(0, 42, 0, 0)
title.Size             = UDim2.new(0, 110, 1, 0)
title.Font             = Enum.Font.GothamBold
title.Text             = "Cartago816jkt"
title.TextSize         = 13
title.TextColor3       = T.text
title.TextXAlignment   = Enum.TextXAlignment.Left
title.Parent           = top

local dev = Instance.new("TextLabel")
dev.BackgroundTransparency = 1
dev.Position         = UDim2.new(0, 154, 0, 0)
dev.Size             = UDim2.new(0, 80, 1, 0)
dev.Font             = Enum.Font.GothamMedium
dev.Text             = "| Dev: Tama"
dev.TextSize         = 11
dev.TextColor3       = T.dim
dev.TextXAlignment   = Enum.TextXAlignment.Left
dev.Parent           = top

local function pill(text, x, w, col)
    local p = Instance.new("Frame")
    p.Position         = UDim2.new(0, x, 0, 13)
    p.Size             = UDim2.new(0, w, 0, 20)
    p.BackgroundColor3 = col
    p.BorderSizePixel  = 0
    p.Parent           = top
    Instance.new("UICorner", p).CornerRadius = UDim.new(1, 0)

    local l = Instance.new("TextLabel")
    l.BackgroundTransparency = 1
    l.Size               = UDim2.new(1, 0, 1, 0)
    l.Font               = Enum.Font.GothamBold
    l.Text               = text
    l.TextSize           = 10
    l.TextColor3         = T.text
    l.Parent             = p
    return p
end

pill("Fisch | v1.0",    238,  88, T.accent2)
pill("Executor: Delta", 332, 112, T.accent)

local serverPill = Instance.new("TextButton")
serverPill.Position         = UDim2.new(0, 452, 0, 13)
serverPill.Size             = UDim2.new(0, 78, 0, 20)
serverPill.BackgroundColor3 = T.bg3
serverPill.Text             = "Servers"
serverPill.TextColor3       = T.text
serverPill.TextSize         = 10
serverPill.Font             = Enum.Font.GothamBold
serverPill.BorderSizePixel  = 0
serverPill.AutoButtonColor  = false
serverPill.Parent           = top
Instance.new("UICorner", serverPill).CornerRadius = UDim.new(1, 0)

local minBtn = Instance.new("TextButton")
minBtn.Position         = UDim2.new(1, -64, 0, 11)
minBtn.Size             = UDim2.new(0, 24, 0, 24)
minBtn.BackgroundColor3 = T.bg3
minBtn.Text             = "—"
minBtn.TextColor3       = T.text
minBtn.TextSize         = 14
minBtn.Font             = Enum.Font.GothamBold
minBtn.BorderSizePixel  = 0
minBtn.AutoButtonColor  = false
minBtn.Parent           = top
Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 6)

local closeBtn = Instance.new("TextButton")
closeBtn.Position         = UDim2.new(1, -32, 0, 11)
closeBtn.Size             = UDim2.new(0, 24, 0, 24)
closeBtn.BackgroundColor3 = T.accent
closeBtn.Text             = "✕"
closeBtn.TextColor3       = T.text
closeBtn.TextSize         = 13
closeBtn.Font             = Enum.Font.GothamBold
closeBtn.BorderSizePixel  = 0
closeBtn.AutoButtonColor  = false
closeBtn.Parent           = top
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 6)

-- ==========================================
-- BODY
-- ==========================================
local body = Instance.new("Frame")
body.Name                   = "Body"
body.Position               = UDim2.new(0, 0, 0, 46)
body.Size                   = UDim2.new(1, 0, 1, -70)
body.BackgroundTransparency = 1
body.Parent                 = main

local side = Instance.new("Frame")
side.Position               = UDim2.new(0, 10, 0, 10)
side.Size                   = UDim2.new(0, 150, 1, -20)
side.BackgroundTransparency = 1
side.Parent                 = body

local search = Instance.new("Frame")
search.Size             = UDim2.new(1, 0, 0, 28)
search.BackgroundColor3 = T.bg2
search.BorderSizePixel  = 0
search.Parent           = side
Instance.new("UICorner", search).CornerRadius = UDim.new(0, 7)

local sIcon = Instance.new("TextLabel")
sIcon.BackgroundTransparency = 1
sIcon.Position     = UDim2.new(0, 8, 0, 0)
sIcon.Size         = UDim2.new(0, 16, 1, 0)
sIcon.Font         = Enum.Font.GothamBold
sIcon.Text         = "⌕"
sIcon.TextSize     = 14
sIcon.TextColor3   = T.dim
sIcon.Parent       = search

local sBox = Instance.new("TextBox")
sBox.BackgroundTransparency = 1
sBox.Position          = UDim2.new(0, 26, 0, 0)
sBox.Size              = UDim2.new(1, -32, 1, 0)
sBox.Font              = Enum.Font.GothamMedium
sBox.PlaceholderText   = "Search..."
sBox.PlaceholderColor3 = T.dim
sBox.Text              = ""
sBox.TextSize          = 11
sBox.TextColor3        = T.text
sBox.TextXAlignment    = Enum.TextXAlignment.Left
sBox.ClearTextOnFocus  = true
sBox.Parent            = search

local tabHolder = Instance.new("Frame")
tabHolder.Position               = UDim2.new(0, 0, 0, 36)
tabHolder.Size                   = UDim2.new(1, 0, 1, -36)
tabHolder.BackgroundTransparency = 1
tabHolder.Parent                 = side

local tabLayout = Instance.new("UIListLayout")
tabLayout.Padding   = UDim.new(0, 4)
tabLayout.SortOrder = Enum.SortOrder.LayoutOrder
tabLayout.Parent    = tabHolder

local content = Instance.new("Frame")
content.Position         = UDim2.new(0, 168, 0, 10)
content.Size             = UDim2.new(1, -178, 1, -20)
content.BackgroundColor3 = T.bg
content.BorderSizePixel  = 0
content.Parent           = body
Instance.new("UICorner", content).CornerRadius = UDim.new(0, 8)

local contentStroke = Instance.new("UIStroke", content)
contentStroke.Color     = T.line
contentStroke.Thickness = 1

-- ==========================================
-- TAB + PAGE SYSTEM
-- ==========================================
local pages   = {}
local tabBtns = {}
local State   = {
    currentPage = "About",
    autoFish = false,
    autoSell = false,
    isSelling = false,
}

local function newPage(name)
    local p = Instance.new("ScrollingFrame")
    p.Name                   = name
    p.Position               = UDim2.new(0, 10, 0, 10)
    p.Size                   = UDim2.new(1, -20, 1, -20)
    p.BackgroundTransparency = 1
    p.BorderSizePixel        = 0
    p.ScrollBarThickness     = 3
    p.ScrollBarImageColor3   = T.accent2
    p.CanvasSize             = UDim2.new(0, 0, 0, 0)
    p.AutomaticCanvasSize    = Enum.AutomaticSize.Y
    p.Visible                = false
    p.Parent                 = content

    local lay = Instance.new("UIListLayout")
    lay.Padding   = UDim.new(0, 6)
    lay.SortOrder = Enum.SortOrder.LayoutOrder
    lay.Parent    = p

    pages[name] = p
    return p
end

local showPage  -- forward declare
local function newTab(name, icon)
    local btn = Instance.new("TextButton")
    btn.Size             = UDim2.new(1, 0, 0, 28)
    btn.BackgroundColor3 = T.bg
    btn.Text             = "  " .. (icon or "") .. " " .. name
    btn.TextColor3       = T.dim
    btn.TextSize         = 12
    btn.Font             = Enum.Font.GothamMedium
    btn.TextXAlignment   = Enum.TextXAlignment.Left
    btn.BorderSizePixel  = 0
    btn.AutoButtonColor  = false
    btn.LayoutOrder      = nextOrder()
    btn.Parent           = tabHolder
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 7)

    local ind = Instance.new("Frame")
    ind.Position         = UDim2.new(0, 4, 0.5, -8)
    ind.Size             = UDim2.new(0, 3, 0, 16)
    ind.BackgroundColor3 = T.hi
    ind.BorderSizePixel  = 0
    ind.Visible          = false
    ind.Parent           = btn
    Instance.new("UICorner", ind).CornerRadius = UDim.new(1, 0)

    tabBtns[name] = {btn = btn, ind = ind}

    btn.MouseButton1Click:Connect(function()
        clickBubble(btn)
        showPage(name)
    end)
    return btn
end

showPage = function(name)
    if not pages[name] then return end
    for k, p in pairs(pages) do p.Visible = (k == name) end
    for k, tb in pairs(tabBtns) do
        local act = (k == name)
        tb.btn.BackgroundColor3 = act and T.bg3 or T.bg
        tb.btn.TextColor3       = act and T.hi or T.dim
        tb.ind.Visible          = act
    end
    State.currentPage = name
    if name == "About" then
        if _G.__cartago_refreshAbout then _G.__cartago_refreshAbout() end
    elseif name == "Server" then
        if _G.__cartago_refreshServer then _G.__cartago_refreshServer("") end
    end
end

-- ==========================================
-- KOMPONEN PAGE
-- ==========================================
local function heading(parent, text)
    local l = Instance.new("TextLabel")
    l.BackgroundTransparency = 1
    l.Size             = UDim2.new(1, 0, 0, 22)
    l.Font             = Enum.Font.GothamBold
    l.Text             = text
    l.TextSize         = 13
    l.TextColor3       = T.hi
    l.TextXAlignment   = Enum.TextXAlignment.Left
    l.LayoutOrder      = nextOrder()
    l.Parent           = parent
    return l
end

local function para(parent, text)
    local l = Instance.new("TextLabel")
    l.BackgroundTransparency = 1
    l.Size             = UDim2.new(1, 0, 0, 0)
    l.AutomaticSize    = Enum.AutomaticSize.Y
    l.Font             = Enum.Font.GothamMedium
    l.Text             = text
    l.TextSize         = 11
    l.TextColor3       = T.text
    l.TextWrapped      = true
    l.TextXAlignment   = Enum.TextXAlignment.Left
    l.TextYAlignment   = Enum.TextYAlignment.Top
    l.LayoutOrder      = nextOrder()
    l.Parent           = parent
    return l
end

local function toggleRow(parent, label, default, onChange)
    local row = Instance.new("TextButton")
    row.Size             = UDim2.new(1, 0, 0, 34)
    row.BackgroundColor3 = T.bg2
    row.Text             = ""
    row.BorderSizePixel  = 0
    row.AutoButtonColor  = false
    row.LayoutOrder      = nextOrder()
    row.Parent           = parent
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 7)

    local lbl = Instance.new("TextLabel")
    lbl.BackgroundTransparency = 1
    lbl.Position         = UDim2.new(0, 10, 0, 0)
    lbl.Size             = UDim2.new(1, -64, 1, 0)
    lbl.Font             = Enum.Font.GothamMedium
    lbl.Text             = label
    lbl.TextSize         = 12
    lbl.TextColor3       = T.text
    lbl.TextXAlignment   = Enum.TextXAlignment.Left
    lbl.Parent           = row

    local track = Instance.new("Frame")
    track.AnchorPoint      = Vector2.new(1, 0.5)
    track.Position         = UDim2.new(1, -10, 0.5, 0)
    track.Size             = UDim2.new(0, 34, 0, 16)
    track.BackgroundColor3 = default and T.accent2 or T.bg3
    track.BorderSizePixel  = 0
    track.Parent           = row
    Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame")
    knob.AnchorPoint      = Vector2.new(0, 0.5)
    knob.Size             = UDim2.new(0, 12, 0, 12)
    knob.Position         = default and UDim2.new(1, -14, 0.5, 0) or UDim2.new(0, 2, 0.5, 0)
    knob.BackgroundColor3 = T.text
    knob.BorderSizePixel  = 0
    knob.Parent           = track
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local state = default
    local function apply()
        TweenService:Create(track, TweenInfo.new(0.15), {
            BackgroundColor3 = state and T.accent2 or T.bg3
        }):Play()
        TweenService:Create(knob, TweenInfo.new(0.15), {
            Position = state and UDim2.new(1, -14, 0.5, 0) or UDim2.new(0, 2, 0.5, 0)
        }):Play()
    end

    row.MouseButton1Click:Connect(function()
        state = not state
        apply()
        clickBubble(row)
        if onChange then pcall(onChange, state) end
    end)

    return row, function(v) state = v; apply() end, function() return state end
end

local function actionBtn(parent, text, col, onClick)
    local b = Instance.new("TextButton")
    b.Size             = UDim2.new(1, 0, 0, 30)
    b.BackgroundColor3 = col or T.accent
    b.Text             = text
    b.TextColor3       = T.text
    b.TextSize         = 12
    b.Font             = Enum.Font.GothamBold
    b.BorderSizePixel  = 0
    b.AutoButtonColor  = false
    b.LayoutOrder      = nextOrder()
    b.Parent           = parent
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)

    b.MouseEnter:Connect(function()
        if b.Active then
            TweenService:Create(b, TweenInfo.new(0.15), {BackgroundColor3 = T.accent2}):Play()
        end
    end)
    b.MouseLeave:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.15), {BackgroundColor3 = col or T.accent}):Play()
    end)
    b.MouseButton1Click:Connect(function()
        if not b.Active then return end
        clickBubble(b)
        if onClick then pcall(onClick) end
    end)
    return b
end

-- ==========================================
-- AUTO FISH LOGIC
-- ==========================================
local CFG = {
    Master     = false,
    AutoCast   = true,
    AutoReel   = true,
    AutoBar    = true,
    AutoBubble = true,
    AutoSell   = false,
}

local autoFishConn

local function isOurGui(obj)
    local cur = obj
    while cur do
        if cur == gui then return true end
        cur = cur.Parent
    end
    return false
end

local function findCastButton()
    for _, d in ipairs(player:WaitForChild("PlayerGui"):GetDescendants()) do
        if (d:IsA("TextButton") or d:IsA("ImageButton")) and not isOurGui(d) then
            local n = string.lower(d.Name)
            local txt = d:IsA("TextButton") and string.lower(d.Text or "") or ""
            if n:find("cast") or n:find("fish") or n:find("hook") or n:find("reel")
               or txt:find("cast") or txt:find("fish") then
                return d
            end
        end
    end
    return nil
end

local function clickButtonAt(btn)
    if not btn then return end
    local ok = pcall(function() btn:Activate() end)
    if not ok then
        pcall(function() btn:Fire("MouseButton1Click") end)
    end
    -- fallback klik nyata
    pcall(function()
        local pos = btn.AbsolutePosition + btn.AbsoluteSize / 2
        pos = pos + Vector2.new(0, GuiService:GetGuiInset().Y)
        VirtualInputManager:SendMouseButtonEvent(pos.X, pos.Y, 0, true, game, 1)
        VirtualInputManager:SendMouseButtonEvent(pos.X, pos.Y, 0, false, game, 1)
    end)
end

local function findFishingRoot()
    for _, d in ipairs(player:WaitForChild("PlayerGui"):GetDescendan