local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local parentGui = (gethui and gethui()) or CoreGui or Players.LocalPlayer:WaitForChild("PlayerGui")
if parentGui:FindFirstChild("izHub_GardenHorizon") then
    parentGui.izHub_GardenHorizon:Destroy()
end

local Theme = {
    Bg = Color3.fromRGB(16, 17, 22),
    Sidebar = Color3.fromRGB(21, 23, 30),
    Card = Color3.fromRGB(27, 30, 39),
    CardHover = Color3.fromRGB(34, 38, 49),
    Accent = Color3.fromRGB(72, 138, 255),
    Text = Color3.fromRGB(240, 243, 250),
    SubText = Color3.fromRGB(145, 152, 170),
    Border = Color3.fromRGB(42, 46, 58),
    Danger = Color3.fromRGB(235, 77, 92),
    DangerBg = Color3.fromRGB(58, 24, 30),
    ToggleOff = Color3.fromRGB(48, 52, 66)
}

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "izHub_GardenHorizon"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = parentGui

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 660, 0, 430)
Main.Position = UDim2.new(0.5, -330, 0.5, -215)
Main.BackgroundColor3 = Theme.Bg
Main.BorderSizePixel = 0
Main.Parent = ScreenGui

local MainCorner = Instance.new("UICorner", Main)
MainCorner.CornerRadius = UDim.new(0, 10)
local MainStroke = Instance.new("UIStroke", Main)
MainStroke.Color = Theme.Border
MainStroke.Thickness = 1

-- Topbar
local Topbar = Instance.new("Frame")
Topbar.Size = UDim2.new(1, 0, 0, 44)
Topbar.BackgroundColor3 = Theme.Sidebar
Topbar.BorderSizePixel = 0
Topbar.Parent = Main
Instance.new("UICorner", Topbar).CornerRadius = UDim.new(0, 10)

local TopCover = Instance.new("Frame")
TopCover.Size = UDim2.new(1, 0, 0, 10)
TopCover.Position = UDim2.new(0, 0, 1, -10)
TopCover.BackgroundColor3 = Theme.Sidebar
TopCover.BorderSizePixel = 0
TopCover.Parent = Topbar

local TopLine = Instance.new("Frame")
TopLine.Size = UDim2.new(1, 0, 0, 1)
TopLine.Position = UDim2.new(0, 0, 1, 0)
TopLine.BackgroundColor3 = Theme.Border
TopLine.BorderSizePixel = 0
TopLine.Parent = Topbar

-- Diamond Logo "iz"
local LogoBox = Instance.new("Frame")
LogoBox.Size = UDim2.new(0, 22, 0, 22)
LogoBox.Position = UDim2.new(0, 16, 0.5, -11)
LogoBox.Rotation = 45
LogoBox.BackgroundColor3 = Theme.Accent
LogoBox.BorderSizePixel = 0
LogoBox.Parent = Topbar
Instance.new("UICorner", LogoBox).CornerRadius = UDim.new(0, 4)

local LogoText = Instance.new("TextLabel")
LogoText.Size = UDim2.new(1, 0, 1, 0)
LogoText.Rotation = -45
LogoText.BackgroundTransparency = 1
LogoText.Text = "iz"
LogoText.TextColor3 = Color3.new(1, 1, 1)
LogoText.Font = Enum.Font.GothamBold
LogoText.TextSize = 11
LogoText.Parent = LogoBox

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0, 190, 1, 0)
Title.Position = UDim2.new(0, 48, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "izHub  |  Garden Horizon"
Title.TextColor3 = Theme.Text
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Topbar

-- Badge Discontinued
local Badge = Instance.new("Frame")
Badge.Size = UDim2.new(0, 96, 0, 22)
Badge.Position = UDim2.new(0, 232, 0.5, -11)
Badge.BackgroundColor3 = Theme.DangerBg
Badge.BorderSizePixel = 0
Badge.Parent = Topbar
Instance.new("UICorner", Badge).CornerRadius = UDim.new(0, 6)
local BadgeStroke = Instance.new("UIStroke", Badge)
BadgeStroke.Color = Theme.Danger
BadgeStroke.Thickness = 1

local BadgeLabel = Instance.new("TextLabel")
BadgeLabel.Size = UDim2.new(1, 0, 1, 0)
BadgeLabel.BackgroundTransparency = 1
BadgeLabel.Text = "DISCONTINUED"
BadgeLabel.TextColor3 = Theme.Danger
BadgeLabel.Font = Enum.Font.GothamBold
BadgeLabel.TextSize = 10
BadgeLabel.Parent = Badge

-- Window Controls
local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 28, 0, 28)
MinBtn.Position = UDim2.new(1, -68, 0.5, -14)
MinBtn.BackgroundColor3 = Theme.Card
MinBtn.Text = "-"
MinBtn.TextColor3 = Theme.Text
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 16
MinBtn.Parent = Topbar
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 6)

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 28, 0, 28)
CloseBtn.Position = UDim2.new(1, -34, 0.5, -14)
CloseBtn.BackgroundColor3 = Theme.Card
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Theme.Danger
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 12
CloseBtn.Parent = Topbar
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 6)

-- Sidebar
local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 155, 1, -45)
Sidebar.Position = UDim2.new(0, 0, 0, 45)
Sidebar.BackgroundColor3 = Theme.Sidebar
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main
Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 10)

local SideLine = Instance.new("Frame")
SideLine.Size = UDim2.new(0, 1, 1, 0)
SideLine.Position = UDim2.new(1, 0, 0, 0)
SideLine.BackgroundColor3 = Theme.Border
SideLine.BorderSizePixel = 0
SideLine.Parent = Sidebar

local TabList = Instance.new("Frame")
TabList.Size = UDim2.new(1, -16, 1, -55)
TabList.Position = UDim2.new(0, 8, 0, 10)
TabList.BackgroundTransparency = 1
TabList.Parent = Sidebar

local TabLayout = Instance.new("UIListLayout", TabList)
TabLayout.Padding = UDim.new(0, 6)

local StatusFooter = Instance.new("TextLabel")
StatusFooter.Size = UDim2.new(1, -16, 0, 34)
StatusFooter.Position = UDim2.new(0, 8, 1, -40)
StatusFooter.BackgroundTransparency = 1
StatusFooter.Text = "Status: Discontinued\nUI Preview Mode"
StatusFooter.TextColor3 = Theme.SubText
StatusFooter.Font = Enum.Font.Gotham
StatusFooter.TextSize = 10
StatusFooter.TextXAlignment = Enum.TextXAlignment.Left
StatusFooter.Parent = Sidebar

-- Content Container
local ContentHolder = Instance.new("Frame")
ContentHolder.Size = UDim2.new(1, -165, 1, -55)
ContentHolder.Position = UDim2.new(0, 160, 0, 50)
ContentHolder.BackgroundTransparency = 1
ContentHolder.Parent = Main

-- Drag Logic
local dragging, dragInput, dragStart, startPos
Topbar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)
Topbar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

local minimized = false
MinBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    Sidebar.Visible = not minimized
    ContentHolder.Visible = not minimized
    Main.Size = minimized and UDim2.new(0, 660, 0, 44) or UDim2.new(0, 660, 0, 430)
end)

CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Tab & Element Builders
local Tabs = {}
local FirstTab = true

local function CreateTab(name)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(1, 0, 0, 34)
    Btn.BackgroundColor3 = FirstTab and Theme.Accent or Theme.Card
    Btn.Text = "  " .. name
    Btn.TextColor3 = FirstTab and Color3.new(1, 1, 1) or Theme.SubText
    Btn.Font = Enum.Font.GothamSemibold
    Btn.TextSize = 12
    Btn.TextXAlignment = Enum.TextXAlignment.Left
    Btn.Parent = TabList
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 7)

    local Page = Instance.new("ScrollingFrame")
    Page.Size = UDim2.new(1, 0, 1, 0)
    Page.BackgroundTransparency = 1
    Page.BorderSizePixel = 0
    Page.ScrollBarThickness = 3
    Page.ScrollBarImageColor3 = Theme.Accent
    Page.CanvasSize = UDim2.new(0, 0, 0, 0)
    Page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    Page.Visible = FirstTab
    Page.Parent = ContentHolder

    local PageLayout = Instance.new("UIListLayout", Page)
    PageLayout.Padding = UDim.new(0, 6)
    local PagePad = Instance.new("UIPadding", Page)
    PagePad.PaddingRight = UDim.new(0, 6)
    PagePad.PaddingBottom = UDim.new(0, 8)

    table.insert(Tabs, {Btn = Btn, Page = Page})

    Btn.MouseButton1Click:Connect(function()
        for _, t in ipairs(Tabs) do
            t.Page.Visible = false
            t.Btn.BackgroundColor3 = Theme.Card
            t.Btn.TextColor3 = Theme.SubText
        end
        Page.Visible = true
        Btn.BackgroundColor3 = Theme.Accent
        Btn.TextColor3 = Color3.new(1, 1, 1)
    end)

    FirstTab = false
    return Page
end

local function AddSection(page, text)
    local Sec = Instance.new("TextLabel")
    Sec.Size = UDim2.new(1, 0, 0, 24)
    Sec.BackgroundTransparency = 1
    Sec.Text = string.upper(text)
    Sec.TextColor3 = Theme.Accent
    Sec.Font = Enum.Font.GothamBold
    Sec.TextSize = 11
    Sec.TextXAlignment = Enum.TextXAlignment.Left
    Sec.Parent = page
end

local function AddToggle(page, title, desc, default)
    local state = default or false
    local Card = Instance.new("Frame")
    Card.Size = UDim2.new(1, 0, 0, 44)
    Card.BackgroundColor3 = Theme.Card
    Card.BorderSizePixel = 0
    Card.Parent = page
    Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 7)

    local Tbl = Instance.new("TextLabel")
    Tbl.Size = UDim2.new(1, -135, 0, 20)
    Tbl.Position = UDim2.new(0, 12, 0, 5)
    Tbl.BackgroundTransparency = 1
    Tbl.Text = title
    Tbl.TextColor3 = Theme.Text
    Tbl.Font = Enum.Font.GothamSemibold
    Tbl.TextSize = 12
    Tbl.TextXAlignment = Enum.TextXAlignment.Left
    Tbl.Parent = Card

    local Dbl = Instance.new("TextLabel")
    Dbl.Size = UDim2.new(1, -135, 0, 16)
    Dbl.Position = UDim2.new(0, 12, 0, 23)
    Dbl.BackgroundTransparency = 1
    Dbl.Text = desc
    Dbl.TextColor3 = Theme.SubText
    Dbl.Font = Enum.Font.Gotham
    Dbl.TextSize = 10
    Dbl.TextXAlignment = Enum.TextXAlignment.Left
    Dbl.Parent = Card

    -- Tag Discontinued nhỏ cạnh nút
    local Tag = Instance.new("TextLabel")
    Tag.Size = UDim2.new(0, 68, 0, 16)
    Tag.Position = UDim2.new(1, -122, 0.5, -8)
    Tag.BackgroundColor3 = Theme.DangerBg
    Tag.Text = "Discontinued"
    Tag.TextColor3 = Theme.Danger
    Tag.Font = Enum.Font.GothamSemibold
    Tag.TextSize = 9
    Tag.Parent = Card
    Instance.new("UICorner", Tag).CornerRadius = UDim.new(0, 4)

    local Switch = Instance.new("TextButton")
    Switch.Size = UDim2.new(0, 38, 0, 20)
    Switch.Position = UDim2.new(1, -48, 0.5, -10)
    Switch.BackgroundColor3 = state and Theme.Accent or Theme.ToggleOff
    Switch.Text = ""
    Switch.Parent = Card
    Instance.new("UICorner", Switch).CornerRadius = UDim.new(1, 0)

    local Knob = Instance.new("Frame")
    Knob.Size = UDim2.new(0, 14, 0, 14)
    Knob.Position = state and UDim2.new(1, -17, 0.5, -7) or UDim2.new(0, 3, 0.5, -7)
    Knob.BackgroundColor3 = Color3.new(1, 1, 1)
    Knob.Parent = Switch
    Instance.new("UICorner", Knob).CornerRadius = UDim.new(1, 0)

    Switch.MouseButton1Click:Connect(function()
        state = not state
        TweenService:Create(Switch, TweenInfo.new(0.15), {
            BackgroundColor3 = state and Theme.Accent or Theme.ToggleOff
        }):Play()
        TweenService:Create(Knob, TweenInfo.new(0.15), {
            Position = state and UDim2.new(1, -17, 0.5, -7) or UDim2.new(0, 3, 0.5, -7)
        }):Play()
    end)
end

local function AddSlider(page, title, minVal, maxVal, defaultVal, suffix)
    local val = defaultVal
    local Card = Instance.new("Frame")
    Card.Size = UDim2.new(1, 0, 0, 50)
    Card.BackgroundColor3 = Theme.Card
    Card.BorderSizePixel = 0
    Card.Parent = page
    Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 7)

    local Tbl = Instance.new("TextLabel")
    Tbl.Size = UDim2.new(1, -80, 0, 20)
    Tbl.Position = UDim2.new(0, 12, 0, 5)
    Tbl.BackgroundTransparency = 1
    Tbl.Text = title
    Tbl.TextColor3 = Theme.Text
    Tbl.Font = Enum.Font.GothamSemibold
    Tbl.TextSize = 12
    Tbl.TextXAlignment = Enum.TextXAlignment.Left
    Tbl.Parent = Card

    local Vbl = Instance.new("TextLabel")
    Vbl.Size = UDim2.new(0, 70, 0, 20)
    Vbl.Position = UDim2.new(1, -82, 0, 5)
    Vbl.BackgroundTransparency = 1
    Vbl.Text = tostring(val) .. (suffix or "")
    Vbl.TextColor3 = Theme.Accent
    Vbl.Font = Enum.Font.GothamBold
    Vbl.TextSize = 12
    Vbl.TextXAlignment = Enum.TextXAlignment.Right
    Vbl.Parent = Card

    local Bar = Instance.new("TextButton")
    Bar.Size = UDim2.new(1, -24, 0, 6)
    Bar.Position = UDim2.new(0, 12, 0, 33)
    Bar.BackgroundColor3 = Theme.ToggleOff
    Bar.Text = ""
    Bar.AutoButtonColor = false
    Bar.Parent = Card
    Instance.new("UICorner", Bar).CornerRadius = UDim.new(1, 0)

    local Fill = Instance.new("Frame")
    Fill.Size = UDim2.new((val - minVal) / (maxVal - minVal), 0, 1, 0)
    Fill.BackgroundColor3 = Theme.Accent
    Fill.BorderSizePixel = 0
    Fill.Parent = Bar
    Instance.new("UICorner", Fill).CornerRadius = UDim.new(1, 0)

    local sliding = false
    local function update(input)
        local rel = math.clamp((input.Position.X - Bar.AbsolutePosition.X) / Bar.AbsoluteSize.X, 0, 1)
        val = math.floor(minVal + (maxVal - minVal) * rel)
        Fill.Size = UDim2.new(rel, 0, 1, 0)
        Vbl.Text = tostring(val) .. (suffix or "")
    end

    Bar.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 then
            sliding = true
            update(i)
        end
    end)
    UserInputService.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 then
            sliding = false
        end
    end)
    UserInputService.InputChanged:Connect(function(i)
        if sliding and i.UserInputType == Enum.UserInputType.MouseMovement then
            update(i)
        end
    end)
end

local function AddDropdown(page, title, options)
    local idx = 1
    local Card = Instance.new("Frame")
    Card.Size = UDim2.new(1, 0, 0, 40)
    Card.BackgroundColor3 = Theme.Card
    Card.BorderSizePixel = 0
    Card.Parent = page
    Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 7)

    local Tbl = Instance.new("TextLabel")
    Tbl.Size = UDim2.new(0.55, 0, 1, 0)
    Tbl.Position = UDim2.new(0, 12, 0, 0)
    Tbl.BackgroundTransparency = 1
    Tbl.Text = title
    Tbl.TextColor3 = Theme.Text
    Tbl.Font = Enum.Font.GothamSemibold
    Tbl.TextSize = 12
    Tbl.TextXAlignment = Enum.TextXAlignment.Left
    Tbl.Parent = Card

    local OptBtn = Instance.new("TextButton")
    OptBtn.Size = UDim2.new(0, 175, 0, 26)
    OptBtn.Position = UDim2.new(1, -185, 0.5, -13)
    OptBtn.BackgroundColor3 = Theme.Sidebar
    OptBtn.Text = options[idx] .. "  v"
    OptBtn.TextColor3 = Theme.Accent
    OptBtn.Font = Enum.Font.GothamSemibold
    OptBtn.TextSize = 11
    OptBtn.Parent = Card
    Instance.new("UICorner", OptBtn).CornerRadius = UDim.new(0, 6)

    OptBtn.MouseButton1Click:Connect(function()
        idx = (idx % #options) + 1
        OptBtn.Text = options[idx] .. "  v"
    end)
end

local function AddButton(page, title, btnText)
    local Card = Instance.new("Frame")
    Card.Size = UDim2.new(1, 0, 0, 40)
    Card.BackgroundColor3 = Theme.Card
    Card.BorderSizePixel = 0
    Card.Parent = page
    Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 7)

    local Tbl = Instance.new("TextLabel")
    Tbl.Size = UDim2.new(1, -120, 1, 0)
    Tbl.Position = UDim2.new(0, 12, 0, 0)
    Tbl.BackgroundTransparency = 1
    Tbl.Text = title
    Tbl.TextColor3 = Theme.Text
    Tbl.Font = Enum.Font.GothamSemibold
    Tbl.TextSize = 12
    Tbl.TextXAlignment = Enum.TextXAlignment.Left
    Tbl.Parent = Card

    local Act = Instance.new("TextButton")
    Act.Size = UDim2.new(0, 95, 0, 26)
    Act.Position = UDim2.new(1, -105, 0.5, -13)
    Act.BackgroundColor3 = Theme.Accent
    Act.Text = btnText
    Act.TextColor3 = Color3.new(1, 1, 1)
    Act.Font = Enum.Font.GothamBold
    Act.TextSize = 11
    Act.Parent = Card
    Instance.new("UICorner", Act).CornerRadius = UDim.new(0, 6)
end

-- ==========================================
-- BUILD TABS: AUTO FARM & SETTING
-- ==========================================
local FarmTab = CreateTab("Auto Farm")
local SettingTab = CreateTab("Setting")

-- AUTO FARM FEATURES
AddSection(FarmTab, "Core Farming (Garden Horizon)")
AddDropdown(FarmTab, "Select Target Seed", {"All Seeds", "Carrot", "Strawberry", "Blueberry", "Tomato", "Corn", "Watermelon", "Pumpkin", "Apple", "Bamboo", "Coconut", "Dragon Fruit", "Mango", "Grape", "Mushroom", "Pepper", "Cacao", "Beanstalk", "Ember Lily", "Moon Blossom"})
AddDropdown(FarmTab, "Planting Pattern", {"Grid Compact", "Random Plot", "Player Position", "Spiral Fill"})
AddToggle(FarmTab, "Auto Plant Seeds", "Automatically plant selected seeds on empty plot tiles", false)
AddToggle(FarmTab, "Auto Water Crops", "Refill watering can and water dry crops automatically", false)
AddToggle(FarmTab, "Auto Harvest Crops", "Collect fully grown crops across your garden plot", false)
AddToggle(FarmTab, "Auto Collect Fallen Fruits", "Pick up dropped fruits and ground items nearby", false)
AddToggle(FarmTab, "Instant Proximity Prompt", "Remove hold duration when harvesting or interacting", false)

AddSection(FarmTab, "Mutation & Rarity Filter")
AddDropdown(FarmTab, "Harvest Mutation Filter", {"Any Crop", "Mutation Only", "Gold / Rainbow Only", "Giant / Huge Weight"})
AddToggle(FarmTab, "Lock Mutated Crops", "Prevent harvesting crops until Wet / Shocked / Frozen", false)
AddToggle(FarmTab, "Auto Favorite Rare Crops", "Automatically favorite Gold, Rainbow, and Celestial crops", false)
AddToggle(FarmTab, "Ignore Normal Crops", "Skip non-mutated crops during auto harvest cycle", false)

AddSection(FarmTab, "Shop, Economy & Quests")
AddToggle(FarmTab, "Auto Sell Inventory", "Sell harvested crops when backpack reaches threshold", false)
AddToggle(FarmTab, "Auto Sell All on Full", "Trigger Sell All prompt immediately when bag is full", false)
AddToggle(FarmTab, "Auto Buy Selected Seeds", "Purchase target seeds whenever Sam's Seed Shop restocks", false)
AddToggle(FarmTab, "Auto Buy All Mythical/Divine", "Buy high-tier seeds automatically on stock refresh", false)
AddToggle(FarmTab, "Auto Buy Gear & Sprinklers", "Auto purchase Basic, Advanced, Godly & Master Sprinklers", false)
AddToggle(FarmTab, "Auto Place Sprinklers", "Deploy sprinklers on dense crop clusters", false)
AddToggle(FarmTab, "Auto Claim Daily & Event Quests", "Claim completed quest rewards and event milestones", false)
AddToggle(FarmTab, "Auto Open Seed Packs / Crates", "Automatically open reward seed packs in inventory", false)
AddToggle(FarmTab, "Auto Feed & Hatch Eggs", "Buy eggs, place on plot, and hatch ready pets", false)

AddSection(FarmTab, "Quick Teleports")
AddButton(FarmTab, "Teleport to Your Garden Plot", "Teleport")
AddButton(FarmTab, "Teleport to Seed Shop", "Teleport")
AddButton(FarmTab, "Teleport to Sell Stand", "Teleport")
AddButton(FarmTab, "Teleport to Gear & Pet Shop", "Teleport")

-- SETTING FEATURES
AddSection(SettingTab, "Farm Timing & Thresholds")
AddSlider(SettingTab, "Farm Loop Delay", 50, 2000, 250, " ms")
AddSlider(SettingTab, "Harvest Radius", 10, 250, 120, " studs")
AddSlider(SettingTab, "Auto Sell Backpack Threshold", 10, 100, 90, "%")
AddSlider(SettingTab, "Minimum Crop Weight to Keep", 1, 100, 15, " kg")
AddDropdown(SettingTab, "Farm Execution Mode", {"Tween Smooth", "WalkTo Pathfind", "Instant CFrame", "Remote Only"})

AddSection(SettingTab, "Player & Performance")
AddSlider(SettingTab, "WalkSpeed Override", 16, 120, 24, "")
AddSlider(SettingTab, "JumpPower Override", 50, 200, 50, "")
AddToggle(SettingTab, "Anti-AFK Kick", "Prevent 20-minute idle disconnect automatically", true)
AddToggle(SettingTab, "Auto Reconnect on Disconnect", "Rejoin server if connection drops", false)
AddToggle(SettingTab, "FPS Boost / Low GFX", "Disable shadows, particles, and heavy textures", false)
AddToggle(SettingTab, "Hide Other Players' Crops", "Reduce lag by hiding neighbor plot visuals", false)
AddToggle(SettingTab, "3D Rendering Toggle", "Pause 3D viewport rendering while AFK farming", false)

AddSection(SettingTab, "UI & Config")
AddDropdown(SettingTab, "Toggle UI Keybind", {"RightShift", "RightControl", "Insert", "LeftAlt", "K"})
AddToggle(SettingTab, "Show Discontinued Watermark", "Keep Discontinued status badge visible on topbar", true)
AddToggle(SettingTab, "Webhook Stock Notifier", "Send rare seed restock alerts to Discord webhook", false)
AddButton(SettingTab, "Save Current UI Config", "Save")
AddButton(SettingTab, "Reset All Toggles to Default", "Reset")
AddButton(SettingTab, "Destroy izHub UI", "Unload")
