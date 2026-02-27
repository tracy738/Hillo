-- ╔═══════════════════════════════════════╗
-- ║     SUPA TECH (LEGIT) - v3.0          ║
-- ║     Ultra Modern Compact GUI          ║
-- ╚═══════════════════════════════════════╝

--// SERVICES
local Players         = game:GetService("Players")
local RunService      = game:GetService("RunService")
local TweenService    = game:GetService("TweenService")
local Vim             = game:GetService("VirtualInputManager")
local UserInputService = game:GetService("UserInputService")

local lp   = Players.LocalPlayer
local char = lp.Character or lp.CharacterAdded:Wait()
local hum  = char:WaitForChild("Humanoid")
local hrp  = char:WaitForChild("HumanoidRootPart")

--// SETTINGS
local targetAnim     = "10503381238"
local launchPower    = 25
local Smoothness     = 56
local lockTime       = 0.15
local SupaTechEnabled = false

--// ══════════════════════════════════════════
--//           UTILITY FUNCTIONS
--// ══════════════════════════════════════════

local function tween(obj, t, props, style, dir)
    style = style or Enum.EasingStyle.Quart
    dir   = dir   or Enum.EasingDirection.Out
    return TweenService:Create(obj, TweenInfo.new(t, style, dir), props)
end

local function newCorner(r, parent)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, r)
    c.Parent = parent
    return c
end

local function newStroke(color, thickness, parent)
    local s = Instance.new("UIStroke")
    s.Color = color
    s.Thickness = thickness or 1
    s.Parent = parent
    return s
end

--// ══════════════════════════════════════════
--//           GUI CONSTRUCTION
--// ══════════════════════════════════════════

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name          = "SupaTechGUI"
ScreenGui.ResetOnSpawn  = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent        = lp:WaitForChild("PlayerGui")

-- ── Main Frame ──
local MainFrame = Instance.new("Frame")
MainFrame.Name              = "MainFrame"
MainFrame.Size              = UDim2.new(0, 280, 0, 220)
MainFrame.Position          = UDim2.new(0.5, -140, 0.5, -110)
MainFrame.BackgroundColor3  = Color3.fromRGB(7, 7, 11)
MainFrame.BorderSizePixel   = 0
MainFrame.ClipsDescendants  = true
MainFrame.Active            = true
MainFrame.Draggable         = true
MainFrame.Parent            = ScreenGui

newCorner(14, MainFrame)
local MainStroke = newStroke(Color3.fromRGB(30, 30, 46), 1.5, MainFrame)

-- Animated accent border glow (top)
local AccentLine = Instance.new("Frame")
AccentLine.Size             = UDim2.new(0.6, 0, 0, 2)
AccentLine.Position         = UDim2.new(0.2, 0, 0, 0)
AccentLine.BackgroundColor3 = Color3.fromRGB(80, 110, 255)
AccentLine.BorderSizePixel  = 0
AccentLine.ZIndex           = 10
AccentLine.Parent           = MainFrame
newCorner(2, AccentLine)

local AccentGlow = Instance.new("UIGradient")
AccentGlow.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0,0,0)),
    ColorSequenceKeypoint.new(0.3, Color3.fromRGB(100, 130, 255)),
    ColorSequenceKeypoint.new(0.7, Color3.fromRGB(180, 80, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(0,0,0)),
})
AccentGlow.Parent = AccentLine

-- Subtle inner background gradient
local BgGrad = Instance.new("UIGradient")
BgGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(11, 11, 18)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(5, 5, 8)),
})
BgGrad.Rotation = 120
BgGrad.Parent   = MainFrame

-- Noise/grid dot overlay (subtle depth)
local Overlay = Instance.new("Frame")
Overlay.Size              = UDim2.new(1,0,1,0)
Overlay.BackgroundColor3  = Color3.fromRGB(255,255,255)
Overlay.BackgroundTransparency = 0.97
Overlay.BorderSizePixel   = 0
Overlay.ZIndex            = 1
Overlay.Parent            = MainFrame

-- ── Header ──
local Header = Instance.new("Frame")
Header.Name             = "Header"
Header.Size             = UDim2.new(1, 0, 0, 44)
Header.Position         = UDim2.new(0, 0, 0, 0)
Header.BackgroundColor3 = Color3.fromRGB(9, 9, 15)
Header.BorderSizePixel  = 0
Header.ZIndex           = 4
Header.Parent           = MainFrame
newCorner(14, Header)

-- Fix bottom corners of header
local HeaderFix = Instance.new("Frame")
HeaderFix.Size             = UDim2.new(1,0,0,14)
HeaderFix.Position         = UDim2.new(0,0,1,-14)
HeaderFix.BackgroundColor3 = Color3.fromRGB(9, 9, 15)
HeaderFix.BorderSizePixel  = 0
HeaderFix.ZIndex           = 4
HeaderFix.Parent           = Header

-- Separator
local Sep = Instance.new("Frame")
Sep.Size             = UDim2.new(1, -30, 0, 1)
Sep.Position         = UDim2.new(0, 15, 0, 44)
Sep.BackgroundColor3 = Color3.fromRGB(22, 22, 38)
Sep.BorderSizePixel  = 0
Sep.ZIndex           = 5
Sep.Parent           = MainFrame

-- ── Logo / Icon badge ──
local LogoBadge = Instance.new("Frame")
LogoBadge.Size             = UDim2.new(0, 26, 0, 26)
LogoBadge.Position         = UDim2.new(0, 10, 0.5, -13)
LogoBadge.BackgroundColor3 = Color3.fromRGB(14, 14, 24)
LogoBadge.BorderSizePixel  = 0
LogoBadge.ZIndex           = 6
LogoBadge.Parent           = Header
newCorner(8, LogoBadge)
newStroke(Color3.fromRGB(50, 55, 90), 1, LogoBadge)

local LogoIcon = Instance.new("TextLabel")
LogoIcon.Size               = UDim2.new(1,0,1,0)
LogoIcon.BackgroundTransparency = 1
LogoIcon.Text               = "⚡"
LogoIcon.TextSize           = 13
LogoIcon.Font               = Enum.Font.GothamBold
LogoIcon.TextColor3         = Color3.fromRGB(100, 130, 255)
LogoIcon.ZIndex             = 7
LogoIcon.Parent             = LogoBadge

-- ── Title ──
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size             = UDim2.new(1, -120, 0, 16)
TitleLabel.Position         = UDim2.new(0, 44, 0, 8)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text             = "SUPA TECH"
TitleLabel.TextSize         = 13
TitleLabel.Font             = Enum.Font.GothamBold
TitleLabel.TextColor3       = Color3.fromRGB(255,255,255)
TitleLabel.TextXAlignment   = Enum.TextXAlignment.Left
TitleLabel.ZIndex           = 6
TitleLabel.Parent           = Header

local SubLabel = Instance.new("TextLabel")
SubLabel.Size             = UDim2.new(1, -120, 0, 11)
SubLabel.Position         = UDim2.new(0, 44, 0, 26)
SubLabel.BackgroundTransparency = 1
SubLabel.Text             = "Legit Edition  ·  v3.0"
SubLabel.TextSize         = 9
SubLabel.Font             = Enum.Font.Gotham
SubLabel.TextColor3       = Color3.fromRGB(55, 55, 80)
SubLabel.TextXAlignment   = Enum.TextXAlignment.Left
SubLabel.ZIndex           = 6
SubLabel.Parent           = Header

-- ── Window Buttons ──
local function makeWinBtn(offsetX, bg, fg, symbol)
    local btn = Instance.new("TextButton")
    btn.Size             = UDim2.new(0, 22, 0, 22)
    btn.Position         = UDim2.new(1, offsetX, 0.5, -11)
    btn.BackgroundColor3 = bg
    btn.BorderSizePixel  = 0
    btn.Text             = symbol
    btn.TextSize         = 10
    btn.Font             = Enum.Font.GothamBold
    btn.TextColor3       = fg
    btn.ZIndex           = 8
    btn.Parent           = Header
    newCorner(6, btn)

    btn.MouseEnter:Connect(function()
        tween(btn, 0.15, {BackgroundColor3 = fg:Lerp(bg, 0.3)}):Play()
    end)
    btn.MouseLeave:Connect(function()
        tween(btn, 0.15, {BackgroundColor3 = bg}):Play()
    end)
    return btn
end

local CloseBtn = makeWinBtn(-30,
    Color3.fromRGB(35, 16, 16),
    Color3.fromRGB(220, 65, 65), "✕")

local MinBtn = makeWinBtn(-56,
    Color3.fromRGB(16, 28, 16),
    Color3.fromRGB(65, 190, 65), "−")

-- ── Content ──
local Content = Instance.new("Frame")
Content.Name               = "Content"
Content.Size               = UDim2.new(1, 0, 1, -46)
Content.Position           = UDim2.new(0, 0, 0, 46)
Content.BackgroundTransparency = 1
Content.ZIndex             = 2
Content.Parent             = MainFrame

-- ── Toggle Card ──
local ToggleCard = Instance.new("Frame")
ToggleCard.Size             = UDim2.new(1, -24, 0, 56)
ToggleCard.Position         = UDim2.new(0, 12, 0, 10)
ToggleCard.BackgroundColor3 = Color3.fromRGB(11, 11, 18)
ToggleCard.BorderSizePixel  = 0
ToggleCard.ZIndex           = 3
ToggleCard.Parent           = Content
newCorner(11, ToggleCard)
local TCardStroke = newStroke(Color3.fromRGB(28, 28, 44), 1, ToggleCard)

-- Glow accent on left edge
local CardAccent = Instance.new("Frame")
CardAccent.Size             = UDim2.new(0, 3, 0.6, 0)
CardAccent.Position         = UDim2.new(0, 0, 0.2, 0)
CardAccent.BackgroundColor3 = Color3.fromRGB(55, 55, 70)
CardAccent.BorderSizePixel  = 0
CardAccent.ZIndex           = 5
CardAccent.Parent           = ToggleCard
newCorner(3, CardAccent)

-- Icon
local TIcon = Instance.new("Frame")
TIcon.Size             = UDim2.new(0, 32, 0, 32)
TIcon.Position         = UDim2.new(0, 12, 0.5, -16)
TIcon.BackgroundColor3 = Color3.fromRGB(15, 16, 28)
TIcon.BorderSizePixel  = 0
TIcon.ZIndex           = 5
TIcon.Parent           = ToggleCard
newCorner(9, TIcon)
newStroke(Color3.fromRGB(35, 38, 65), 1, TIcon)

local TIconLabel = Instance.new("TextLabel")
TIconLabel.Size              = UDim2.new(1,0,1,0)
TIconLabel.BackgroundTransparency = 1
TIconLabel.Text              = "◈"
TIconLabel.TextSize          = 15
TIconLabel.Font              = Enum.Font.GothamBold
TIconLabel.TextColor3        = Color3.fromRGB(65, 65, 85)
TIconLabel.ZIndex            = 6
TIconLabel.Parent            = TIcon

local FeatureName = Instance.new("TextLabel")
FeatureName.Size             = UDim2.new(1, -130, 0, 17)
FeatureName.Position         = UDim2.new(0, 52, 0, 11)
FeatureName.BackgroundTransparency = 1
FeatureName.Text             = "Supa Tech"
FeatureName.TextSize         = 13
FeatureName.Font             = Enum.Font.GothamBold
FeatureName.TextColor3       = Color3.fromRGB(215, 215, 230)
FeatureName.TextXAlignment   = Enum.TextXAlignment.Left
FeatureName.ZIndex           = 5
FeatureName.Parent           = ToggleCard

local FeatureSub = Instance.new("TextLabel")
FeatureSub.Size              = UDim2.new(1, -130, 0, 12)
FeatureSub.Position          = UDim2.new(0, 52, 0, 30)
FeatureSub.BackgroundTransparency = 1
FeatureSub.Text              = "Animation exploit"
FeatureSub.TextSize          = 9
FeatureSub.Font              = Enum.Font.Gotham
FeatureSub.TextColor3        = Color3.fromRGB(55, 55, 75)
FeatureSub.TextXAlignment    = Enum.TextXAlignment.Left
FeatureSub.ZIndex            = 5
FeatureSub.Parent            = ToggleCard

-- Status pill
local StatusPill = Instance.new("Frame")
StatusPill.Size             = UDim2.new(0, 34, 0, 16)
StatusPill.Position         = UDim2.new(1, -94, 0.5, -8)
StatusPill.BackgroundColor3 = Color3.fromRGB(18, 18, 28)
StatusPill.BorderSizePixel  = 0
StatusPill.ZIndex           = 6
StatusPill.Parent           = ToggleCard
newCorner(8, StatusPill)

local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size              = UDim2.new(1,0,1,0)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text              = "OFF"
StatusLabel.TextSize          = 8
StatusLabel.Font              = Enum.Font.GothamBold
StatusLabel.TextColor3        = Color3.fromRGB(80, 80, 100)
StatusLabel.ZIndex            = 7
StatusLabel.Parent            = StatusPill

-- Toggle Switch
local ToggleBg = Instance.new("TextButton")
ToggleBg.Size             = UDim2.new(0, 42, 0, 22)
ToggleBg.Position         = UDim2.new(1, -52, 0.5, -11)
ToggleBg.BackgroundColor3 = Color3.fromRGB(20, 20, 32)
ToggleBg.BorderSizePixel  = 0
ToggleBg.Text             = ""
ToggleBg.ZIndex           = 6
ToggleBg.Parent           = ToggleCard
newCorner(11, ToggleBg)
local TBStroke = newStroke(Color3.fromRGB(40, 40, 60), 1, ToggleBg)

local ToggleKnob = Instance.new("Frame")
ToggleKnob.Size             = UDim2.new(0, 16, 0, 16)
ToggleKnob.Position         = UDim2.new(0, 3, 0.5, -8)
ToggleKnob.BackgroundColor3 = Color3.fromRGB(85, 85, 105)
ToggleKnob.BorderSizePixel  = 0
ToggleKnob.ZIndex           = 7
ToggleKnob.Parent           = ToggleBg
newCorner(8, ToggleKnob)

-- ── Power Card ──
local PowerCard = Instance.new("Frame")
PowerCard.Size             = UDim2.new(1, -24, 0, 62)
PowerCard.Position         = UDim2.new(0, 12, 0, 76)
PowerCard.BackgroundColor3 = Color3.fromRGB(11, 11, 18)
PowerCard.BorderSizePixel  = 0
PowerCard.ZIndex           = 3
PowerCard.Parent           = Content
newCorner(11, PowerCard)
newStroke(Color3.fromRGB(28, 28, 44), 1, PowerCard)

local PowerAccent = Instance.new("Frame")
PowerAccent.Size             = UDim2.new(0, 3, 0.6, 0)
PowerAccent.Position         = UDim2.new(0, 0, 0.2, 0)
PowerAccent.BackgroundColor3 = Color3.fromRGB(55, 55, 70)
PowerAccent.BorderSizePixel  = 0
PowerAccent.ZIndex           = 5
PowerAccent.Parent           = PowerCard
newCorner(3, PowerAccent)

local PIcon = Instance.new("Frame")
PIcon.Size             = UDim2.new(0, 32, 0, 32)
PIcon.Position         = UDim2.new(0, 12, 0.5, -16)
PIcon.BackgroundColor3 = Color3.fromRGB(15, 16, 28)
PIcon.BorderSizePixel  = 0
PIcon.ZIndex           = 5
PIcon.Parent           = PowerCard
newCorner(9, PIcon)
newStroke(Color3.fromRGB(35, 38, 65), 1, PIcon)

local PIconLabel = Instance.new("TextLabel")
PIconLabel.Size              = UDim2.new(1,0,1,0)
PIconLabel.BackgroundTransparency = 1
PIconLabel.Text              = "↑"
PIconLabel.TextSize          = 16
PIconLabel.Font              = Enum.Font.GothamBold
PIconLabel.TextColor3        = Color3.fromRGB(65, 65, 85)
PIconLabel.ZIndex            = 6
PIconLabel.Parent            = PIcon

local PowerLabel = Instance.new("TextLabel")
PowerLabel.Size              = UDim2.new(1, -120, 0, 15)
PowerLabel.Position          = UDim2.new(0, 52, 0, 9)
PowerLabel.BackgroundTransparency = 1
PowerLabel.Text              = "Jump Power"
PowerLabel.TextSize          = 12
PowerLabel.Font              = Enum.Font.GothamBold
PowerLabel.TextColor3        = Color3.fromRGB(215, 215, 230)
PowerLabel.TextXAlignment    = Enum.TextXAlignment.Left
PowerLabel.ZIndex            = 5
PowerLabel.Parent            = PowerCard

-- Input Row
local InputRow = Instance.new("Frame")
InputRow.Size             = UDim2.new(1, -64, 0, 22)
InputRow.Position         = UDim2.new(0, 52, 0, 30)
InputRow.BackgroundColor3 = Color3.fromRGB(7, 7, 12)
InputRow.BorderSizePixel  = 0
InputRow.ZIndex           = 5
InputRow.Parent           = PowerCard
newCorner(6, InputRow)
local IRStroke = newStroke(Color3.fromRGB(30, 30, 50), 1, InputRow)

local JumpInput = Instance.new("TextBox")
JumpInput.Size              = UDim2.new(1, -8, 1, 0)
JumpInput.Position          = UDim2.new(0, 6, 0, 0)
JumpInput.BackgroundTransparency = 1
JumpInput.Text              = tostring(launchPower)
JumpInput.TextSize          = 11
JumpInput.Font              = Enum.Font.GothamBold
JumpInput.TextColor3        = Color3.fromRGB(90, 120, 255)
JumpInput.PlaceholderText   = "power..."
JumpInput.PlaceholderColor3 = Color3.fromRGB(40, 40, 60)
JumpInput.TextXAlignment    = Enum.TextXAlignment.Left
JumpInput.ClearTextOnFocus  = false
JumpInput.ZIndex            = 6
JumpInput.Parent            = InputRow

-- Apply Button
local ApplyBtn = Instance.new("TextButton")
ApplyBtn.Size             = UDim2.new(0, 38, 0, 22)
ApplyBtn.Position         = UDim2.new(1, -48, 0, 30)
ApplyBtn.BackgroundColor3 = Color3.fromRGB(40, 60, 170)
ApplyBtn.BorderSizePixel  = 0
ApplyBtn.Text             = "APPLY"
ApplyBtn.TextSize         = 8
ApplyBtn.Font             = Enum.Font.GothamBold
ApplyBtn.TextColor3       = Color3.fromRGB(180, 200, 255)
ApplyBtn.ZIndex           = 6
ApplyBtn.Parent           = PowerCard
newCorner(6, ApplyBtn)

ApplyBtn.MouseEnter:Connect(function()
    tween(ApplyBtn, 0.15, {BackgroundColor3 = Color3.fromRGB(55, 80, 220)}):Play()
end)
ApplyBtn.MouseLeave:Connect(function()
    tween(ApplyBtn, 0.15, {BackgroundColor3 = Color3.fromRGB(40, 60, 170)}):Play()
end)

-- ── Status Bar ──
local StatusBar = Instance.new("Frame")
StatusBar.Size             = UDim2.new(1, 0, 0, 24)
StatusBar.Position         = UDim2.new(0, 0, 1, -24)
StatusBar.BackgroundColor3 = Color3.fromRGB(6, 6, 10)
StatusBar.BorderSizePixel  = 0
StatusBar.ZIndex           = 3
StatusBar.Parent           = MainFrame
newCorner(14, StatusBar)

local SBFix = Instance.new("Frame")
SBFix.Size             = UDim2.new(1,0,0.5,0)
SBFix.Position         = UDim2.new(0,0,0,0)
SBFix.BackgroundColor3 = Color3.fromRGB(6, 6, 10)
SBFix.BorderSizePixel  = 0
SBFix.ZIndex           = 2
SBFix.Parent           = StatusBar

-- Live dot
local LiveDot = Instance.new("Frame")
LiveDot.Size             = UDim2.new(0, 5, 0, 5)
LiveDot.Position         = UDim2.new(0, 10, 0.5, -2.5)
LiveDot.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
LiveDot.BorderSizePixel  = 0
LiveDot.ZIndex           = 5
LiveDot.Parent           = StatusBar
newCorner(3, LiveDot)

local StatusText = Instance.new("TextLabel")
StatusText.Size              = UDim2.new(1, -22, 1, 0)
StatusText.Position          = UDim2.new(0, 20, 0, 0)
StatusText.BackgroundTransparency = 1
StatusText.Text              = "Ready  ·  Power: " .. tostring(launchPower)
StatusText.TextSize          = 8
StatusText.Font              = Enum.Font.Gotham
StatusText.TextColor3        = Color3.fromRGB(45, 45, 65)
StatusText.TextXAlignment    = Enum.TextXAlignment.Left
StatusText.ZIndex            = 5
StatusText.Parent            = StatusBar

--// ══════════════════════════════════════════
--//      RAINBOW ACCENT + ANIMATIONS
--// ══════════════════════════════════════════

local hueOffset = 0

RunService.Heartbeat:Connect(function(dt)
    -- Rainbow title
    hueOffset = (hueOffset + dt * 0.12) % 1
    TitleLabel.TextColor3 = Color3.fromHSV(hueOffset, 0.55, 1)

    -- Animate accent line offset
    local pulse = math.sin(tick() * 1.5) * 0.5 + 0.5
    AccentLine.BackgroundTransparency = 0.3 + pulse * 0.3
end)

-- Pulsing live dot when active
local dotPulseConn
local function startDotPulse()
    if dotPulseConn then dotPulseConn:Disconnect() end
    dotPulseConn = RunService.Heartbeat:Connect(function()
        local p = math.sin(tick() * 3) * 0.5 + 0.5
        LiveDot.BackgroundColor3 = Color3.fromRGB(
            60 + p * 40,
            100 + p * 50,
            255
        )
    end)
end

local function stopDotPulse()
    if dotPulseConn then
        dotPulseConn:Disconnect()
        dotPulseConn = nil
    end
    LiveDot.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
end

--// ══════════════════════════════════════════
--//           DRAGGING
--// ══════════════════════════════════════════

local dragging, dragInput, dragStart, startPos

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging  = true
        dragStart = input.Position
        startPos  = MainFrame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

Header.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local d = input.Position - dragStart
        MainFrame.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + d.X,
            startPos.Y.Scale, startPos.Y.Offset + d.Y
        )
    end
end)

--// ══════════════════════════════════════════
--//           TOGGLE LOGIC
--// ══════════════════════════════════════════

local function setToggle(state)
    SupaTechEnabled = state

    -- Knob animation
    local knobPos   = state and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
    local bgColor   = state and Color3.fromRGB(45, 70, 185) or Color3.fromRGB(20, 20, 32)
    local knobColor = state and Color3.fromRGB(190, 210, 255) or Color3.fromRGB(85, 85, 105)
    local strokeCol = state and Color3.fromRGB(65, 95, 220) or Color3.fromRGB(40, 40, 60)

    tween(ToggleKnob, 0.22, {Position = knobPos, BackgroundColor3 = knobColor}):Play()
    tween(ToggleBg,   0.22, {BackgroundColor3 = bgColor}):Play()
    TBStroke.Color = strokeCol

    -- Card accent glow
    local accentColor = state and Color3.fromRGB(60, 90, 220) or Color3.fromRGB(55, 55, 70)
    tween(CardAccent, 0.3, {BackgroundColor3 = accentColor}):Play()
    tween(TCardStroke, 0.3, {Color = state and Color3.fromRGB(40, 60, 160) or Color3.fromRGB(28, 28, 44)}):Play()

    -- Icon color
    tween(TIconLabel, 0.3, {TextColor3 = state and Color3.fromRGB(90, 120, 255) or Color3.fromRGB(65, 65, 85)}):Play()
    tween(TIcon, 0.3, {BackgroundColor3 = state and Color3.fromRGB(14, 18, 38) or Color3.fromRGB(15, 16, 28)}):Play()

    -- Status pill
    StatusLabel.Text      = state and "ON" or "OFF"
    StatusLabel.TextColor3 = state and Color3.fromRGB(100, 140, 255) or Color3.fromRGB(80, 80, 100)
    tween(StatusPill, 0.2, {BackgroundColor3 = state and Color3.fromRGB(14, 18, 34) or Color3.fromRGB(18, 18, 28)}):Play()

    -- Status bar
    StatusText.Text      = (state and "Active" or "Ready") .. "  ·  Power: " .. tostring(launchPower)
    StatusText.TextColor3 = state and Color3.fromRGB(65, 95, 200) or Color3.fromRGB(45, 45, 65)

    -- Dot pulse
    if state then startDotPulse() else stopDotPulse() end

    -- Outer stroke subtle glow
    tween(MainStroke, 0.4, {Color = state and Color3.fromRGB(30, 45, 110) or Color3.fromRGB(30, 30, 46)}):Play()
end

ToggleBg.MouseButton1Click:Connect(function()
    setToggle(not SupaTechEnabled)
end)

--// ══════════════════════════════════════════
--//           POWER INPUT
--// ══════════════════════════════════════════

local function applyPower()
    local val = tonumber(JumpInput.Text)
    if val then
        launchPower    = val
        JumpInput.Text = tostring(val)
        StatusText.Text = (SupaTechEnabled and "Active" or "Ready") .. "  ·  Power: " .. tostring(val)

        tween(IRStroke, 0.12, {Color = Color3.fromRGB(55, 100, 230)}):Play()
        tween(PIconLabel, 0.2, {TextColor3 = Color3.fromRGB(90, 130, 255)}):Play()
        task.wait(0.35)
        tween(IRStroke, 0.25, {Color = Color3.fromRGB(30, 30, 50)}):Play()
        tween(PIconLabel, 0.3, {TextColor3 = Color3.fromRGB(65, 65, 85)}):Play()
    else
        JumpInput.Text = tostring(launchPower)
        tween(IRStroke, 0.12, {Color = Color3.fromRGB(185, 45, 45)}):Play()
        task.wait(0.35)
        tween(IRStroke, 0.25, {Color = Color3.fromRGB(30, 30, 50)}):Play()
    end
end

ApplyBtn.MouseButton1Click:Connect(applyPower)
JumpInput.FocusLost:Connect(function(enter) if enter then applyPower() end end)

JumpInput.Focused:Connect(function()
    tween(IRStroke, 0.18, {Color = Color3.fromRGB(50, 75, 190)}):Play()
end)
JumpInput.FocusLost:Connect(function()
    tween(IRStroke, 0.18, {Color = Color3.fromRGB(30, 30, 50)}):Play()
end)

--// ══════════════════════════════════════════
--//         CLOSE / MINIMIZE
--// ══════════════════════════════════════════

local minimized = false
local fullSize  = UDim2.new(0, 280, 0, 220)
local miniSize  = UDim2.new(0, 280, 0, 44)

CloseBtn.MouseButton1Click:Connect(function()
    tween(MainFrame, 0.28, {
        Size     = UDim2.new(0, 0, 0, 0),
        Position = UDim2.new(
            MainFrame.Position.X.Scale, MainFrame.Position.X.Offset + 140,
            MainFrame.Position.Y.Scale, MainFrame.Position.Y.Offset + 110
        )
    }, Enum.EasingStyle.Quart, Enum.EasingDirection.In):Play()
    task.wait(0.32)
    ScreenGui:Destroy()
end)

MinBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    tween(MainFrame, 0.28, {Size = minimized and miniSize or fullSize}):Play()
end)

--// ══════════════════════════════════════════
--//         SUPA TECH CORE LOGIC
--// ══════════════════════════════════════════

local function GetClosestTarget(character)
    local myHRP = character:FindFirstChild("HumanoidRootPart")
    if not myHRP then return nil end
    local closest, shortest = nil, math.huge
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("Model") and obj ~= character then
            local h  = obj:FindFirstChildOfClass("Humanoid")
            local tHRP = obj:FindFirstChild("HumanoidRootPart")
            if h and h.Health > 0 and tHRP then
                local dist = (myHRP.Position - tHRP.Position).Magnitude
                if dist < shortest then
                    shortest = dist
                    closest  = obj
                end
            end
        end
    end
    return closest
end

local function LockCharacterRotation(target)
    if not target then return end
    local tHum = target:FindFirstChildOfClass("Humanoid")
    local tHRP = target:FindFirstChild("HumanoidRootPart")
    if not tHum or not tHRP then return end
    local start = tick()
    while tick() - start < lockTime do
        if not target:FindFirstChild("HumanoidRootPart") then break end
        if tHum.Health <= 0 then break end
        tHRP = target:FindFirstChild("HumanoidRootPart")
        if not tHRP then break end
        local goal = CFrame.new(hrp.Position, tHRP.Position)
        hrp.CFrame = hrp.CFrame:Lerp(goal, Smoothness / 100)
        RunService.RenderStepped:Wait()
    end
end

local function LaunchUp()
    local att = hrp:FindFirstChildOfClass("Attachment") or Instance.new("Attachment", hrp)
    local vel = Instance.new("LinearVelocity")
    vel.Attachment0   = att
    vel.MaxForce      = math.huge
    vel.VectorVelocity = Vector3.new(0, launchPower, 0)
    vel.Parent        = hrp
    task.wait(0.2)
    vel:Destroy()
end

local function PressQ()
    for i = 1, 2 do
        Vim:SendKeyEvent(true,  Enum.KeyCode.Q, false, nil)
        Vim:SendKeyEvent(false, Enum.KeyCode.Q, false, nil)
        task.wait(0.05)
    end
end

--// ══════════════════════════════════════════
--//         RESPAWN HANDLING
--// ══════════════════════════════════════════

local animConnection = nil

local function connectAnimations()
    if animConnection then
        animConnection:Disconnect()
        animConnection = nil
    end

    animConnection = hum.AnimationPlayed:Connect(function(track)
        if not SupaTechEnabled then return end
        local id = track.Animation.AnimationId:gsub("rbxassetid://", "")
        if id == targetAnim then
            task.wait(0.3)
            local target = GetClosestTarget(char)
            hum.AutoRotate = false
            task.delay(lockTime, function()
                hum.AutoRotate = true
            end)
            PressQ()
            LaunchUp()
            LockCharacterRotation(target)
        end
    end)
end

local function bindCharacter(newChar)
    char = newChar
    hum  = char:WaitForChild("Humanoid")
    hrp  = char:WaitForChild("HumanoidRootPart")
    connectAnimations()
    StatusText.Text = (SupaTechEnabled and "Active" or "Ready") .. "  ·  Power: " .. tostring(launchPower)
    print("[Supa Tech] Character rebound.")
end

connectAnimations()

lp.CharacterAdded:Connect(function(newChar)
    bindCharacter(newChar)
end)

--// ══════════════════════════════════════════
--//         OPEN ANIMATION
--// ══════════════════════════════════════════

MainFrame.Size     = UDim2.new(0, 0, 0, 0)
MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)

tween(MainFrame, 0.5, {
    Size     = UDim2.new(0, 280, 0, 220),
    Position = UDim2.new(0.5, -140, 0.5, -110)
}, Enum.EasingStyle.Back, Enum.EasingDirection.Out):Play()

print("✅ Supa Tech v3.0 Loaded!")
